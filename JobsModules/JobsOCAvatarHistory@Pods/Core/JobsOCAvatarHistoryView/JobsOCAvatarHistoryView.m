//
//  JobsOCAvatarHistoryView.m
//  JobsOCAvatarHistory
//
//  Created by Jobs on 2026年11月26日，星期四.
//

#import "JobsOCAvatarHistoryView.h"
#import <AudioToolbox/AudioToolbox.h>
#import <Masonry/Masonry.h>
#import <ZFPlayer/ZFAVPlayerManager.h>
#import <ZFPlayer/ZFPlayerController.h>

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
@property (nonatomic, strong, nullable) ZFPlayerController *player;
@property (nonatomic, copy, nullable) NSURL *playingURL;
@property (nonatomic, copy, nullable) NSURL *videoSourceURL;
@property (nonatomic, strong, nullable) NSObject *preparationToken;
@property (nonatomic, copy, nullable) dispatch_block_t cancelPreparation;
@property (nonatomic) BOOL preparationFailed;
@property (nonatomic) SystemSoundID expansionSound;
@property (nonatomic, strong) UIImpactFeedbackGenerator *expansionFeedback;
@property (nonatomic, strong) UIView *avatarSurface;
@property (nonatomic, strong) UIImageView *imageView;
@property (nonatomic, strong) UIButton *avatarButton;
@property (nonatomic, strong) UIButton *videoSoundButton;
@property (nonatomic, strong) UIStackView *downloadBox;
@property (nonatomic, strong) UILabel *downloadLabel;
@property (nonatomic, strong) UIProgressView *downloadProgress;
@property (nonatomic, strong) UIActivityIndicatorView *bufferActivity;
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
@property (nonatomic, readwrite) BOOL containsVideo;
@property (nonatomic) CGFloat laidOutWidth;

@end

@implementation JobsOCAvatarHistoryView

- (instancetype)initWithPlaceholder:(UIImage *)placeholder {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _placeholder = placeholder;
        _items = @[];
        _automaticPagingEnabled = YES;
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
    [_player stop];
    if (_cancelPreparation) {
        _cancelPreparation();
    }
    if (_expansionSound) {
        AudioServicesDisposeSystemSoundID(_expansionSound);
    }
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
    [self.avatarSurface addSubview:self.videoSoundButton];
    [self.videoSoundButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.avatarSurface).offset(12);
        make.trailing.equalTo(self.avatarSurface).offset(-12);
        make.width.height.mas_equalTo(44);
    }];
    [self buildVideoProgress];
    self.bufferActivity = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleLarge];
    self.bufferActivity.color = UIColor.whiteColor;
    self.bufferActivity.backgroundColor = [UIColor.blackColor colorWithAlphaComponent:0.7];
    self.bufferActivity.layer.cornerRadius = 12;
    self.bufferActivity.accessibilityIdentifier = @"jobs.avatarHistory.buffering";
    self.bufferActivity.userInteractionEnabled = NO;
    [self.avatarSurface addSubview:self.bufferActivity];
    [self.bufferActivity mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.avatarSurface);
        make.width.height.mas_equalTo(48);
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

- (void)buildVideoProgress {
    self.downloadLabel = UILabel.alloc.init;
    self.downloadLabel.textAlignment = NSTextAlignmentCenter;
    self.downloadLabel.font = [UIFont preferredFontForTextStyle:UIFontTextStyleFootnote];
    self.downloadLabel.textColor = UIColor.whiteColor;
    self.downloadLabel.numberOfLines = 0;
    self.downloadProgress = [UIProgressView.alloc initWithProgressViewStyle:UIProgressViewStyleDefault];
    self.downloadProgress.progressTintColor = UIColor.whiteColor;
    self.downloadBox = [UIStackView.alloc initWithArrangedSubviews:@[
        self.downloadLabel, self.downloadProgress
    ]];
    self.downloadBox.axis = UILayoutConstraintAxisVertical;
    self.downloadBox.spacing = 8;
    self.downloadBox.layoutMarginsRelativeArrangement = YES;
    self.downloadBox.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(10, 12, 10, 12);
    self.downloadBox.backgroundColor = [UIColor.blackColor colorWithAlphaComponent:0.85];
    self.downloadBox.layer.cornerRadius = 12;
    self.downloadBox.userInteractionEnabled = NO;
    self.downloadBox.hidden = YES;
    self.downloadLabel.accessibilityIdentifier = @"jobs.avatarHistory.downloadProgress";
    [self.avatarSurface addSubview:self.downloadBox];
    [self.downloadBox mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.avatarSurface);
        make.top.equalTo(self.avatarSurface.mas_centerY).offset(32);
        make.width.mas_equalTo(156);
    }];
}

