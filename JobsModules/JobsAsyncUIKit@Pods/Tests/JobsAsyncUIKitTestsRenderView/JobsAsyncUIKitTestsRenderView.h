//
//  JobsAsyncUIKitTestsRenderView.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderView.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitTestsRenderView : JobsAsyncUIKitRenderView

@property (nonatomic, copy, nullable) JobsAsyncUIKitRenderWork work;
@property (nonatomic, copy, nullable) void (^didApply)(JobsAsyncUIKitRenderOutput *output);

@end

NS_ASSUME_NONNULL_END
