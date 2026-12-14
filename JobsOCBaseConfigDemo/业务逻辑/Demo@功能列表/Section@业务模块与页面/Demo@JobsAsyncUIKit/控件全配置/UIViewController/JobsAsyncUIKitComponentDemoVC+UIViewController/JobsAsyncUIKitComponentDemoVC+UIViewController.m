//
//  JobsAsyncUIKitComponentDemoVC+UIViewController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIViewController.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIViewController)

- (void)showViewController {
    UIViewController *child = [self sampleChild:@"UIViewController" symbol:@"rectangle"];
    [self embedController:child height:180];
    __weak typeof(self) weakSelf = self;
    UIButton *button = [self sampleButton:@"显示页面".jobsTr() action:^{
        JobsAsyncUIKitComponentDemoVC *controller = weakSelf;
        UIViewController *screen = [controller sampleChild:@"UIViewController" symbol:@"rectangle"];
        __weak UIViewController *weakScreen = screen;
        UIButton *close = [controller sampleButton:@"关闭".jobsTr() action:^{
            [weakScreen dismissViewControllerAnimated:YES completion:nil];
        }];
        close.addOn(screen.view).byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(screen.view.mas_safeAreaLayoutGuideTop).offset(18);
            make.trailing.equalTo(screen.view).inset(16);
        });
        [controller presentViewController:screen animated:YES completion:nil];
    }];
    [self addSampleView:button height:48];
}

@end
