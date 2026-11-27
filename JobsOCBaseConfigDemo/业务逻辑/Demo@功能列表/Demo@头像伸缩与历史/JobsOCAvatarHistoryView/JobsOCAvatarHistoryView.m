//
//  JobsOCAvatarHistoryView.m
//  JobsOCAvatarHistory
//
//  Created by Jobs on 2026年11月26日，星期四.
//

#import "JobsOCAvatarHistoryView.h"
#import <AVFoundation/AVFoundation.h>
#import <Masonry/Masonry.h>

#if __has_include(<JobsOCTimer/JobsOCTimer.h>)
#import <JobsOCTimer/JobsOCTimer.h>
#else
#import "JobsTimer.h"
#endif

static const CGFloat JobsAvatarCompactHeight = 108;
static const CGFloat JobsAvatarCompactDiameter = 76;
static const CGFloat JobsAvatarCollapseScroll = 72;

@implementation JobsOCAvatarHistoryItem

- (instancetype)initWithIdentifier:(NSString *)identifier image:(UIImage *)image {
    return [self initWithIdentifier:identifier image:image videoURL:nil];
}

- (instancetype)initWithIdentifier:(NSString *)identifier image:(UIImage *)image videoURL:(NSURL *)videoURL {
    self = [super init];
    if (self) {
        _identifier = [identifier copy];
        _image = image;
        _videoURL = [videoURL copy];
    }
    return self;
}

@end

@interface JobsOCAvatarHistoryView ()

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) UIImage *placeholder;
@property (nonatomic, copy) NSArray<JobsOCAvatarHistoryItem *> *items;
@property (nonatomic, strong, nullable) JobsOCAvatarHistoryItem *currentItem;
@property (nonatomic) BOOL usesSeparateCurrent;
@property (nonatomic, strong, nullable) AVPlayer *player;
@property (nonatomic, strong, nullable) AVPlayerLayer *playerLayer;
@property (nonatomic, copy, nullable) NSURL *playingURL;
@property (nonatomic, strong) UIView *avatarSurface;
@property (nonatomic, strong) UIImageView *imageView;
@property (nonatomic, strong) UIButton *avatarButton;
@property (nonatomic, strong) UIPageControl *pageControl;
@property (nonatomic, strong) UILongPressGestureRecognizer *longPress;
@property (nonatomic, strong) UISwipeGestureRecognizer *swipeLeft;
@property (nonatomic, strong) UISwipeGestureRecognizer *swipeRight;
@property (nonatomic, strong) MASConstraint *avatarTop;
@property (nonatomic, strong) MASConstraint *avatarWidth;
@property (nonatomic, strong) MASConstraint *avatarHeight;
@property (nonatomic, strong, nullable) JobsTimer *timer;
@property (nonatomic, readwrite, getter=isExpanded) BOOL expanded;
@property (nonatomic, readwrite) NSInteger selectedPage;
@property (nonatomic) BOOL updatingTableHeader;
@property (nonatomic) BOOL touchingAvatar;
@property (nonatomic) CGFloat laidOutWidth;

@end

@implementation JobsOCAvatarHistoryView

- (instancetype)initWithPlaceholder:(UIImage *)placeholder {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _placeholder = placeholder;
        _items = @[];
        [self buildContent];
        NSNotificationCenter *center = NSNotificationCenter.defaultCenter;
        [center addObserver:self selector:@selector(applicationActivityChanged:)
                       name:UIApplicationDidBecomeActiveNotification object:nil];
        [center addObserver:self selector:@selector(applicationActivityChanged:)
                       name:UIApplicationWillResignActiveNotification object:nil];
        [center addObserver:self selector:@selector(applicationActivityChanged:)
                       name:UIAccessibilityReduceMotionStatusDidChangeNotification object:nil];
    }
    return self;
}

- (void)dealloc {
    [_timer stop];
    [_player pause];
    [NSNotificationCenter.defaultCenter removeObserver:self];
}

