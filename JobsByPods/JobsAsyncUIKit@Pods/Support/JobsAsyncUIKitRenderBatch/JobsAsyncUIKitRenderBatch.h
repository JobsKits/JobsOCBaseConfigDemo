//
//  JobsAsyncUIKitRenderBatch.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderer.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitRenderBatch : NSObject

@property (nonatomic, strong) NSBlockOperation *operation;
@property (nonatomic, strong, readonly) NSMutableDictionary<NSUUID *, JobsAsyncUIKitTask *> *tasks;
@property (nonatomic, strong, readonly) NSMutableDictionary<NSUUID *, JobsAsyncUIKitRenderCompletion> *completions;

@end

NS_ASSUME_NONNULL_END
