//
//  JobsAsyncUIKitRenderView.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderView.h"

@implementation JobsAsyncUIKitRenderView {
    CALayer *_renderLayer;
    JobsAsyncUIKitTask *_activeRender;
    JobsAsyncUIKitRenderOutput *_currentOutput;
    NSUInteger _renderVersion;
    CGSize _lastSize;
    CGFloat _lastScale;
    BOOL _needsAsyncRender;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self configureRenderLayer];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self configureRenderLayer];
    }
    return self;
}

- (void)configureRenderLayer {
    _needsAsyncRender = YES;
    _renderLayer = [CALayer layer];
    _renderLayer.masksToBounds = YES;
    [self.layer insertSublayer:_renderLayer atIndex:0];
}

- (void)dealloc {
    [_activeRender cancel];
}

- (CGImageRef)renderedImage {
    return _currentOutput.image;
}

- (void)setPlaceholderColor:(UIColor *)placeholderColor {
    _placeholderColor = placeholderColor;
    if (!_currentOutput.image) {
        [self applyRenderOutput:nil scale:[self displayScale]];
    }
}

- (void)setRenderPriority:(JobsAsyncUIKitRenderPriority)renderPriority {
    if (_renderPriority != renderPriority) {
        _renderPriority = renderPriority;
        if (_activeRender) {
            [self setNeedsAsyncRender];
        }
    }
}

- (void)setNeedsAsyncRender {
    NSAssert(NSThread.isMainThread, @"UIKit hosts are updated on the main thread.");
    [self invalidateAsyncRender];
    _needsAsyncRender = YES;
    [self setNeedsLayout];
}

- (void)cancelRendering {
    NSAssert(NSThread.isMainThread, @"UIKit hosts are updated on the main thread.");
    [self invalidateAsyncRender];
}

- (void)invalidateAsyncRender {
    ++_renderVersion;
    [_activeRender cancel];
    _activeRender = nil;
    _needsAsyncRender = NO;
    [self applyRenderOutput:nil scale:[self displayScale]];
}

- (CGFloat)displayScale {
    CGFloat scale = self.traitCollection.displayScale;
    if (scale <= 0) {
        scale = self.window.screen.scale;
    }
    return scale > 0 ? scale : 1;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _renderLayer.frame = self.bounds;
    [CATransaction commit];

    CGSize size = self.bounds.size;
    CGFloat scale = [self displayScale];
    BOOL changedGeometry = !CGSizeEqualToSize(size, _lastSize) || scale != _lastScale;
    if (!_needsAsyncRender && !changedGeometry) {
        return;
    }

    _lastSize = size;
    _lastScale = scale;
    [self invalidateAsyncRender];
    if (!isfinite(size.width) || !isfinite(size.height) || size.width <= 0 || size.height <= 0) {
        return;
    }

    JobsAsyncUIKitRenderWork work = [self newRenderWorkForSize:size scale:scale];
    if (!work) {
        return;
    }

    NSString *cacheKey = [self renderCacheKeyForSize:size scale:scale];
    NSUInteger renderVersion = _renderVersion;
    __weak typeof(self) weakSelf = self;
    _activeRender = [JobsAsyncUIKitRenderer.sharedRenderer renderWithPriority:self.renderPriority
                                                                    cacheKey:cacheKey
                                                                        work:work
                                                                  completion:^(JobsAsyncUIKitRenderOutput *output) {
        JobsAsyncUIKitRenderView *view = weakSelf;
        if (!view || view->_renderVersion != renderVersion
            || !CGSizeEqualToSize(view.bounds.size, size) || [view displayScale] != scale) {
            return;
        }
        view->_activeRender = nil;
        [view applyRenderOutput:output scale:scale];
        if (view.renderCompletion) {
            view.renderCompletion(output.image != nil);
        }
    }];
}

- (void)didMoveToWindow {
    [super didMoveToWindow];
    if (self.window) {
        [self setNeedsAsyncRender];
    } else {
        [self cancelRendering];
    }
}

- (void)traitCollectionDidChange:(UITraitCollection *)previousTraitCollection {
    [super traitCollectionDidChange:previousTraitCollection];
    [self setNeedsAsyncRender];
}

- (void)applyRenderOutput:(JobsAsyncUIKitRenderOutput *)output scale:(CGFloat)scale {
    _currentOutput = output;
    CGImageRef image = output.image ?: [self placeholderContents];

    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _renderLayer.contentsScale = scale;
    _renderLayer.contentsGravity = [self renderContentsGravity];
    _renderLayer.contents = (__bridge id)image;
    UIColor *placeholder = [self.placeholderColor resolvedColorWithTraitCollection:self.traitCollection];
    _renderLayer.backgroundColor = output.image ? NULL : placeholder.CGColor;
    [CATransaction commit];

    [self didApplyAsyncRenderOutput:output];
}

- (JobsAsyncUIKitRenderWork)newRenderWorkForSize:(CGSize)size scale:(CGFloat)scale {
    return nil;
}

- (NSString *)renderCacheKeyForSize:(CGSize)size scale:(CGFloat)scale {
    return nil;
}

- (void)didApplyAsyncRenderOutput:(JobsAsyncUIKitRenderOutput *)output {
}

- (CGImageRef)placeholderContents {
    return NULL;
}

- (CALayerContentsGravity)renderContentsGravity {
    return kCAGravityResize;
}

@end
