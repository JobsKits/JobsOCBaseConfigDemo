//
//  JobsOCMediaGridView.m
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaGridView.h"
#import "JobsOCMediaBrowserViewController.h"
#import "JobsOCMediaPicker.h"

#if __has_include(<JobsOCDSL/UIView+Gesture.h>)
#import <JobsOCDSL/UIImpactFeedbackGenerator+DSL.h>
#import <JobsOCDSL/UIView+Gesture.h>
#else
#import "UIImpactFeedbackGenerator+DSL.h"
#import "UIView+Gesture.h"
#endif

static NSUInteger const JobsOCMediaGridLimit = 9;
static NSString * const JobsOCMediaGridWiggleKey = @"jobs.mediaGrid.wiggle";

static UIColor *JobsOCMediaDeleteZoneColor(BOOL highlighted) {
    if (highlighted) {
        return [UIColor colorWithRed:0.60 green:0.09 blue:0.15 alpha:1];
    }
    return [UIColor colorWithRed:0.73 green:0.13 blue:0.20 alpha:1];
}

static NSArray *JobsOCMediaGridMovingTileToEnd(NSArray *views, NSUInteger index) {
    NSMutableArray *updated = views.mutableCopy;
    id removedView = updated[index];
    [updated removeObjectAtIndex:index];
    [updated addObject:removedView];
    return updated.copy;
}

@interface JobsOCMediaGridView () <UIGestureRecognizerDelegate>

@property (nonatomic, copy) NSArray<UIButton *> *tiles;
@property (nonatomic, copy) NSArray<UIView *> *staticThumbnails;
@property (nonatomic, copy) NSArray<UIImageView *> *mediaThumbnails;
@property (nonatomic, copy) NSArray<UIImageView *> *kindBadges;
@property (nonatomic, strong) NSLayoutConstraint *rowHeight;
@property (nonatomic, strong) UIView *deleteZone;
@property (nonatomic, strong) UIView *dragSnapshot;
@property (nonatomic, strong) JobsOCMediaPicker *picker;
@property (nonatomic) NSUInteger draggedIndex;
@property (nonatomic) CGPoint dragStartLocation;
@property (nonatomic) CGRect dragSourceFrame;
@property (nonatomic) BOOL dragHasMoved;
@property (nonatomic) NSUInteger reloadGeneration;
@property (nonatomic) NSUInteger displayedRowCount;

@end

@implementation JobsOCMediaGridView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self configureGrid];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self configureGrid];
    }
    return self;
}

- (void)configureGrid {
    _items = @[];
    _spacing = 5;
    _draggedIndex = NSNotFound;
    _accessibilityIdentifierPrefix = @"jobs.mediaGrid.tile";
    _previewAccessibilityIdentifier = @"jobs.mediaGrid.preview";
    NSMutableArray<UIButton *> *tiles = [NSMutableArray arrayWithCapacity:JobsOCMediaGridLimit];
    NSMutableArray<UIView *> *staticThumbnails = [NSMutableArray arrayWithCapacity:JobsOCMediaGridLimit];
    NSMutableArray<UIImageView *> *mediaThumbnails = [NSMutableArray arrayWithCapacity:JobsOCMediaGridLimit];
    NSMutableArray<UIImageView *> *kindBadges = [NSMutableArray arrayWithCapacity:JobsOCMediaGridLimit];
    for (NSUInteger index = 0; index < JobsOCMediaGridLimit; index++) {
        UIButton *tile = [UIButton buttonWithType:UIButtonTypeSystem];
        tile.tag = index;
        tile.tintColor = UIColor.secondaryLabelColor;
        tile.clipsToBounds = YES;
        tile.layer.cornerRadius = 6;
        tile.layer.borderWidth = 0;
        [tile addTarget:self action:@selector(tapTile:) forControlEvents:UIControlEventTouchUpInside];

        UIView *thumbnail = [self makeStaticThumbnailView];
        thumbnail.userInteractionEnabled = NO;
        thumbnail.isAccessibilityElement = NO;
        thumbnail.accessibilityElementsHidden = YES;
        UIImageView *media = [[UIImageView alloc] initWithFrame:CGRectZero];
        media.contentMode = UIViewContentModeScaleAspectFill;
        media.clipsToBounds = YES;
        media.userInteractionEnabled = NO;
        media.isAccessibilityElement = NO;
        UIImageView *badge = [[UIImageView alloc] initWithFrame:CGRectZero];
        badge.contentMode = UIViewContentModeCenter;
        badge.tintColor = UIColor.whiteColor;
        badge.backgroundColor = [UIColor colorWithWhite:0 alpha:0.48];
        badge.layer.cornerRadius = 12;
        badge.layer.masksToBounds = YES;
        badge.userInteractionEnabled = NO;
        badge.isAccessibilityElement = NO;
        [tile addSubview:thumbnail];
        [tile addSubview:media];
        [tile addSubview:badge];
        [self addSubview:tile];
        [tiles addObject:tile];
        [staticThumbnails addObject:thumbnail];
        [mediaThumbnails addObject:media];
        [kindBadges addObject:badge];
    }
    self.tiles = tiles.copy;
    self.staticThumbnails = staticThumbnails.copy;
    self.mediaThumbnails = mediaThumbnails.copy;
    self.kindBadges = kindBadges.copy;
    __weak typeof(self) weakSelf = self;
    self.byNumberOfTouchesRequired(1)
        .byMinimumPressDuration(0.45)
        .byAllowableMovement(12)
        .addLongPressGR(^(UILongPressGestureRecognizer *gesture) {
            [weakSelf handleResourceLongPress:gesture];
        });
    self.longPressGR.delegate = self;
    self.longPressGR.cancelsTouchesInView = YES;
    [self reloadTiles];
}

