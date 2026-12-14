//
//  JobsAsyncUIKitComponentDemoVC+UISegmentedControl.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UISegmentedControl.h"

@implementation JobsAsyncUIKitComponentDemoVC (UISegmentedControl)

- (void)showSegmentedControl {
    UISegmentedControl *segments = jobsMakeSegmentedControl(@[@"One", @"Two", @"Three"], ^(__kindof UISegmentedControl *control) {
        control.selectedSegmentIndex = 0;
        control.selectedSegmentTintColor = UIColor.tertiarySystemFillColor;
    });
    [segments addTarget:self action:@selector(segmentChanged:) forControlEvents:UIControlEventValueChanged];
    [self addSampleView:segments height:46];
    [self segmentChanged:segments];
}

- (void)segmentChanged:(UISegmentedControl *)segments {
    self.sampleStatus.byText([segments titleForSegmentAtIndex:segments.selectedSegmentIndex]);
}

@end