- (void)buildContent {
    self.clipsToBounds = NO;
    self.avatarSurface = UIView.alloc.init;
    self.avatarSurface.backgroundColor = UIColor.secondarySystemBackgroundColor;
    self.avatarSurface.clipsToBounds = YES;
    [self addSubview:self.avatarSurface];
    [self.avatarSurface mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        self.avatarTop = make.top.equalTo(self).offset((JobsAvatarCompactHeight - JobsAvatarCompactDiameter) / 2);
        self.avatarWidth = make.width.mas_equalTo(JobsAvatarCompactDiameter);
        self.avatarHeight = make.height.mas_equalTo(JobsAvatarCompactDiameter);
    }];

    self.imageView = UIImageView.alloc.init;
    self.imageView.image = self.placeholder;
    self.imageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.avatarSurface addSubview:self.imageView];
    [self.imageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.avatarSurface);
    }];

    self.avatarButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.avatarButton.accessibilityIdentifier = @"jobs.avatarHistory.image";
    [self.avatarButton addTarget:self action:@selector(avatarTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.avatarButton addTarget:self action:@selector(avatarTouchStarted) forControlEvents:UIControlEventTouchDown];
    [self.avatarButton addTarget:self action:@selector(avatarTouchEnded) forControlEvents:
        UIControlEventTouchUpInside | UIControlEventTouchUpOutside | UIControlEventTouchCancel];
    [self.avatarSurface addSubview:self.avatarButton];
    [self.avatarButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.avatarSurface);
    }];

    self.pageControl = UIPageControl.alloc.init;
    self.pageControl.accessibilityIdentifier = @"jobs.avatarHistory.pages";
    self.pageControl.hidesForSinglePage = YES;
    self.pageControl.backgroundStyle = UIPageControlBackgroundStyleProminent;
    [self.pageControl addTarget:self action:@selector(pageChanged) forControlEvents:UIControlEventValueChanged];
    [self.avatarSurface addSubview:self.pageControl];
    [self.pageControl mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.avatarSurface);
        make.bottom.equalTo(self.avatarSurface).offset(-4);
        make.width.lessThanOrEqualTo(self.avatarSurface);
    }];

    self.longPress = [UILongPressGestureRecognizer.alloc initWithTarget:self action:@selector(avatarPressed:)];
    self.swipeLeft = [UISwipeGestureRecognizer.alloc initWithTarget:self action:@selector(avatarSwiped:)];
    self.swipeLeft.direction = UISwipeGestureRecognizerDirectionLeft;
    self.swipeRight = [UISwipeGestureRecognizer.alloc initWithTarget:self action:@selector(avatarSwiped:)];
    self.swipeRight.direction = UISwipeGestureRecognizerDirectionRight;
    for (UIGestureRecognizer *gesture in @[self.longPress, self.swipeLeft, self.swipeRight]) {
        [self.avatarButton addGestureRecognizer:gesture];
    }
    [self updateControls];
    [self applyProgress:0 pull:0];
}

- (void)attachToTableView:(UITableView *)tableView {
    NSParameterAssert(tableView.tableHeaderView == nil || tableView.tableHeaderView == self);
    NSParameterAssert(self.tableView == nil || self.tableView == tableView);
    self.tableView = tableView;
    [self resizeHeader:JobsAvatarCompactHeight];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.playerLayer.frame = self.imageView.bounds;
    CGFloat width = [self availableWidth];
    if (width == self.laidOutWidth || self.updatingTableHeader) {
        return;
    }
    self.laidOutWidth = width;
    if (self.isExpanded) {
        [self resizeHeader:[self expandedHeight]];
    }
    [self tableViewDidScroll];
}

- (void)didMoveToWindow {
    [super didMoveToWindow];
    [self updateTimer];
}