- (void)setItems:(NSArray<JobsOCMediaItem *> *)items {
    if ([_items isEqualToArray:items]) {
        return;
    }
    [self replaceItems:items];
}

- (void)replaceItems:(NSArray<JobsOCMediaItem *> *)items {
    NSArray<JobsOCMediaItem *> *limited = [items subarrayWithRange:NSMakeRange(0, MIN(JobsOCMediaGridLimit, items.count))] ?: @[];
    [self endDrag];
    _items = limited.copy;
    [self reloadTiles];
}

- (void)setEditing:(BOOL)editing {
    if (_editing == editing) {
        return;
    }
    [self endDrag];
    _editing = editing;
    [self reloadTiles];
}

- (void)setSpacing:(CGFloat)spacing {
    _spacing = MAX(0, isfinite(spacing) ? spacing : 0);
    [self updateHeight];
    [self setNeedsLayout];
}

- (void)setAccessibilityIdentifierPrefix:(NSString *)prefix {
    _accessibilityIdentifierPrefix = [prefix copy];
    [self updateAccessibilityLabels];
}

- (NSUInteger)visibleSlotCount {
    return self.items.count + (self.isEditing && self.items.count < JobsOCMediaGridLimit ? 1 : 0);
}

- (NSUInteger)additionSlot {
    return self.visibleSlotCount > self.items.count ? self.items.count : NSNotFound;
}

- (NSUInteger)itemIndexForSlot:(NSUInteger)slot {
    return slot < self.items.count ? slot : NSNotFound;
}

- (void)updateHeight {
    NSUInteger rows = (self.visibleSlotCount + 2) / 3;
    self.displayedRowCount = rows;
    self.rowHeight.active = NO;
    CGFloat ratio = rows / 3.0;
    if (rows == 0) {
        self.rowHeight = [self.heightAnchor constraintEqualToConstant:0];
    } else {
        self.rowHeight = [self.heightAnchor constraintEqualToAnchor:self.widthAnchor
                                                       multiplier:ratio
                                                         constant:(ratio - 1) * self.spacing];
    }
    self.rowHeight.priority = UILayoutPriorityRequired - 1;
    self.rowHeight.active = YES;
    [self invalidateIntrinsicContentSize];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    for (NSUInteger index = 0; index < JobsOCMediaGridLimit; index++) {
        UIButton *tile = self.tiles[index];
        tile.frame = [self frameForSlot:index];
        CGFloat size = CGRectGetWidth(tile.bounds);
        self.staticThumbnails[index].frame = tile.bounds;
        self.mediaThumbnails[index].frame = tile.bounds;
        self.kindBadges[index].frame = CGRectMake(MAX(size - 29, 0), MAX(size - 29, 0), 24, 24);
    }
}

