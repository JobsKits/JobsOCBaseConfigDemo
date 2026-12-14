//
//  JobsOCMediaPage.m
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaPage.h"

#if __has_include(<JobsOCDSL/UIView+Gesture.h>)
#import <JobsOCDSL/UIView+Gesture.h>
#else
#import "UIView+Gesture.h"
#endif
#import <AVFoundation/AVFoundation.h>

@interface JobsOCMediaPage () <UIScrollViewDelegate>

@property (nonatomic, strong) JobsOCMediaItem *item;
@property (nonatomic, strong) UIScrollView *zoomView;
@property (nonatomic, strong) UIImageView *imageView;
@property (nonatomic, strong) AVPlayerLayer *playerLayer;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) BOOL loadStarted;

@end

@implementation JobsOCMediaPage

- (instancetype)initWithItem:(JobsOCMediaItem *)item {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _item = item;
        self.clipsToBounds = YES;
        if (item.kind == JobsOCMediaKindVideo) {
            _playerLayer = [AVPlayerLayer playerLayerWithPlayer:nil];
            _playerLayer.videoGravity = AVLayerVideoGravityResizeAspect;
            [self.layer addSublayer:_playerLayer];
        } else {
            _imageView = [[UIImageView alloc] initWithFrame:CGRectZero];
            _imageView.contentMode = UIViewContentModeScaleAspectFit;
            _zoomView = [[UIScrollView alloc] initWithFrame:CGRectZero];
            _zoomView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
            _zoomView.minimumZoomScale = 1.0;
            _zoomView.maximumZoomScale = 4.0;
            _zoomView.delegate = self;
            _zoomView.showsHorizontalScrollIndicator = NO;
            _zoomView.showsVerticalScrollIndicator = NO;
            _zoomView.panGestureRecognizer.enabled = NO;
            [_zoomView addSubview:_imageView];
            [self addSubview:_zoomView];
            __weak typeof(self) weakSelf = self;
            _zoomView.addDoubleTapGR(^(UITapGestureRecognizer *gesture) {
                [weakSelf toggleZoom:gesture];
            });
        }
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGRect bounds = self.bounds;
    self.playerLayer.frame = bounds;
    if (self.zoomView && !CGSizeEqualToSize(self.zoomView.bounds.size, bounds.size)) {
        [self.zoomView setZoomScale:1 animated:NO];
        self.zoomView.frame = bounds;
        self.imageView.frame = bounds;
        self.zoomView.contentSize = bounds.size;
    }
}

- (CGFloat)zoomScale {
    return self.zoomView ? self.zoomView.zoomScale : 1;
}

- (void)loadImageIfNeeded {
    if (!self.imageView || self.loadStarted) {
        return;
    }
    self.loadStarted = YES;
    NSUInteger generation = ++self.generation;
    __weak typeof(self) weakSelf = self;
    [self.item loadImageWithMaximumDimension:2400 animated:YES completion:^(UIImage *image, CGSize sourceSize) {
        JobsOCMediaPage *page = weakSelf;
        if (!page || generation != page.generation) {
            return;
        }
        page.imageView.image = image ?: [UIImage systemImageNamed:@"photo"];
        if (page.imageDidLoad) {
            page.imageDidLoad(sourceSize);
        }
    }];
}

- (void)unloadImage {
    self.generation++;
    self.loadStarted = NO;
    [self.zoomView setZoomScale:1 animated:NO];
    self.imageView.image = nil;
}

- (void)showPlayer:(AVPlayer *)player {
    self.playerLayer.player = player;
}

- (UIView *)viewForZoomingInScrollView:(UIScrollView *)scrollView {
    return self.imageView;
}

- (void)scrollViewDidZoom:(UIScrollView *)scrollView {
    BOOL zoomed = scrollView.zoomScale > 1.01;
    scrollView.panGestureRecognizer.enabled = zoomed;
    self.imageView.center = CGPointMake(MAX(CGRectGetWidth(scrollView.bounds), scrollView.contentSize.width) / 2,
                                         MAX(CGRectGetHeight(scrollView.bounds), scrollView.contentSize.height) / 2);
}

- (void)toggleZoom:(UITapGestureRecognizer *)gesture {
    if (self.zoomScale > 1.01) {
        [self.zoomView setZoomScale:1 animated:YES];
        return;
    }
    CGPoint location = [gesture locationInView:self.imageView];
    CGSize size = CGSizeMake(CGRectGetWidth(self.zoomView.bounds) / 2, CGRectGetHeight(self.zoomView.bounds) / 2);
    CGRect region = CGRectMake(location.x - size.width / 2, location.y - size.height / 2, size.width, size.height);
    [self.zoomView zoomToRect:region animated:YES];
}

@end
