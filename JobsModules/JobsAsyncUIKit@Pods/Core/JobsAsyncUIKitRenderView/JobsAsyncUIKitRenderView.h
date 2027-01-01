//
//  JobsAsyncUIKitRenderView.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import <UIKit/UIKit.h>

#import "JobsAsyncUIKitRenderer.h"

NS_ASSUME_NONNULL_BEGIN

/// UIKit-facing host. Use its API and lay it out on the main thread.
@interface JobsAsyncUIKitRenderView : UIView

@property (nonatomic) JobsAsyncUIKitRenderPriority renderPriority;
@property (nonatomic, strong, nullable) UIColor *placeholderColor;
@property (nonatomic, copy, nullable) void (^renderCompletion)(BOOL didRender);
@property (nonatomic, readonly, nullable) CGImageRef renderedImage;

- (void)setNeedsAsyncRender;
- (void)cancelRendering;

/// Override to create a worker closure from the current main-thread state.
- (nullable JobsAsyncUIKitRenderWork)newRenderWorkForSize:(CGSize)size scale:(CGFloat)scale;
/// Override for reusable, deterministic output. A nil key bypasses cache and coalescing.
- (nullable NSString *)renderCacheKeyForSize:(CGSize)size scale:(CGFloat)scale;
/// Called on main after a current result is installed or previous content is cleared.
- (void)didApplyAsyncRenderOutput:(nullable JobsAsyncUIKitRenderOutput *)output;
/// Override to provide immediate placeholder content.
- (nullable CGImageRef)placeholderContents;
/// Override to adapt how the result is presented within the host's bounds.
- (CALayerContentsGravity)renderContentsGravity;

@end

NS_ASSUME_NONNULL_END