- (void)traitCollectionDidChange:(UITraitCollection *)previousTraitCollection {
    [super traitCollectionDidChange:previousTraitCollection];
    NSUInteger addSlot = self.additionSlot;
    if (addSlot < self.tiles.count &&
        [self.traitCollection hasDifferentColorAppearanceComparedToTraitCollection:previousTraitCollection]) {
        UIColor *outline = [UIColor.separatorColor resolvedColorWithTraitCollection:self.traitCollection];
        self.tiles[addSlot].layer.borderColor = outline.CGColor;
    }
}

- (CGRect)frameForSlot:(NSUInteger)slot {
    CGFloat size = MAX((CGRectGetWidth(self.bounds) - 2 * self.spacing) / 3, 0);
    CGFloat step = size + self.spacing;
    return CGRectMake((slot % 3) * step, (slot / 3) * step, size, size);
}

- (UIView *)makeStaticThumbnailView {
    UIImageView *image = [[UIImageView alloc] initWithFrame:CGRectZero];
    image.contentMode = UIViewContentModeScaleAspectFill;
    image.clipsToBounds = YES;
    return image;
}

- (void)configureStaticThumbnail:(UIView *)view withItem:(JobsOCMediaItem *)item {
    UIImageView *imageView = (UIImageView *)view;
    imageView.image = nil;
    if (!item) {
        return;
    }
    [self prepareThumbnailForItem:item imageView:imageView animated:NO];
}

- (void)prepareThumbnailForItem:(JobsOCMediaItem *)item imageView:(UIImageView *)imageView animated:(BOOL)animated {
    static NSCache<NSString *, UIImage *> *cache;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        cache = [[NSCache alloc] init];
        cache.totalCostLimit = 32 * 1024 * 1024;
    });
    UIImage *image = [cache objectForKey:item.identifier];
    if (image) {
        imageView.image = image;
        return;
    }
    NSUInteger generation = self.reloadGeneration;
    __weak typeof(self) weakSelf = self;
    __weak UIImageView *weakImage = imageView;
    NSUInteger limit = animated ? 144 : 360;
    [item loadImageWithMaximumDimension:limit animated:animated completion:^(UIImage *result, CGSize sourceSize) {
        JobsOCMediaGridView *owner = weakSelf;
        if (result) {
            NSUInteger frameCount = MAX(result.images.count, 1);
            NSUInteger cost = (NSUInteger)(result.size.width * result.size.height) * frameCount * 4;
            [cache setObject:result forKey:item.identifier cost:cost];
        }
        if (owner && owner.reloadGeneration == generation) {
            weakImage.image = result ?: [UIImage systemImageNamed:item.kind == JobsOCMediaKindVideo ? @"film" : @"photo"];
        }
    }];
}

- (void)reloadTiles {
    [self reloadTilesPreservingThumbnails:NO];
}

- (void)reloadTilesPreservingThumbnails:(BOOL)preservingThumbnails {
    if (!preservingThumbnails) {
        self.reloadGeneration++;
    }
    NSUInteger previousRows = self.displayedRowCount;
    NSUInteger rows = (self.visibleSlotCount + 2) / 3;
    if (!self.rowHeight || previousRows != rows) {
        [self updateHeight];
    }
    UIImage *plus = [UIImage systemImageNamed:@"plus"
                            withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:30
                                                                                            weight:UIImageSymbolWeightLight]];
    for (NSUInteger index = 0; index < JobsOCMediaGridLimit; index++) {
        UIButton *tile = self.tiles[index];
        NSUInteger itemIndex = [self itemIndexForSlot:index];
        BOOL isAsset = itemIndex != NSNotFound;
        BOOL add = index == self.additionSlot;
        tile.hidden = !isAsset && !add;
        tile.backgroundColor = isAsset ? UIColor.secondarySystemBackgroundColor : UIColor.clearColor;
        tile.layer.borderWidth = add ? 1 : 0;
        tile.layer.borderColor = [UIColor.separatorColor resolvedColorWithTraitCollection:self.traitCollection].CGColor;
        tile.tag = index;
        [tile setImage:add ? plus : nil forState:UIControlStateNormal];
        if (preservingThumbnails && isAsset) {
            continue;
        }

        JobsOCMediaItem *item = isAsset ? self.items[itemIndex] : nil;
        BOOL isStatic = item && item.kind == JobsOCMediaKindImage;
        UIView *staticView = self.staticThumbnails[index];
        staticView.hidden = !isStatic;
        [self configureStaticThumbnail:staticView withItem:isStatic ? item : nil];
        UIImageView *media = self.mediaThumbnails[index];
        media.hidden = !item || isStatic;
        media.image = nil;
        UIImageView *badge = self.kindBadges[index];
        badge.hidden = media.hidden;
        if (!media.hidden) {
            BOOL animated = item.kind == JobsOCMediaKindAnimatedImage;
            NSString *symbol = animated ? @"photo.on.rectangle" : @"play.fill";
            badge.image = [UIImage systemImageNamed:symbol
                                 withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:11]];
            [self prepareThumbnailForItem:item imageView:media animated:animated];
        }
    }
    [self updateAccessibilityLabels];
    [self setNeedsLayout];
}

