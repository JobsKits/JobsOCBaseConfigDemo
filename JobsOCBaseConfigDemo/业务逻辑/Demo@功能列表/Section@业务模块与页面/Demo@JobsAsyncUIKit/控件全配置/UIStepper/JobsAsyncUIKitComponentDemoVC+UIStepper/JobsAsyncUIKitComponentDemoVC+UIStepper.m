//
//  JobsAsyncUIKitComponentDemoVC+UIStepper.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIStepper.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIStepper)

- (void)showStepper {
    UIStepper *stepper = [UIStepper new];
    stepper.minimumValue = 0;
    stepper.maximumValue = 10;
    stepper.stepValue = 2;
    stepper.value = 4;
    stepper.wraps = YES;
    [stepper addTarget:self action:@selector(stepperChanged:) forControlEvents:UIControlEventValueChanged];
    UIStackView *row = jobsMakeStackView(^(__kindof UIStackView *stack) {
        stack.byAxis(UILayoutConstraintAxisHorizontal).byAlignment(UIStackViewAlignmentCenter).bySpacing(12);
    });
    [row addArrangedSubview:[self sampleLabel:@"UIStepper"]];
    [row addArrangedSubview:stepper];
    [self addSampleView:row height:52];
    [self stepperChanged:stepper];
}

- (void)stepperChanged:(UIStepper *)stepper {
    self.sampleStatus.byText([NSString localizedStringWithFormat:@"%.0f / %.0f", stepper.value, stepper.maximumValue]);
}

@end
