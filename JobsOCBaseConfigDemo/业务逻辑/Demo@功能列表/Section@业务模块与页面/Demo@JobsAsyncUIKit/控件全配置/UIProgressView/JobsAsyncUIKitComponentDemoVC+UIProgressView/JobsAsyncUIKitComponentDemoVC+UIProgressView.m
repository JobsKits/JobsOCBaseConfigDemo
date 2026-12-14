//
//  JobsAsyncUIKitComponentDemoVC+UIProgressView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIProgressView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIProgressView)

- (void)showProgressView {
    UIProgressView *progress = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleDefault];
    progress.progressTintColor = UIColor.systemBlueColor;
    progress.trackTintColor = UIColor.tertiarySystemFillColor;
    progress.progress = 0.25;
    [self addSampleView:progress height:12];
    UISlider *slider = jobsMakeSlider(^(__kindof UISlider *control) {
        control.minimumValue = 0;
        control.maximumValue = 1;
        control.value = progress.progress;
    });
    [slider addAction:[UIAction actionWithHandler:^(__kindof UIAction *action) {
        UISlider *source = (UISlider *)action.sender;
        [progress setProgress:source.value animated:YES];
    }] forControlEvents:UIControlEventValueChanged];
    [self addSampleView:slider height:44];
}

@end