- (void)applyItems:(NSArray<JobsOCAvatarHistoryItem *> *)items {
    NSString *previous = nil;
    if (self.selectedPage < (NSInteger)self.items.count) {
        previous = self.items[self.selectedPage].identifier;
    }
    self.items = [items copy];
    self.selectedPage = MIN(self.selectedPage, MAX(0, (NSInteger)items.count - 1));
    if (previous.length > 0) {
        NSUInteger index = [items indexOfObjectPassingTest:^BOOL(JobsOCAvatarHistoryItem *item, NSUInteger idx, BOOL *stop) {
            return [item.identifier isEqualToString:previous];
        }];
        if (index != NSNotFound) {
            self.selectedPage = (NSInteger)index;
        }
    }
    if (items.count == 0) {
        [self collapse];
    } else {
        [self showSelectedImage:NO];
    }
    [self restartTimer];
}

- (void)applyCurrentItem:(JobsOCAvatarHistoryItem *)current historyItems:(NSArray<JobsOCAvatarHistoryItem *> *)items {
    self.usesSeparateCurrent = YES;
    self.currentItem = current;
    [self applyItems:items];
}

- (void)tableViewDidScroll {
    UITableView *table = self.tableView;
    if (!table || self.updatingTableHeader) {
        return;
    }
    CGFloat displacement = table.contentOffset.y + table.adjustedContentInset.top;
    if (self.isExpanded) {
        if (table.isDragging && displacement >= JobsAvatarCollapseScroll) {
            JobsOCAvatarHistoryItem *selected = [self visibleItem];
            [self collapse];
            if (selected && self.onUserCollapse) {
                self.onUserCollapse(selected);
            }
            return;
        }
        [self applyProgress:1 pull:0];
    } else {
        CGFloat pull = MAX(0, -displacement);
        CGFloat progress = self.items.count == 0 ? 0 : MIN(1, pull / [self expansionPull]);
        [self applyProgress:progress pull:pull];
    }
    [self updateTimer];
}

- (void)tableViewWillEndDraggingWithTargetOffset:(CGPoint *)targetContentOffset {
    UITableView *table = self.tableView;
    if (!table || self.isExpanded || self.items.count == 0) {
        return;
    }
    CGFloat pull = -(table.contentOffset.y + table.adjustedContentInset.top);
    if (pull < [self expansionPull]) {
        return;
    }
    self.expanded = YES;
    self.selectedPage = 0;
    [self resizeHeader:[self expandedHeight]];
    [self applyProgress:1 pull:0];
    [self showSelectedImage:NO];
    targetContentOffset->y = -table.adjustedContentInset.top;
    [self updateTimer];
}

- (void)collapse {
    BOOL wasExpanded = self.isExpanded;
    self.expanded = NO;
    self.selectedPage = 0;
    UITableView *table = self.tableView;
    if (wasExpanded && table) {
        CGFloat difference = [self expandedHeight] - JobsAvatarCompactHeight;
        [self resizeHeader:JobsAvatarCompactHeight];
        self.updatingTableHeader = YES;
        [table setContentOffset:CGPointMake(table.contentOffset.x,
            MAX(-table.adjustedContentInset.top, table.contentOffset.y - difference)) animated:NO];
        self.updatingTableHeader = NO;
    }
    [self applyProgress:0 pull:0];
    [self showSelectedImage:NO];
    [self updateTimer];
}

- (CGFloat)availableWidth {
    CGFloat width = CGRectGetWidth(self.tableView.bounds);
    return width > 0 ? width : MAX(JobsAvatarCompactDiameter, CGRectGetWidth(self.bounds));
}

- (CGFloat)expandedHeight {
    return MIN(280, MAX(196, [self availableWidth] * 0.56));
}

- (CGFloat)expansionPull {
    return [self expandedHeight] - JobsAvatarCompactHeight;
}

- (void)resizeHeader:(CGFloat)height {
    UITableView *table = self.tableView;
    if (!table) {
        return;
    }
    if (table.tableHeaderView == self && CGRectGetHeight(self.frame) == height) {
        return;
    }
    // UIKit takes a tableHeaderView's height from its frame.
    self.updatingTableHeader = YES;
    self.frame = CGRectMake(0, 0, [self availableWidth], height);
    table.tableHeaderView = self;
    self.updatingTableHeader = NO;
}

