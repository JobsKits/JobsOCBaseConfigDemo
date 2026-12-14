//
//  JobsAsyncUIKitSystemComponentSamples+UIColorPickerViewController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UIColorPickerViewController.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UIColorPickerViewController)

- (void)openColorPicker {
    UIColorPickerViewController *picker = [JobsAsyncUIKitControls colorPicker];
    picker.selectedColor = UIColor.systemBlueColor;
    picker.supportsAlpha = YES;
    picker.delegate = self;
    [self.controller presentViewController:picker animated:YES completion:nil];
}

- (void)colorPickerViewController:(UIColorPickerViewController *)viewController
                   didSelectColor:(UIColor *)color
                     continuously:(BOOL)continuously {
    CGFloat red = 0, green = 0, blue = 0, alpha = 0;
    if ([color getRed:&red green:&green blue:&blue alpha:&alpha]) {
        [self showOutput:[NSString stringWithFormat:@"RGBA %.2f · %.2f · %.2f · %.2f", red, green, blue, alpha]];
    }
}

@end
