//
//  JobsAsyncUIKitSystemComponentSamples+UIFontPickerViewController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UIFontPickerViewController.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UIFontPickerViewController)

- (void)openFontPicker {
    UIFontPickerViewControllerConfiguration *configuration = [UIFontPickerViewControllerConfiguration new];
    configuration.includeFaces = YES;
    UIFontPickerViewController *picker = [JobsAsyncUIKitControls fontPickerWithConfiguration:configuration];
    picker.delegate = self;
    [self.controller presentViewController:picker animated:YES completion:nil];
}

- (void)fontPickerViewControllerDidPickFont:(UIFontPickerViewController *)viewController {
    UIFontDescriptor *font = viewController.selectedFontDescriptor;
    if (font) {
        [self showOutput:[@"已选择：" stringByAppendingString:font.postscriptName]];
    }
}

@end
