//
//  JobsAsyncUIKitComponentDemoVC+UISlider.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UISlider.h"

@implementation JobsAsyncUIKitComponentDemoVC (UISlider)

- (void)showSlider {
    UISlider *slider = jobsMakeSlider(^(__kindof UISlider *control) {
        control.minimumValue = 0;
        control.maximumValue = 100;
        control.value = 35;
        control.minimumTrackTintColor = UIColor.systemBlueColor;
        control.maximumTrackTintColor = UIColor.tertiarySystemFillColor;
        control.continuous = YES;
    });
    [slider addTarget:self action:@selector(sliderChanged:) forControlEvents:UIControlEventValueChanged];
    [self addSampleView:slider height:48];
    [self sliderChanged:slider];
}

- (void)sliderChanged:(UISlider *)slider {
    self.sampleStatus.byText([NSString localizedStringWithFormat:@"%.0f / %.0f", slider.value, slider.maximumValue]);
}

@end
