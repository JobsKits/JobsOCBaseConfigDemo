//
//  JobsAsyncUIKitComponentDemoVC+UISwitch.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UISwitch.h"

@implementation JobsAsyncUIKitComponentDemoVC (UISwitch)

- (void)showSwitch {
    UISwitch *toggle = jobsMakeSwitch(^(__kindof UISwitch *control) {
        control.on = YES;
        control.onTintColor = UIColor.systemBlueColor;
    });
    toggle.accessibilityLabel = @"UISwitch";
    [toggle addTarget:self action:@selector(switchChanged:) forControlEvents:UIControlEventValueChanged];
    UIStackView *row = jobsMakeStackView(^(__kindof UIStackView *stack) {
        stack.byAxis(UILayoutConstraintAxisHorizontal).byAlignment(UIStackViewAlignmentCenter).bySpacing(12);
    });
    [row addArrangedSubview:[self sampleLabel:@"UISwitch"]];
    [row addArrangedSubview:toggle];
    [self addSampleView:row height:54];
    [self switchChanged:toggle];
}

- (void)switchChanged:(UISwitch *)toggle {
    self.sampleStatus.byText(toggle.isOn ? @"开启".jobsTr() : @"关闭".jobsTr());
}

@end
