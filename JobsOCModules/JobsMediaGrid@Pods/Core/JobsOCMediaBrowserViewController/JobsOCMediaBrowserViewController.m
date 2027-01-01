//
//  JobsOCMediaBrowserViewController.m
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaBrowserViewController.h"
#import "JobsOCMediaPage.h"
#import <AVFoundation/AVFoundation.h>

#if __has_include(<JobsOCDSL/UIView+Gesture.h>)
#import <JobsOCDSL/UIView+Gesture.h>
#else
#import "UIView+Gesture.h"
#endif

@interface JobsOCMediaBrowserViewController () <UIScrollViewDelegate, UIGestureRecognizerDelegate>

@property (nonatomic, copy) NSArray<JobsOCMediaItem *> *items;
@property (nonatomic, copy) NSArray<JobsOCMediaPage *> *pages;
@property (nonatomic, copy) NSArray<UIView *> *dots;
@property (nonatomic, strong) NSMutableDictionary<NSNumber *, NSValue *> *imageSizes;
@property (nonatomic, strong) UIScrollView *pager;
@property (nonatomic, strong) UIStackView *indicator;
@property (nonatomic, strong) UIButton *muteButton;
@property (nonatomic, strong) UIButton *closeButton;
@property (nonatomic, strong) AVPlayer *player;
@property (nonatomic, weak) JobsOCMediaPage *playingPage;
@property (nonatomic, strong) id playbackEndObserver;
@property (nonatomic, readwrite) NSUInteger currentIndex;
@property (nonatomic) CGSize previousPageSize;
@property (nonatomic, getter=isMuted) BOOL muted;

@end

@implementation JobsOCMediaBrowserViewController

- (instancetype)initWithItems:(NSArray<JobsOCMediaItem *> *)items initialIndex:(NSUInteger)initialIndex {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _items = [[items subarrayWithRange:NSMakeRange(0, MIN(items.count, 9))] copy];
        _currentIndex = MIN(initialIndex, _items.count ? _items.count - 1 : 0);
        _muted = YES;
        _imageSizes = [NSMutableDictionary dictionary];
        _previewAccessibilityIdentifier = @"jobs.mediaGrid.preview";
        self.modalPresentationStyle = UIModalPresentationFullScreen;
        self.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    }
    return self;
}

- (BOOL)prefersStatusBarHidden {
    return YES;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.blackColor;
    self.view.accessibilityIdentifier = self.previewAccessibilityIdentifier;
    self.view.accessibilityViewIsModal = YES;
    [self.view addSubview:self.pager];
    [self.view addSubview:self.indicator];
    [self.view addSubview:self.closeButton];
    [self.view addSubview:self.muteButton];

    UILayoutGuide *safeArea = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.closeButton.leadingAnchor constraintEqualToAnchor:safeArea.leadingAnchor constant:16],
        [self.closeButton.topAnchor constraintEqualToAnchor:safeArea.topAnchor constant:10],
        [self.muteButton.trailingAnchor constraintEqualToAnchor:safeArea.trailingAnchor constant:-16],
        [self.muteButton.topAnchor constraintEqualToAnchor:self.closeButton.topAnchor],
        [self.indicator.centerXAnchor constraintEqualToAnchor:safeArea.centerXAnchor],
        [self.indicator.bottomAnchor constraintEqualToAnchor:safeArea.bottomAnchor constant:-20],
    ]];

    NSMutableArray<JobsOCMediaPage *> *pages = [NSMutableArray arrayWithCapacity:self.items.count];
    NSMutableArray<UIView *> *dots = [NSMutableArray arrayWithCapacity:self.items.count];
    [self.items enumerateObjectsUsingBlock:^(JobsOCMediaItem *item, NSUInteger index, BOOL *stop) {
        JobsOCMediaPage *page = [[JobsOCMediaPage alloc] initWithItem:item];
        __weak typeof(self) weakSelf = self;
        page.imageDidLoad = ^(CGSize size) {
            if (!CGSizeEqualToSize(size, CGSizeZero)) {
                weakSelf.imageSizes[@(index)] = [NSValue valueWithCGSize:size];
                [weakSelf updateAccessibility];
            }
        };
        [pages addObject:page];
        [self.pager addSubview:page];
        UIView *dot = [[UIView alloc] initWithFrame:CGRectZero];
        dot.translatesAutoresizingMaskIntoConstraints = NO;
        dot.layer.cornerRadius = 4;
        dot.layer.borderWidth = 1;
        dot.layer.borderColor = UIColor.whiteColor.CGColor;
        [self.indicator addArrangedSubview:dot];
        [dots addObject:dot];
        [NSLayoutConstraint activateConstraints:@[
            [dot.heightAnchor constraintEqualToConstant:8],
            [dot.widthAnchor constraintEqualToConstant:8],
        ]];
    }];
    self.pages = pages.copy;
    self.dots = dots.copy;
    __weak typeof(self) weakSelf = self;
    self.view.addPanGR(^(UIPanGestureRecognizer *gesture) {
        [weakSelf panToDismiss:gesture];
    });
    UIPanGestureRecognizer *dismissGesture = self.view.panGR;
    dismissGesture.delegate = self;
    [self.pager.panGestureRecognizer requireGestureRecognizerToFail:dismissGesture];
    [self updatePage];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGSize size = self.view.bounds.size;
    if (CGSizeEqualToSize(size, self.previousPageSize)) {
        return;
    }
    self.previousPageSize = size;
    self.pager.frame = self.view.bounds;
    [self.pages enumerateObjectsUsingBlock:^(JobsOCMediaPage *page, NSUInteger index, BOOL *stop) {
        page.frame = CGRectMake(size.width * index, 0, size.width, size.height);
    }];
    self.pager.contentSize = CGSizeMake(size.width * self.pages.count, size.height);
    self.pager.contentOffset = CGPointMake(size.width * self.currentIndex, 0);
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self startCurrentVideo];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self stopVideo];
}