- (void)applyProgress:(CGFloat)progress pull:(CGFloat)pull {
    CGFloat diameter = MIN(JobsAvatarCompactDiameter, [self availableWidth]);
    CGFloat width = diameter + ([self availableWidth] - diameter) * progress;
    CGFloat height = diameter + ([self expandedHeight] - diameter) * progress;
    CGFloat compactTop = (JobsAvatarCompactHeight - diameter) / 2;
    self.avatarTop.offset(compactTop * (1 - progress) - pull);
    self.avatarWidth.offset(width);
    self.avatarHeight.offset(height);
    self.avatarSurface.layer.cornerRadius = diameter / 2 * (1 - progress);
}

- (void)updateControls {
    BOOL canBrowse = self.isExpanded && self.items.count > 1;
    self.pageControl.hidden = !canBrowse;
    self.pageControl.numberOfPages = (NSInteger)self.items.count;
    self.pageControl.currentPage = self.selectedPage;
    self.swipeLeft.enabled = canBrowse;
    self.swipeRight.enabled = canBrowse;
    self.longPress.enabled = self.isExpanded && self.items.count > 0;
    self.avatarButton.accessibilityLabel = self.accessibilityLabel ?: @"Avatar";
    self.avatarButton.accessibilityValue = self.isExpanded && self.items.count > 0
        ? [NSString stringWithFormat:@"%ld / %lu", (long)self.selectedPage + 1, (unsigned long)self.items.count] : nil;
}

- (JobsOCAvatarHistoryItem *)visibleItem {
    if (self.isExpanded) {
        return self.selectedPage < (NSInteger)self.items.count ? self.items[self.selectedPage] : nil;
    }
    return self.usesSeparateCurrent ? self.currentItem : self.items.firstObject;
}

- (void)showSelectedImage:(BOOL)animated {
    JobsOCAvatarHistoryItem *item = [self visibleItem];
    UIImage *image = item.image ?: self.placeholder;
    NSArray<UIImage *> *frames = image.images;
    [self.imageView stopAnimating];
    self.imageView.animationImages = frames;
    self.imageView.animationDuration = image.duration;
    UIImage *poster = frames.firstObject ?: image;
    if (animated && !UIAccessibilityIsReduceMotionEnabled()) {
        [UIView transitionWithView:self.imageView duration:0.22
                           options:UIViewAnimationOptionTransitionCrossDissolve | UIViewAnimationOptionAllowUserInteraction
                        animations:^{
            self.imageView.image = poster;
        } completion:nil];
    } else {
        self.imageView.image = poster;
    }
    [self showVideoAtURL:self.isExpanded ? item.videoURL : nil];
    [self updateControls];
}

- (void)showVideoAtURL:(NSURL *)url {
    if (url && [url isEqual:self.playingURL]) {
        return;
    }
    if (self.player.currentItem) {
        [NSNotificationCenter.defaultCenter removeObserver:self name:AVPlayerItemDidPlayToEndTimeNotification
                                                   object:self.player.currentItem];
    }
    [self.player pause];
    [self.playerLayer removeFromSuperlayer];
    self.player = nil;
    self.playerLayer = nil;
    self.playingURL = nil;
    if (!url.isFileURL) {
        return;
    }
    self.playingURL = url;
    self.player = [AVPlayer playerWithURL:url];
    self.player.muted = YES;
    self.playerLayer = [AVPlayerLayer playerLayerWithPlayer:self.player];
    self.playerLayer.videoGravity = AVLayerVideoGravityResizeAspectFill;
    self.playerLayer.frame = self.imageView.bounds;
    [self.imageView.layer addSublayer:self.playerLayer];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(videoFinished:)
                                               name:AVPlayerItemDidPlayToEndTimeNotification object:self.player.currentItem];
}

- (void)videoFinished:(NSNotification *)notification {
    if (notification.object == self.player.currentItem) {
        [self.player seekToTime:kCMTimeZero];
        [self updateMedia];
    }
}