- (void)updateAccessibilityLabels {
    for (NSUInteger index = 0; index < self.tiles.count; index++) {
        UIButton *tile = self.tiles[index];
        NSUInteger itemIndex = [self itemIndexForSlot:index];
        if (itemIndex != NSNotFound) {
            JobsOCMediaItem *item = self.items[itemIndex];
            NSString *type = NSLocalizedString(@"图片", nil);
            if (item.kind == JobsOCMediaKindAnimatedImage) {
                type = NSLocalizedString(@"动图", nil);
            } else if (item.kind == JobsOCMediaKindVideo) {
                type = NSLocalizedString(@"视频", nil);
            }
            tile.accessibilityLabel = [NSString stringWithFormat:NSLocalizedString(@"第 %lu 项，%@", nil),
                                       (unsigned long)(itemIndex + 1), type];
            tile.accessibilityIdentifier = [NSString stringWithFormat:@"%@.%lu",
                                            self.accessibilityIdentifierPrefix, (unsigned long)itemIndex];
            [self installAccessibilityActionsOnTile:tile atIndex:itemIndex];
        } else if (index == self.additionSlot) {
            tile.accessibilityIdentifier = [self.accessibilityIdentifierPrefix stringByAppendingString:@".add"];
            tile.accessibilityLabel = NSLocalizedString(@"添加媒体", nil);
            tile.accessibilityCustomActions = nil;
        } else {
            tile.accessibilityIdentifier = nil;
            tile.accessibilityLabel = nil;
            tile.accessibilityCustomActions = nil;
        }
    }
    self.accessibilityElements = [self.tiles subarrayWithRange:NSMakeRange(0, self.visibleSlotCount)];
}

- (void)installAccessibilityActionsOnTile:(UIButton *)tile atIndex:(NSUInteger)index {
    if (!self.isEditing) {
        tile.accessibilityCustomActions = nil;
        return;
    }
    __weak typeof(self) weakSelf = self;
    NSMutableArray<UIAccessibilityCustomAction *> *actions = [NSMutableArray array];
    [actions addObject:[[UIAccessibilityCustomAction alloc] initWithName:NSLocalizedString(@"阅览", nil)
                                                           actionHandler:^BOOL(UIAccessibilityCustomAction *action) {
        return [weakSelf presentResourceAtIndex:index];
    }]];
    [actions addObject:[[UIAccessibilityCustomAction alloc] initWithName:NSLocalizedString(@"删除", nil)
                                                           actionHandler:^BOOL(UIAccessibilityCustomAction *action) {
        return [weakSelf removeItemAtIndex:index];
    }]];
    if (index > 0) {
        [actions addObject:[[UIAccessibilityCustomAction alloc] initWithName:NSLocalizedString(@"向前移动", nil)
                                                               actionHandler:^BOOL(UIAccessibilityCustomAction *action) {
            return [weakSelf moveItemAtIndex:index toIndex:index - 1];
        }]];
    }
    if (index + 1 < self.items.count) {
        [actions addObject:[[UIAccessibilityCustomAction alloc] initWithName:NSLocalizedString(@"向后移动", nil)
                                                               actionHandler:^BOOL(UIAccessibilityCustomAction *action) {
            return [weakSelf moveItemAtIndex:index toIndex:index + 1];
        }]];
    }
    tile.accessibilityCustomActions = actions.copy;
}