- (void)dealloc {
    if (_playbackEndObserver) {
        [NSNotificationCenter.defaultCenter removeObserver:_playbackEndObserver];
    }
}

- (UIScrollView *)pager {
    if (!_pager) {
        _pager = [[UIScrollView alloc] initWithFrame:CGRectZero];
        _pager.pagingEnabled = YES;
        _pager.showsHorizontalScrollIndicator = NO;
        _pager.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        _pager.delegate = self;
        _pager.accessibilityIdentifier = @"jobs.mediaGrid.pager";
    }
    return _pager;
}

- (UIStackView *)indicator {
    if (!_indicator) {
        _indicator = [[UIStackView alloc] initWithFrame:CGRectZero];
        _indicator.translatesAutoresizingMaskIntoConstraints = NO;
        _indicator.spacing = 8;
        _indicator.isAccessibilityElement = YES;
        _indicator.accessibilityIdentifier = @"jobs.mediaGrid.pageIndicator";
        _indicator.accessibilityLabel = NSLocalizedString(@"媒体浏览进度", nil);
    }
    return _indicator;
}

- (UIButton *)closeButton {
    if (!_closeButton) {
        _closeButton = [self buttonWithSymbol:@"xmark" action:@selector(closePreview)];
        _closeButton.accessibilityLabel = NSLocalizedString(@"关闭预览", nil);
        _closeButton.accessibilityIdentifier = @"jobs.mediaGrid.close";
    }
    return _closeButton;
}

- (UIButton *)muteButton {
    if (!_muteButton) {
        _muteButton = [self buttonWithSymbol:@"speaker.slash.fill" action:@selector(toggleSound)];
        _muteButton.accessibilityIdentifier = @"jobs.mediaGrid.mute";
    }
    return _muteButton;
}