- (void)updateMedia {
    BOOL visible = self.isExpanded && self.isPlaybackActive && !self.isInteractionSuspended && self.window != nil &&
        UIApplication.sharedApplication.applicationState == UIApplicationStateActive && !UIAccessibilityIsReduceMotionEnabled();
    if (visible) {
        [self.player play];
        if (self.imageView.animationImages.count > 1 && !self.imageView.isAnimating) {
            [self.imageView startAnimating];
        }
    } else {
        [self.player pause];
        [self.imageView stopAnimating];
    }
}

- (void)selectPage:(NSInteger)page {
    NSInteger count = (NSInteger)self.items.count;
    if (count < 2 || !self.isExpanded) {
        return;
    }
    self.selectedPage = (page + count) % count;
    [self showSelectedImage:YES];
    [self updateMedia];
}

- (void)avatarTapped {
    if (!self.isExpanded && self.onAvatarTap) {
        self.onAvatarTap();
    }
}

- (void)avatarTouchStarted {
    self.touchingAvatar = YES;
    [self updateTimer];
}

- (void)avatarTouchEnded {
    self.touchingAvatar = NO;
    [self updateTimer];
}

- (void)avatarPressed:(UILongPressGestureRecognizer *)gesture {
    if (gesture.state == UIGestureRecognizerStateBegan && self.onLongPressItem &&
        self.selectedPage < (NSInteger)self.items.count) {
        self.onLongPressItem(self.items[self.selectedPage]);
    }
}

- (void)avatarSwiped:(UISwipeGestureRecognizer *)gesture {
    NSInteger delta = gesture.direction == UISwipeGestureRecognizerDirectionLeft ? 1 : -1;
    [self selectPage:self.selectedPage + delta];
    [self restartTimer];
}

- (void)pageChanged {
    [self selectPage:self.pageControl.currentPage];
    [self restartTimer];
}

- (void)setPlaybackActive:(BOOL)playbackActive {
    _playbackActive = playbackActive;
    [self updateTimer];
}

- (void)setInteractionSuspended:(BOOL)interactionSuspended {
    _interactionSuspended = interactionSuspended;
    [self updateTimer];
}

- (void)applicationActivityChanged:(NSNotification *)notification {
    if ([notification.name isEqualToString:UIApplicationWillResignActiveNotification]) {
        [self stopTimer];
        [self.player pause];
        [self.imageView stopAnimating];
        return;
    }
    [self updateTimer];
}

- (BOOL)canPlay {
    UITableView *table = self.tableView;
    return self.isExpanded && self.items.count > 1 && self.isPlaybackActive &&
        !self.isInteractionSuspended && !self.touchingAvatar && self.window != nil && table != nil &&
        UIApplication.sharedApplication.applicationState == UIApplicationStateActive &&
        !UIAccessibilityIsReduceMotionEnabled() && !table.isDragging && !table.isDecelerating &&
        CGRectIntersectsRect([self convertRect:self.bounds toView:table], table.bounds);
}

- (void)updateTimer {
    [self updateMedia];
    if (![self canPlay]) {
        [self stopTimer];
        return;
    }
    if (self.timer) {
        return;
    }
    __weak typeof(self) weakSelf = self;
    self.timer = jobsMakeTimer(^(JobsTimer *timer) {
        timer.byTimerType(JobsTimerTypeNSTimer)
             .byTimerStyle(TimerStyle_clockwise)
             .byTimeInterval(4)
             .byStartTime(0)
             .byOnTick(^(__unused CGFloat time) {
                 typeof(self) strongSelf = weakSelf;
                 if ([strongSelf canPlay]) {
                     [strongSelf selectPage:strongSelf.selectedPage + 1];
                 }
             });
    });
    self.timer.repeats = YES;
    self.timer.start();
}

- (void)stopTimer {
    [self.timer stop];
    self.timer = nil;
}

- (void)restartTimer {
    [self stopTimer];
    [self updateTimer];
}

@end
