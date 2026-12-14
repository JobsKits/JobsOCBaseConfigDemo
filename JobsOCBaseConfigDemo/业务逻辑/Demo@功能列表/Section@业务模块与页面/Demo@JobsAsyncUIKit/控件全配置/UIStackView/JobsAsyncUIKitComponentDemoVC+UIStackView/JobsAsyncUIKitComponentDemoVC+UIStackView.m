//
//  JobsAsyncUIKitComponentDemoVC+UIStackView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIStackView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIStackView)

- (void)showStackView {
    UIStackView *row = jobsMakeStackView(^(__kindof UIStackView *stack) {
        stack
            .byAxis(UILayoutConstraintAxisHorizontal)
            .byDistribution(UIStackViewDistributionFillEqually)
            .bySpacing(12);
    });
    UILabel *first = [self sampleLabel:@"A"];
    UILabel *second = [self sampleLabel:@"B"];
    UILabel *third = [self sampleLabel:@"C"];
    for (UILabel *label in @[first, second, third]) {
        label.byTextAlignment(NSTextAlignmentCenter).byBgColor(JobsSecondarySystemGroupedBackgroundColor);
        [row addArrangedSubview:label];
    }
    [self addSampleView:row height:56];
    UIButton *toggle = [self sampleButton:@"切换显示".jobsTr() action:^{
        second.byHidden(!second.hidden);
    }];
    [self addSampleView:toggle height:48];
}

@end