- (UIButton *)buttonWithSymbol:(NSString *)symbol action:(SEL)action {
    UIButtonConfiguration *configuration = UIButtonConfiguration.filledButtonConfiguration;
    configuration.image = [UIImage systemImageNamed:symbol];
    configuration.baseForegroundColor = UIColor.whiteColor;
    configuration.baseBackgroundColor = [UIColor colorWithWhite:0.18 alpha:0.9];
    configuration.cornerStyle = UIButtonConfigurationCornerStyleCapsule;
    UIButton *button = [UIButton buttonWithConfiguration:configuration primaryAction:nil];
    button.translatesAutoresizingMaskIntoConstraints = NO;
    [button addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    [NSLayoutConstraint activateConstraints:@[
        [button.widthAnchor constraintEqualToConstant:48],
        [button.heightAnchor constraintEqualToConstant:48],
    ]];
    return button;
}

- (void)updatePage {
    [self.dots enumerateObjectsUsingBlock:^(UIView *dot, NSUInteger index, BOOL *stop) {
        dot.backgroundColor = index == self.currentIndex ? UIColor.whiteColor : UIColor.clearColor;
    }];
    [self.pages enumerateObjectsUsingBlock:^(JobsOCMediaPage *page, NSUInteger index, BOOL *stop) {
        if (labs((NSInteger)index - (NSInteger)self.currentIndex) <= 1) {
            [page loadImageIfNeeded];
        } else {
            [page unloadImage];
        }
    }];
    self.muteButton.hidden = !self.items.count || self.items[self.currentIndex].kind != JobsOCMediaKindVideo;
    [self configureSoundButton];
    [self updateAccessibility];
}

- (void)updateAccessibility {
    self.indicator.accessibilityValue = [NSString stringWithFormat:@"%lu / %lu",
                                          (unsigned long)(self.items.count ? self.currentIndex + 1 : 0),
                                          (unsigned long)self.items.count];
    CGSize size = self.imageSizes[@(self.currentIndex)].CGSizeValue;
    self.view.accessibilityValue = CGSizeEqualToSize(size, CGSizeZero)
        ? nil : [NSString stringWithFormat:@"%.0f×%.0f", size.width, size.height];
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    [self.player pause];
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    [self selectPageAtCurrentOffset];
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    if (!decelerate) {
        [self selectPageAtCurrentOffset];
    }
}

- (void)selectPageAtCurrentOffset {
    CGFloat width = CGRectGetWidth(self.pager.bounds);
    if (width <= 0 || !self.pages.count) {
        return;
    }
    NSUInteger index = (NSUInteger)MAX(0, round(self.pager.contentOffset.x / width));
    self.currentIndex = MIN(index, self.pages.count - 1);
    [self updatePage];
    [self startCurrentVideo];
}

- (void)startCurrentVideo {
    if (!self.pages.count || self.items[self.currentIndex].kind != JobsOCMediaKindVideo) {
        [self stopVideo];
        return;
    }
    JobsOCMediaPage *page = self.pages[self.currentIndex];
    if (page == self.playingPage) {
        [self.player play];
        return;
    }
    [self stopVideo];
    NSURL *URL = self.items[self.currentIndex].URL;
    if (!URL) {
        return;
    }
    self.player = [AVPlayer playerWithURL:URL];
    self.player.muted = self.isMuted;
    [page showPlayer:self.player];
    self.playingPage = page;
    __weak AVPlayer *weakPlayer = self.player;
    self.playbackEndObserver = [NSNotificationCenter.defaultCenter addObserverForName:AVPlayerItemDidPlayToEndTimeNotification
                                                                               object:self.player.currentItem
                                                                                queue:NSOperationQueue.mainQueue
                                                                           usingBlock:^(NSNotification *event) {
        [weakPlayer seekToTime:kCMTimeZero];
        [weakPlayer play];
    }];
    [self.player play];
}

- (void)stopVideo {
    [self.player pause];
    if (self.playbackEndObserver) {
        [NSNotificationCenter.defaultCenter removeObserver:self.playbackEndObserver];
        self.playbackEndObserver = nil;
    }
    [self.playingPage showPlayer:nil];
    self.playingPage = nil;
    self.player = nil;
}

- (void)toggleSound {
    self.muted = !self.isMuted;
    self.player.muted = self.isMuted;
    [self configureSoundButton];
}

- (void)configureSoundButton {
    UIButtonConfiguration *configuration = self.muteButton.configuration;
    configuration.image = [UIImage systemImageNamed:self.isMuted ? @"speaker.slash.fill" : @"speaker.wave.2.fill"];
    self.muteButton.configuration = configuration;
    self.muteButton.accessibilityLabel = self.isMuted ? NSLocalizedString(@"开启声音", nil) : NSLocalizedString(@"关闭声音", nil);
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gesture {
    if (!self.pages.count || self.pages[self.currentIndex].zoomScale > 1.01) {
        return NO;
    }
    CGPoint velocity = [(UIPanGestureRecognizer *)gesture velocityInView:self.view];
    return fabs(velocity.y) > fabs(velocity.x);
}

- (void)panToDismiss:(UIPanGestureRecognizer *)gesture {
    CGFloat distance = [gesture translationInView:self.view].y;
    if (gesture.state == UIGestureRecognizerStateChanged) {
        self.pager.transform = CGAffineTransformMakeTranslation(0, distance);
    } else if (gesture.state == UIGestureRecognizerStateEnded &&
               (fabs(distance) > 105 || (fabs(distance) > 30 && fabs([gesture velocityInView:self.view].y) > 650))) {
        [self closePreview];
    } else if (gesture.state == UIGestureRecognizerStateEnded || gesture.state == UIGestureRecognizerStateCancelled) {
        [UIView animateWithDuration:0.22 animations:^{
            self.pager.transform = CGAffineTransformIdentity;
        }];
    }
}

- (BOOL)accessibilityPerformEscape {
    [self closePreview];
    return YES;
}

- (void)closePreview {
    [self stopVideo];
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end
