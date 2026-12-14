//
//  JobsAsyncUIKitComponentDemoVC+UIControl.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIControl.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIControl)

- (void)showControl {
    UIControl *control = [UIControl new];
    control.byBgColor(JobsSecondarySystemGroupedBackgroundColor);
    control.layer.cornerRadius = 12;
    control.isAccessibilityElement = YES;
    control.accessibilityLabel = @"切换选中".jobsTr();
    control.accessibilityTraits = UIAccessibilityTraitButton;
    UILabel *label = [self sampleLabel:@"切换选中".jobsTr()];
    label.byTextAlignment(NSTextAlignmentCenter);
    label.userInteractionEnabled = NO;
    label.addOn(control).byAdd(^(MASConstraintMaker *make) {
        make.edges.equalTo(control);
    });
    self.sampleStatus.byText(@"未选择".jobsTr());
    [control addTarget:self action:@selector(controlTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self addSampleView:control height:58];
}

- (void)controlTapped:(UIControl *)control {
    control.byToggleSelected();
    control.accessibilityTraits = control.selected ? (UIAccessibilityTraitButton | UIAccessibilityTraitSelected) : UIAccessibilityTraitButton;
    self.sampleStatus.byText(control.selected ? @"已选择".jobsTr() : @"未选择".jobsTr());
}

@end
