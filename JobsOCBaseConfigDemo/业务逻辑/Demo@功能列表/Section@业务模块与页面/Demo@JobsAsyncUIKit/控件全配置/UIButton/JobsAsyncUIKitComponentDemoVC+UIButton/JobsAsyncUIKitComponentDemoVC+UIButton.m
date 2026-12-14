//
//  JobsAsyncUIKitComponentDemoVC+UIButton.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIButton.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIButton)

- (void)showButton {
    __weak typeof(self) weakSelf = self;
    self.sampleStatus.byText(@"未选择".jobsTr());
    UIButton *button = [self sampleButton:@"确认".jobsTr() action:^{
        weakSelf.sampleStatus.byText(@"已选择".jobsTr());
    }];
    button.accessibilityIdentifier = @"jobs.asyncUIKit.controls.button.confirm";
    [self addSampleView:button height:52];
    UIButton *disabled = [self sampleButton:@"禁用".jobsTr() action:^{}];
    disabled.byEnabled(NO);
    [self addSampleView:disabled height:52];
}

@end
