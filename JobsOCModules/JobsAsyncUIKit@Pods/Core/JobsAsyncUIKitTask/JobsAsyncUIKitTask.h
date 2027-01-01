//
//  JobsAsyncUIKitTask.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitTask : NSObject

@property (atomic, readonly, getter=isCancelled) BOOL cancelled;

- (void)cancel;

@end

NS_ASSUME_NONNULL_END
