//
//  JobsAsyncUIKitSystemComponentSamples.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples.h"
#import "JobsOCThemeAwareDemoVC.h"
#import "JobsAsyncUIKitSystemComponentSamples+UINavigationBar.h"
#import "JobsAsyncUIKitSystemComponentSamples+UITabBar.h"
#import "JobsAsyncUIKitSystemComponentSamples+UIToolbar.h"
#import "JobsAsyncUIKitSystemComponentSamples+UIBarButtonItem.h"
#import "JobsAsyncUIKitSystemComponentSamples+UITabBarItem.h"
#import "JobsAsyncUIKitSystemComponentSamples+UISearchController.h"
#import "JobsAsyncUIKitSystemComponentSamples+UIAlertController.h"
#import "JobsAsyncUIKitSystemComponentSamples+UIActivityViewController.h"
#import "JobsAsyncUIKitSystemComponentSamples+UIColorPickerViewController.h"
#import "JobsAsyncUIKitSystemComponentSamples+UIFontPickerViewController.h"
#import "JobsAsyncUIKitSystemComponentSamples+UIImagePickerController.h"
#import "JobsAsyncUIKitSystemComponentSamples+UIDocumentPickerViewController.h"

#import <objc/runtime.h>

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@interface JobsAsyncUIKitSystemComponentSamples ()

@property (nonatomic, strong) JobsAsyncUIKitLabel *output;

@end

@implementation JobsAsyncUIKitSystemComponentSamples

+ (BOOL)installDemoNamed:(NSString *)name inController:(UIViewController *)controller contentStack:(UIStackView *)stack {
    JobsAsyncUIKitSystemComponentSamples *sample = [self new];
    sample.controller = controller;
    sample.stack = stack;
    if (![sample mountNamed:name]) {
        return NO;
    }
    // UIKit 的 delegate 属性为弱引用，示例页持有当前面板的回调对象。
    objc_setAssociatedObject(controller, _cmd, sample, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    return YES;
}

- (BOOL)mountNamed:(NSString *)name {
    if ([name isEqualToString:@"UINavigationBar"]) {
        [self mountNavigationBar];
    } else if ([name isEqualToString:@"UITabBar"]) {
        [self mountTabBar];
    } else if ([name isEqualToString:@"UIToolbar"]) {
        [self mountToolbar];
    } else if ([name isEqualToString:@"UIBarButtonItem"]) {
        [self mountBarButtonItem];
    } else if ([name isEqualToString:@"UITabBarItem"]) {
        [self mountTabBarItem];
    } else if ([name isEqualToString:@"UISearchController"]) {
        [self mountSearch];
    } else if ([name isEqualToString:@"UIAlertController"]) {
        [self mountButton:@"打开提示" action:@selector(openAlert)];
    } else if ([name isEqualToString:@"UIActivityViewController"]) {
        [self mountButton:@"分享示例文字" action:@selector(openShare:)];
    } else if ([name isEqualToString:@"UIColorPickerViewController"]) {
        [self mountButton:@"选择颜色" action:@selector(openColorPicker)];
    } else if ([name isEqualToString:@"UIFontPickerViewController"]) {
        [self mountButton:@"选择字体" action:@selector(openFontPicker)];
    } else if ([name isEqualToString:@"UIImagePickerController"]) {
        [self mountButton:@"打开系统相册" action:@selector(openImagePicker)];
    } else if ([name isEqualToString:@"UIDocumentPickerViewController"]) {
        [self mountButton:@"打开文件选择器" action:@selector(openDocumentPicker)];
    } else {
        return NO;
    }
    return YES;
}

- (void)mount:(UIView *)view height:(CGFloat)height {
    [self.stack addArrangedSubview:view];
    [view.heightAnchor constraintEqualToConstant:height].active = YES;
}

- (void)mountButton:(NSString *)title action:(SEL)selector {
    UIButton *button = [JobsAsyncUIKitControls button];
    [button setTitle:title forState:UIControlStateNormal];
    [button setTitleColor:JobsLabelColor forState:UIControlStateNormal];
    button.accessibilityIdentifier = @"jobs.asyncUIKit.controls.example.action";
    [button addTarget:self action:selector forControlEvents:UIControlEventTouchUpInside];
    [self mount:button height:44];
}

- (void)showOutput:(NSString *)text {
    if (!self.output) {
        JobsAsyncUIKitLabel *output = [[JobsAsyncUIKitLabel alloc] initWithFrame:CGRectZero];
        output.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
        JobsOCBindAsyncDemoLabelColor(output);
        output.numberOfLines = 2;
        output.accessibilityIdentifier = @"jobs.asyncUIKit.controls.example.output";
        self.output = output;
        [self mount:output height:62];
    }
    self.output.text = text;
}

@end