- (UIViewController *)hostingController {
    if (self.presenter) {
        return self.presenter;
    }
    UIResponder *responder = self.nextResponder;
    while (responder && ![responder isKindOfClass:UIViewController.class]) {
        responder = responder.nextResponder;
    }
    return (UIViewController *)responder;
}

- (void)tapTile:(UIButton *)tile {
    UIViewController *presenter = [self hostingController];
    if (!presenter.viewIfLoaded.window || presenter.presentedViewController) {
        return;
    }
    if ((NSUInteger)tile.tag == self.additionSlot) {
        [self chooseMediaFrom:presenter];
        return;
    }
    if (!self.isEditing) {
        [self presentResourceAtIndex:[self itemIndexForSlot:tile.tag]];
    }
}

- (BOOL)presentResourceAtIndex:(NSUInteger)index {
    UIViewController *presenter = [self hostingController];
    if (index >= self.items.count || !self.window || !presenter.viewIfLoaded.window || presenter.presentedViewController) {
        return NO;
    }
    JobsOCMediaBrowserViewController *preview = [[JobsOCMediaBrowserViewController alloc] initWithItems:self.items
                                                                                          initialIndex:index];
    preview.previewAccessibilityIdentifier = self.previewAccessibilityIdentifier;
    [presenter presentViewController:preview animated:YES completion:nil];
    return YES;
}

- (void)chooseMediaFrom:(UIViewController *)presenter {
    if (!self.picker) {
        self.picker = [[JobsOCMediaPicker alloc] init];
    }
    __weak typeof(self) weakSelf = self;
    [self.picker presentFrom:presenter capacity:JobsOCMediaGridLimit - self.items.count completion:^(NSArray<JobsOCMediaItem *> *picked, NSError *error) {
        JobsOCMediaGridView *owner = weakSelf;
        if (!owner.isEditing || !owner.window) {
            return;
        }
        [owner insertItems:picked];
        if (error) {
            [owner displaySelectionError:error];
        }
    }];
}

- (void)displaySelectionError:(NSError *)error {
    if (self.onSelectionError) {
        self.onSelectionError(error);
        return;
    }
    UIViewController *controller = [self hostingController];
    if (!controller.viewIfLoaded.window || controller.presentedViewController) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:NSLocalizedString(@"添加媒体", nil)
                                                                   message:error.localizedDescription
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"好", nil) style:UIAlertActionStyleDefault handler:nil]];
    [controller presentViewController:alert animated:YES completion:nil];
}

- (NSUInteger)insertItems:(NSArray<JobsOCMediaItem *> *)items {
    NSUInteger accepted = MIN(items.count, JobsOCMediaGridLimit - self.items.count);
    if (!self.isEditing || accepted == 0) {
        return 0;
    }
    NSArray<JobsOCMediaItem *> *batch = [items subarrayWithRange:NSMakeRange(0, accepted)];
    [self replaceItems:[self.items arrayByAddingObjectsFromArray:batch]];
    [self notifyItemChanges];
    return accepted;
}

- (BOOL)moveItemAtIndex:(NSUInteger)source toIndex:(NSUInteger)destination {
    if (!self.isEditing || source >= self.items.count || destination >= self.items.count || source == destination) {
        return NO;
    }
    NSMutableArray<JobsOCMediaItem *> *updated = [self.items mutableCopy];
    [updated exchangeObjectAtIndex:source withObjectAtIndex:destination];
    [self replaceItems:updated];
    [self notifyItemChanges];
    return YES;
}

