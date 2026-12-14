//
//  JobsAsyncUIKitRenderer.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import <CoreGraphics/CoreGraphics.h>
#import <Foundation/Foundation.h>

#import "JobsAsyncUIKitRenderOutput.h"
#import "JobsAsyncUIKitTask.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, JobsAsyncUIKitRenderPriority) {
    JobsAsyncUIKitRenderPriorityVisible,
    JobsAsyncUIKitRenderPriorityPrefetch
};

typedef BOOL (^JobsAsyncUIKitCancellationCheck)(void);

/// Runs on a worker. Capture immutable render data and avoid reading or writing views.
typedef JobsAsyncUIKitRenderOutput * _Nullable (^JobsAsyncUIKitRenderWork)(JobsAsyncUIKitCancellationCheck isCancelled);
typedef void (^JobsAsyncUIKitRenderCompletion)(JobsAsyncUIKitRenderOutput * _Nullable result);

/// Creates a transparent, sRGB bitmap context. Coordinates are in logical points, with a lower-left origin.
FOUNDATION_EXPORT CGContextRef _Nullable JobsAsyncUIKitCreateBitmapContext(CGSize size, CGFloat scale) CF_RETURNS_RETAINED;

@interface JobsAsyncUIKitRenderer : NSObject

@property (class, nonatomic, readonly) JobsAsyncUIKitRenderer *sharedRenderer;

- (instancetype)initWithMaximumConcurrentRenderCount:(NSInteger)maximumConcurrentRenderCount NS_DESIGNATED_INITIALIZER;
- (instancetype)init;

/// Call on main. A cancelled subscription receives no completion. Work with the same
/// nonnull cache key shares one operation and supplies its immutable result to each subscriber.
- (JobsAsyncUIKitTask *)renderWithPriority:(JobsAsyncUIKitRenderPriority)priority
                                 cacheKey:(nullable NSString *)cacheKey
                                     work:(JobsAsyncUIKitRenderWork)work
                               completion:(JobsAsyncUIKitRenderCompletion)completion;
- (void)removeAllCachedRenders;

@end

NS_ASSUME_NONNULL_END