- (UIButton *)videoSoundButton {
    if (!_videoSoundButton) {
        _videoSoundButton = [UIButton buttonWithType:UIButtonTypeSystem];
        _videoSoundButton.accessibilityIdentifier = @"jobs.avatarHistory.videoSound";
        [_videoSoundButton addTarget:self action:@selector(toggleVideoAudio) forControlEvents:UIControlEventTouchUpInside];
    }
    return _videoSoundButton;
}

- (UIImpactFeedbackGenerator *)expansionFeedback {
    if (!_expansionFeedback) {
        _expansionFeedback = [UIImpactFeedbackGenerator.alloc initWithStyle:UIImpactFeedbackStyleLight];
    }
    return _expansionFeedback;
}

- (void)attachToTableView:(UITableView *)tableView {
    NSParameterAssert(tableView.tableHeaderView == nil || tableView.tableHeaderView == self);
    NSParameterAssert(self.tableView == nil || self.tableView == tableView);
    self.tableView = tableView;
    [self resizeHeader:JobsAvatarCompactHeight];
}

- (void)layoutSubviews {
    [super layoutSubviews];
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
    self.containsVideo = self.usesSeparateCurrent && self.currentItem.videoURL != nil;
    if (!self.containsVideo) {
        self.containsVideo = [items indexOfObjectPassingTest:^BOOL(
            JobsOCAvatarHistoryItem *item, NSUInteger index, BOOL *stop) {
            return item.videoURL != nil;
        }] != NSNotFound;
    }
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
        CGFloat maximumPull = [self expansionPull];
        CGFloat pull = MAX(0, -displacement);
        // Cap the header geometry while UIKit owns the pan and release velocity.
        CGFloat progress = self.items.count == 0 ? 0 : MIN(1, pull / maximumPull);
        if (table.panGestureRecognizer.state == UIGestureRecognizerStateBegan && self.items.count > 0) {
            [self.expansionFeedback prepare];
        }
        [self applyProgress:progress pull:pull];
    }
    [self updateTimer];
}

- (void)tableViewWillEndDraggingWithTargetOffset:(CGPoint *)targetContentOffset {
    UITableView *table = self.tableView;
    if (!table || !targetContentOffset || self.isExpanded || self.items.count == 0 ||
        self.isInteractionSuspended || table.panGestureRecognizer.state == UIGestureRecognizerStateCancelled) {
        return;
    }
    CGFloat pull = -(table.contentOffset.y + table.adjustedContentInset.top);
    if (pull + 0.5 < [self expansionPull]) {
        return;
    }
    self.expanded = YES;
    self.selectedPage = 0;
    [self resizeHeader:[self expandedHeight]];
    [self applyProgress:1 pull:0];
    [self showSelectedImage:NO];
    targetContentOffset->y = -table.adjustedContentInset.top;
    [self.expansionFeedback impactOccurred];
    if (self.expansionSound) {
        AudioServicesPlaySystemSound(self.expansionSound);
    }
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
    self.pageControl.numberOfPages = (NSInteger)self.items.count;
    self.pageControl.currentPage = self.selectedPage;
    self.pageControl.hidden = !canBrowse;
    self.swipeLeft.enabled = canBrowse;
    self.swipeRight.enabled = canBrowse;
    self.longPress.enabled = self.isExpanded && self.items.count > 0;
    self.avatarButton.accessibilityLabel = self.accessibilityLabel ?: @"Avatar";
    self.avatarButton.accessibilityValue = self.isExpanded && self.items.count > 0
        ? [NSString stringWithFormat:@"%ld / %lu", (long)self.selectedPage + 1, (unsigned long)self.items.count] : nil;
    [self updateVideoSoundButton];
}

- (void)updateVideoSoundButton {
    self.videoSoundButton.hidden = !self.isExpanded || self.player == nil;
    if (self.videoSoundButton.hidden) {
        return;
    }
    BOOL muted = self.player.currentPlayerManager.isMuted;
    UIButtonConfiguration *configuration = UIButtonConfiguration.filledButtonConfiguration;
    configuration.cornerStyle = UIButtonConfigurationCornerStyleCapsule;
    configuration.baseBackgroundColor = UIColor.blackColor;
    configuration.baseForegroundColor = UIColor.whiteColor;
    configuration.image = [UIImage systemImageNamed:muted ? @"speaker.slash.fill" : @"speaker.wave.2.fill"];
    self.videoSoundButton.configuration = configuration;
    self.videoSoundButton.accessibilityLabel = muted
        ? NSLocalizedString(@"Unmute avatar video", nil) : NSLocalizedString(@"Mute avatar video", nil);
}