- (BOOL)removeItemAtIndex:(NSUInteger)index {
    if (!self.isEditing || index >= self.items.count) {
        return NO;
    }
    [self endDrag];
    UIView *container = self.superview;
    BOOL animate = self.window && CGRectGetWidth(self.bounds) > 0 && !UIAccessibilityIsReduceMotionEnabled();
    BOOL wasFull = self.items.count == JobsOCMediaGridLimit;
    if (animate) {
        [container layoutIfNeeded];
    }

    NSMutableArray<JobsOCMediaItem *> *updated = [self.items mutableCopy];
    [updated removeObjectAtIndex:index];
    _items = updated.copy;

    /// 每个媒体仍由原来的格子负责，未完成的缩略图任务可以继续提交。
    self.tiles = JobsOCMediaGridMovingTileToEnd(self.tiles, index);
    self.staticThumbnails = JobsOCMediaGridMovingTileToEnd(self.staticThumbnails, index);
    self.mediaThumbnails = JobsOCMediaGridMovingTileToEnd(self.mediaThumbnails, index);
    self.kindBadges = JobsOCMediaGridMovingTileToEnd(self.kindBadges, index);
    [self reloadTilesPreservingThumbnails:YES];

    if (animate) {
        UIButton *addTile = self.tiles[self.additionSlot];
        if (wasFull) {
            [UIView performWithoutAnimation:^{
                addTile.frame = [self frameForSlot:self.additionSlot];
                addTile.alpha = 0;
            }];
        }
        [UIView animateWithDuration:0.26
                              delay:0
                            options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                         animations:^{
            [container layoutIfNeeded];
            [self layoutIfNeeded];
            addTile.alpha = 1;
        } completion:nil];
    }
    [self notifyItemChanges];
    return YES;
}

- (void)notifyItemChanges {
    if (self.onItemsChanged) {
        self.onItemsChanged(self.items);
    }
}

- (NSUInteger)assetIndexAtPoint:(CGPoint)point {
    for (NSUInteger slot = 0; slot < self.visibleSlotCount; slot++) {
        if (CGRectContainsPoint(self.tiles[slot].frame, point)) {
            return [self itemIndexForSlot:slot];
        }
    }
    return NSNotFound;
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    CGPoint point = [gestureRecognizer locationInView:self];
    return [self assetIndexAtPoint:point] != NSNotFound;
}

- (void)handleResourceLongPress:(UILongPressGestureRecognizer *)gesture {
    UIWindow *window = self.window;
    if (!window) {
        [self endDrag];
        return;
    }
    CGPoint location = [gesture locationInView:window];
    NSUInteger targetIndex = [self assetIndexAtPoint:[gesture locationInView:self]];
    if (gesture.state == UIGestureRecognizerStateBegan) {
        if (targetIndex == NSNotFound) {
            return;
        }
        [self triggerResourceLongPressFeedback];
        if (self.isEditing) {
            [self startDragOfIndex:targetIndex atPoint:location inWindow:window];
        } else {
            [self presentResourceAtIndex:targetIndex];
        }
    } else if (gesture.state == UIGestureRecognizerStateChanged && self.dragSnapshot) {
        self.dragHasMoved = self.dragHasMoved || [self movedFromDragOrigin:location];
        self.dragSnapshot.center = location;
        BOOL isDeleting = CGRectContainsPoint(self.deleteZone.frame, location);
        self.deleteZone.backgroundColor = JobsOCMediaDeleteZoneColor(isDeleting);
        self.dragSnapshot.transform = isDeleting ? CGAffineTransformMakeScale(0.78, 0.78) : CGAffineTransformIdentity;
    } else if (gesture.state == UIGestureRecognizerStateEnded && self.dragSnapshot) {
        NSUInteger sourceIndex = self.draggedIndex;
        BOOL moved = self.dragHasMoved || [self movedFromDragOrigin:location];
        BOOL isDeleting = CGRectContainsPoint(self.deleteZone.frame, location);
        [self endDrag];
        if (isDeleting) {
            [self removeItemAtIndex:sourceIndex];
        } else if (!moved && sourceIndex == targetIndex) {
            [self presentResourceAtIndex:sourceIndex];
        } else if (targetIndex != NSNotFound) {
            [self moveItemAtIndex:sourceIndex toIndex:targetIndex];
        }
    } else if (gesture.state == UIGestureRecognizerStateFailed || gesture.state == UIGestureRecognizerStateCancelled) {
        [self endDrag];
    }
}

- (BOOL)movedFromDragOrigin:(CGPoint)point {
    CGFloat distance = hypot(point.x - self.dragStartLocation.x, point.y - self.dragStartLocation.y);
    return distance > 12 || !CGRectContainsPoint(self.dragSourceFrame, point);
}

- (void)triggerResourceLongPressFeedback {
    NS_VALID_UNTIL_END_OF_SCOPE UIImpactFeedbackGenerator *feedback;
    if (@available(iOS 17.5, *)) {
        feedback = [UIImpactFeedbackGenerator feedbackGeneratorWithStyle:UIImpactFeedbackStyleHeavy forView:self];
    } else {
        feedback = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleHeavy];
    }
    feedback.byImpactOccurred();
}

