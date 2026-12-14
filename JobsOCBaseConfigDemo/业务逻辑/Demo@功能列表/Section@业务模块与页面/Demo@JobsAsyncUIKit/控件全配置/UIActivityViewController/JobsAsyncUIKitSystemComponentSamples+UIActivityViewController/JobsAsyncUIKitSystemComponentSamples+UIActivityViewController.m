//
//  JobsAsyncUIKitSystemComponentSamples+UIActivityViewController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UIActivityViewController.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UIActivityViewController)

- (void)openShare:(UIButton *)source {
    UIActivityViewController *sheet = [JobsAsyncUIKitControls activityControllerWithItems:@[@"JobsAsyncUIKit"]];
    sheet.popoverPresentationController.sourceView = source;
    sheet.popoverPresentationController.sourceRect = source.bounds;
    __weak typeof(self) weakSelf = self;
    sheet.completionWithItemsHandler = ^(__unused UIActivityType activity, BOOL completed,
                                         __unused NSArray *items, __unused NSError *error) {
        [weakSelf showOutput:completed ? @"已分享" : @"已关闭分享面板"];
    };
    [self.controller presentViewController:sheet animated:YES completion:nil];
}

@end