- (void)toggleVideoAudio {
    if (!self.isExpanded || !self.player || !self.isPlaybackActive || self.isInteractionSuspended) {
        return;
    }
    id<ZFPlayerMediaPlayback> manager = self.player.currentPlayerManager;
    manager.muted = !manager.isMuted;
    [self updateVideoSoundButton];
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
    NSArray<UIImage *> *frames = self.isExpanded && item.videoURL ? nil : image.images;
    [self.imageView stopAnimating];
    self.imageView.animationImages = frames;
    self.imageView.animationDuration = image.duration;
    UIImage *poster = image.images.firstObject ?: image;
    if (animated && !UIAccessibilityIsReduceMotionEnabled()) {
        [UIView transitionWithView:self.imageView duration:0.22
                           options:UIViewAnimationOptionTransitionCrossDissolve | UIViewAnimationOptionAllowUserInteraction
                        animations:^{
            self.imageView.image = poster;
        } completion:nil];
    } else {
        self.imageView.image = poster;
    }
    NSURL *source = self.isExpanded ? item.videoURL : nil;
    if (self.videoSourceURL != source && ![self.videoSourceURL isEqual:source]) {
        [self stopPreparingVideo];
        self.videoSourceURL = source;
        self.preparationFailed = NO;
        [self showVideoAtURL:self.prepareVideo ? nil : source];
    }
    [self updateControls];
}

- (void)updateDownloadProgress:(double)fraction {
    NSString *title = self.videoLoadingTitle ?: NSLocalizedString(@"Downloading", nil);
    BOOL hasFraction = fraction >= 0;
    self.downloadBox.hidden = NO;
    self.downloadProgress.hidden = !hasFraction;
    [self updateBufferActivity];
    if (hasFraction) {
        self.downloadProgress.progress = MIN(fraction, 1);
        self.downloadLabel.text = [NSString stringWithFormat:@"%@ %ld%%", title,
            (long)lround(self.downloadProgress.progress * 100)];
    } else {
        self.downloadLabel.text = title;
    }
}

- (void)stopPreparingVideo {
    self.preparationToken = nil;
    dispatch_block_t cancel = self.cancelPreparation;
    self.cancelPreparation = nil;
    if (cancel) {
        cancel();
    }
    self.downloadBox.hidden = YES;
    [self updateBufferActivity];
}

- (void)prepareVisibleVideo {
    if (!self.prepareVideo || !self.videoSourceURL || self.player ||
        self.preparationToken || self.preparationFailed) {
        return;
    }
    NSObject *token = NSObject.new;
    self.preparationToken = token;
    [self updateDownloadProgress:-1];
    __weak typeof(self) weakSelf = self;
    self.cancelPreparation = self.prepareVideo(self.videoSourceURL, ^(double fraction) {
        dispatch_async(dispatch_get_main_queue(), ^{
            typeof(self) owner = weakSelf;
            if (owner.preparationToken == token) {
                [owner updateDownloadProgress:fraction];
            }
        });
    }, ^(NSURL *localURL) {
        dispatch_async(dispatch_get_main_queue(), ^{
            typeof(self) owner = weakSelf;
            if (owner.preparationToken != token) {
                return;
            }
            owner.cancelPreparation = nil;
            [owner stopPreparingVideo];
            owner.preparationFailed = !localURL.isFileURL;
            [owner showVideoAtURL:localURL];
            [owner updateVideoSoundButton];
            [owner updateMedia];
        });
    });
}

- (void)showVideoAtURL:(NSURL *)url {
    if (url && [url isEqual:self.playingURL]) {
        return;
    }
    ZFPlayerController *previous = self.player;
    self.player = nil;
    [previous stop];
    [self.bufferActivity stopAnimating];
    self.playingURL = nil;
    if (!url.isFileURL) {
        return;
    }
    self.playingURL = url;
    ZFAVPlayerManager *manager = [[ZFAVPlayerManager alloc] init];
    manager.shouldAutoPlay = NO;
    manager.muted = YES;
    manager.scalingMode = ZFPlayerScalingModeAspectFill;
    ZFPlayerController *player = [[ZFPlayerController alloc] initWithPlayerManager:manager containerView:self.imageView];
    self.player = player;
    player.customAudioSession = YES;
    player.pauseWhenAppResignActive = NO;
    player.disableGestureTypes = ZFPlayerDisableGestureTypesAll;
    __weak typeof(self) weakSelf = self;
    player.playerLoadStateChanged = ^(id<ZFPlayerMediaPlayback> asset, __unused ZFPlayerLoadState state) {
        JobsOCAvatarHistoryView *owner = weakSelf;
        if (owner.player.currentPlayerManager == asset) {
            [owner updateBufferActivity];
        }
    };
    player.playerPlayFailed = ^(id<ZFPlayerMediaPlayback> asset, __unused id error) {
        JobsOCAvatarHistoryView *owner = weakSelf;
        if (owner.player.currentPlayerManager == asset) {
            [owner.bufferActivity stopAnimating];
        }
    };
    player.playerDidToEnd = ^(id<ZFPlayerMediaPlayback> asset) {
        JobsOCAvatarHistoryView *owner = weakSelf;
        if (owner.player.currentPlayerManager == asset && owner.isExpanded && [owner canDisplayMedia]) {
            [asset replay];
        }
    };
    player.assetURL = url;
}

