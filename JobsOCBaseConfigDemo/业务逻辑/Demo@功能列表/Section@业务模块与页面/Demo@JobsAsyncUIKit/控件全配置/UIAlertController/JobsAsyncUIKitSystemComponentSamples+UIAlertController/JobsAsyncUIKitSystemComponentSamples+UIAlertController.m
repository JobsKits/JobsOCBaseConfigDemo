//
//  JobsAsyncUIKitSystemComponentSamples+UIAlertController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UIAlertController.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UIAlertController)

- (void)openAlert {
    UIAlertController *alert = [JobsAsyncUIKitControls alertWithTitle:@"UIKit 提示" message:@"请选择一项操作"];
    [alert addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil]];
    __weak typeof(self) weakSelf = self;
    [alert addAction:[UIAlertAction actionWithTitle:@"确认" style:UIAlertActionStyleDefault handler:^(__unused UIAlertAction *action) {
        [weakSelf showOutput:@"已确认"];
    }]];
    [self.controller presentViewController:alert animated:YES completion:nil];
}

@end
