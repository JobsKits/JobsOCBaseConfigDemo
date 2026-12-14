//
//  JobsAsyncUIKitRenderer.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderer.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKitRenderBatch.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKitRenderBatch.h>
#else
#import "JobsAsyncUIKitRenderBatch.h"
#endif

@interface JobsAsyncUIKitTask (JobsAsyncUIKitRenderer)
- (void)jobs_setCancellationAction:(nullable dispatch_block_t)action;
@end

static const NSUInteger JobsAsyncUIKitMaximumBitmapBytes = 32 * 1024 * 1024;

CGContextRef JobsAsyncUIKitCreateBitmapContext(CGSize size, CGFloat scale) {
    CGFloat width = ceil(size.width * scale);
    CGFloat height = ceil(size.height * scale);
    if (!isfinite(width) || !isfinite(height) || !isfinite(scale)
        || scale <= 0 || width < 1 || height < 1 || width > 8192 || height > 8192
        || width * height * 4 > JobsAsyncUIKitMaximumBitmapBytes) {
        return NULL;
    }

    CGColorSpaceRef colorSpace = CGColorSpaceCreateWithName(kCGColorSpaceSRGB);
    CGContextRef context = CGBitmapContextCreate(NULL, (size_t)width, (size_t)height, 8, 0,
                                                 colorSpace, (CGBitmapInfo)kCGImageAlphaPremultipliedLast);
    CGColorSpaceRelease(colorSpace);
    if (context) {
        CGContextScaleCTM(context, scale, scale);
    }
    return context;
}

@implementation JobsAsyncUIKitRenderer {
    NSOperationQueue *_workers;
    NSCache<NSString *, JobsAsyncUIKitRenderOutput *> *_cache;
    NSMutableDictionary<id<NSCopying>, JobsAsyncUIKitRenderBatch *> *_batches;
}

+ (JobsAsyncUIKitRenderer *)sharedRenderer {
    static JobsAsyncUIKitRenderer *renderer;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        renderer = [[JobsAsyncUIKitRenderer alloc] init];
    });
    return renderer;
}

- (instancetype)init {
    return [self initWithMaximumConcurrentRenderCount:2];
}

- (instancetype)initWithMaximumConcurrentRenderCount:(NSInteger)maximumConcurrentRenderCount {
    self = [super init];
    if (self) {
        _workers = [[NSOperationQueue alloc] init];
        _workers.name = @"com.jobs.async-uikit.render";
        _workers.maxConcurrentOperationCount = MAX(1, maximumConcurrentRenderCount);
        _workers.qualityOfService = NSQualityOfServiceUserInitiated;
        _cache = [[NSCache alloc] init];
        _cache.totalCostLimit = 24 * 1024 * 1024;
        _cache.countLimit = 96;
        _batches = [[NSMutableDictionary alloc] init];
    }
    return self;
}

- (JobsAsyncUIKitTask *)renderWithPriority:(JobsAsyncUIKitRenderPriority)priority
                                 cacheKey:(NSString *)cacheKey
                                     work:(JobsAsyncUIKitRenderWork)work
                               completion:(JobsAsyncUIKitRenderCompletion)completion {
    NSAssert(NSThread.isMainThread, @"Render submissions must occur on the main thread.");
    JobsAsyncUIKitTask *task = [[JobsAsyncUIKitTask alloc] init];
    NSString *stableCacheKey = [cacheKey copy];
    JobsAsyncUIKitRenderOutput *cached = stableCacheKey ? [_cache objectForKey:stableCacheKey] : nil;
    if (cached) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (!task.isCancelled) {
                completion(cached);
            }
        });
        return task;
    }

    id<NSCopying> batchKey = stableCacheKey ?: (id<NSCopying>)[NSUUID UUID];
    JobsAsyncUIKitRenderBatch *batch = _batches[batchKey];
    BOOL mustStart = batch == nil;
    if (mustStart) {
        batch = [[JobsAsyncUIKitRenderBatch alloc] init];
        batch.operation = [[NSBlockOperation alloc] init];
        _batches[batchKey] = batch;
    }

    NSOperationQueuePriority queuePriority = priority == JobsAsyncUIKitRenderPriorityPrefetch
        ? NSOperationQueuePriorityLow : NSOperationQueuePriorityHigh;
    if (mustStart || batch.operation.queuePriority < queuePriority) {
        batch.operation.queuePriority = queuePriority;
    }

    NSUUID *subscription = [NSUUID UUID];
    batch.tasks[subscription] = task;
    batch.completions[subscription] = [completion copy];

    __weak typeof(self) weakSelf = self;
    __weak JobsAsyncUIKitRenderBatch *weakBatch = batch;
    [task jobs_setCancellationAction:^{
        dispatch_block_t removeSubscription = ^{
            JobsAsyncUIKitRenderer *renderer = weakSelf;
            JobsAsyncUIKitRenderBatch *currentBatch = weakBatch;
            if (!renderer || !currentBatch || renderer->_batches[batchKey] != currentBatch) {
                return;
            }
            [currentBatch.tasks removeObjectForKey:subscription];
            [currentBatch.completions removeObjectForKey:subscription];
            if (currentBatch.tasks.count == 0) {
                [currentBatch.operation cancel];
                [renderer->_batches removeObjectForKey:batchKey];
            }
        };

        if (NSThread.isMainThread) {
            removeSubscription();
        } else {
            dispatch_async(dispatch_get_main_queue(), removeSubscription);
        }
    }];

    if (mustStart) {
        __weak NSBlockOperation *weakOperation = batch.operation;
        [batch.operation addExecutionBlock:^{
            @autoreleasepool {
                JobsAsyncUIKitCancellationCheck isCancelled = ^BOOL {
                    NSBlockOperation *operation = weakOperation;
                    return operation == nil || operation.isCancelled;
                };
                JobsAsyncUIKitRenderOutput *result = isCancelled() ? nil : work(isCancelled);
                dispatch_async(dispatch_get_main_queue(), ^{
                    JobsAsyncUIKitRenderer *renderer = weakSelf;
                    JobsAsyncUIKitRenderBatch *currentBatch = weakBatch;
                    if (renderer && currentBatch) {
                        [renderer finishBatch:currentBatch key:batchKey cacheKey:stableCacheKey result:result];
                    }
                });
            }
        }];
        [_workers addOperation:batch.operation];
    }
    return task;
}

- (void)finishBatch:(JobsAsyncUIKitRenderBatch *)batch
                key:(id<NSCopying>)key
           cacheKey:(nullable NSString *)cacheKey
             result:(nullable JobsAsyncUIKitRenderOutput *)result {
    if (_batches[key] != batch) {
        return;
    }
    [_batches removeObjectForKey:key];

    if (cacheKey && result.image) {
        size_t cost = CGImageGetBytesPerRow(result.image) * CGImageGetHeight(result.image);
        if (cost <= _cache.totalCostLimit) {
            [_cache setObject:result forKey:cacheKey cost:cost];
        }
    }

    [batch.tasks enumerateKeysAndObjectsUsingBlock:^(NSUUID *identifier, JobsAsyncUIKitTask *task, BOOL *stop) {
        [task jobs_setCancellationAction:nil];
        if (!task.isCancelled) {
            JobsAsyncUIKitRenderCompletion completion = batch.completions[identifier];
            completion(result);
        }
    }];
}

- (void)removeAllCachedRenders {
    [_cache removeAllObjects];
}

@end
