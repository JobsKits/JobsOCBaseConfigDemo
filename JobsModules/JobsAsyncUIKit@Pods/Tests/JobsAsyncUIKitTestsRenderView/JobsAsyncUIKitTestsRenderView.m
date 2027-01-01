//
//  JobsAsyncUIKitTestsRenderView.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitTestsRenderView.h"

@implementation JobsAsyncUIKitTestsRenderView

- (JobsAsyncUIKitRenderWork)newRenderWorkForSize:(CGSize)size scale:(CGFloat)scale {
    return self.work;
}

- (void)didApplyAsyncRenderOutput:(JobsAsyncUIKitRenderOutput *)output {
    if (output && self.didApply) {
        self.didApply(output);
    }
}

@end