- (BOOL)canDisplayMedia {
    return self.isPlaybackActive && !self.isInteractionSuspended && self.window != nil &&
        UIApplication.sharedApplication.applicationState == UIApplicationStateActive && !UIAccessibilityIsReduceMotionEnabled();
}

- (void)updateBufferActivity {
    id<ZFPlayerMediaPlayback> manager = self.player.currentPlayerManager;
    if ([self canDisplayMedia] && self.isExpanded && (self.preparationToken ||
        (manager.loadState & (ZFPlayerLoadStatePrepare | ZFPlayerLoadStateStalled)) != 0)) {
        [self.bufferActivity startAnimating];
    } else {
        [self.bufferActivity stopAnimating];
    }
}

- (void)updateMedia {
    BOOL visible = [self canDisplayMedia];
    if (visible && self.isExpanded) {
        [self prepareVisibleVideo];
        [self.player.currentPlayerManager play];
    } else {
        [self stopPreparingVideo];
        id<ZFPlayerMediaPlayback> manager = self.player.currentPlayerManager;
        [manager pause];
        if (manager && !manager.isMuted) {
            manager.muted = YES;
            [self updateVideoSoundButton];
        }
    }
    [self updateBufferActivity];
    if (visible) {
        if (self.imageView.animationImages.count > 1 && !self.imageView.isAnimating) {
            [self.imageView startAnimating];
        }
    } else {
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

- (void)setAutomaticPagingEnabled:(BOOL)automaticPagingEnabled {
    _automaticPagingEnabled = automaticPagingEnabled;
    [self updateTimer];
}

- (void)setExpansionSoundURL:(NSURL *)expansionSoundURL {
    if ([_expansionSoundURL isEqual:expansionSoundURL]) {
        return;
    }
    _expansionSoundURL = [expansionSoundURL copy];
    if (_expansionSound) {
        AudioServicesDisposeSystemSoundID(_expansionSound);
        _expansionSound = 0;
    }
    if (expansionSoundURL.isFileURL) {
        SystemSoundID sound = 0;
        if (AudioServicesCreateSystemSoundID((__bridge CFURLRef)expansionSoundURL, &sound) == kAudioServicesNoError) {
            _expansionSound = sound;
        }
    }
}

- (void)applicationActivityChanged:(NSNotification *)notification {
    if ([notification.name isEqualToString:UIApplicationWillResignActiveNotification]) {
        [self stopTimer];
        [self stopPreparingVideo];
        [self.player.currentPlayerManager pause];
        self.player.currentPlayerManager.muted = YES;
        [self updateVideoSoundButton];
        [self.bufferActivity stopAnimating];
        [self.imageView stopAnimating];
        return;
    }
    [self updateTimer];
}

- (void)showMediaSourceSheetFrom:(UIViewController *)presenter
                   libraryTitle:(NSString *)libraryTitle
                    cameraTitle:(NSString *)cameraTitle
                    cancelTitle:(NSString *)cancelTitle
                      selection:(void (^)(JobsOCMediaSource source))selection {
    __weak typeof(self) weakSelf = self;
    BOOL presented = [JobsOCMediaSourceSheetViewController presentFrom:presenter
                                                         libraryTitle:libraryTitle
                                                          cameraTitle:cameraTitle
                                                          cancelTitle:cancelTitle
                                                            selection:^(JobsOCMediaSource source) {
        if (source == JobsOCMediaSourceCancel) {
            weakSelf.interactionSuspended = NO;
        }
        selection(source);
    }];
    if (presented) {
        self.interactionSuspended = YES;
    }
}

- (BOOL)canPlay {
    UITableView *table = self.tableView;
    return self.isAutomaticPagingEnabled && !self.containsVideo &&
        self.isExpanded && self.items.count > 1 && self.isPlaybackActive &&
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