- (void)startDragOfIndex:(NSUInteger)index atPoint:(CGPoint)point inWindow:(UIWindow *)window {
    UIButton *tile = self.tiles[index];
    UIView *snapshot = [tile snapshotViewAfterScreenUpdates:NO];
    if (!snapshot) {
        return;
    }
    self.draggedIndex = index;
    self.dragStartLocation = point;
    self.dragSourceFrame = [tile convertRect:tile.bounds toView:window];
    self.dragSnapshot = snapshot;
    snapshot.frame = self.dragSourceFrame;
    snapshot.center = point;
    snapshot.userInteractionEnabled = NO;
    tile.alpha = 0.25;

    [self startWigglingAssets];
    UIView *zone = [self makeDeleteZoneForWindow:window];
    self.deleteZone = zone;
    [window addSubview:zone];
    [window addSubview:snapshot];
}

- (UIView *)makeDeleteZoneForWindow:(UIWindow *)window {
    UIButtonConfiguration *configuration = UIButtonConfiguration.plainButtonConfiguration;
    configuration.title = NSLocalizedString(@"拖动到此处进行删除", nil);
    configuration.image = [UIImage systemImageNamed:@"trash"];
    configuration.imagePlacement = NSDirectionalRectEdgeLeading;
    configuration.imagePadding = 8;
    configuration.baseForegroundColor = UIColor.whiteColor;
    configuration.contentInsets = NSDirectionalEdgeInsetsMake(8, 16, 8 + window.safeAreaInsets.bottom, 16);
    configuration.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *attributes) {
        NSMutableDictionary<NSAttributedStringKey, id> *result = attributes.mutableCopy;
        result[NSFontAttributeName] = [UIFont preferredFontForTextStyle:UIFontTextStyleHeadline];
        return result.copy;
    };

    UIButton *zone = [UIButton buttonWithConfiguration:configuration primaryAction:nil];
    zone.backgroundColor = JobsOCMediaDeleteZoneColor(NO);
    zone.accessibilityIdentifier = @"jobs.mediaGrid.deleteZone";
    zone.isAccessibilityElement = YES;
    zone.accessibilityLabel = configuration.title;
    zone.accessibilityTraits = UIAccessibilityTraitStaticText;
    zone.userInteractionEnabled = NO;
    CGFloat height = 70 + window.safeAreaInsets.bottom;
    zone.frame = CGRectMake(0, CGRectGetHeight(window.bounds) - height, CGRectGetWidth(window.bounds), height);
    zone.autoresizingMask = UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleWidth;
    return zone;
}

- (void)startWigglingAssets {
    if (UIAccessibilityIsReduceMotionEnabled()) {
        return;
    }
    CFTimeInterval now = CACurrentMediaTime();
    for (NSUInteger index = 0; index < self.items.count; index++) {
        CALayer *layer = self.tiles[index].layer;
        CGFloat angle = 0.025 + arc4random_uniform(11) * 0.001;
        CAKeyframeAnimation *wiggle = [CAKeyframeAnimation animationWithKeyPath:@"transform.rotation.z"];
        wiggle.values = @[@(-angle), @(angle), @(-angle)];
        wiggle.duration = 0.22 + arc4random_uniform(9) * 0.01;
        wiggle.repeatCount = HUGE_VALF;
        wiggle.beginTime = [layer convertTime:now fromLayer:nil] - wiggle.duration * arc4random_uniform(100) / 100.0;
        [layer addAnimation:wiggle forKey:JobsOCMediaGridWiggleKey];
    }
}

- (void)endDrag {
    if (self.draggedIndex < self.items.count) {
        self.tiles[self.draggedIndex].alpha = 1;
    }
    if (self.dragSnapshot) {
        for (UIButton *tile in self.tiles) {
            [tile.layer removeAnimationForKey:JobsOCMediaGridWiggleKey];
        }
    }
    self.draggedIndex = NSNotFound;
    self.dragHasMoved = NO;
    [self.dragSnapshot removeFromSuperview];
    [self.deleteZone removeFromSuperview];
    self.dragSnapshot = nil;
    self.deleteZone = nil;
}

- (void)didMoveToWindow {
    [super didMoveToWindow];
    if (!self.window) {
        [self endDrag];
    }
}

@end
