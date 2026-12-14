//
//  JobsAsyncUIKitComponentDemoVC+UIView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIView)

- (void)showShapeView {
    JobsAsyncUIKitShapeView *shape = [JobsAsyncUIKitShapeView new];
    shape.fillColor = UIColor.systemIndigoColor;
    shape.endColor = UIColor.systemBlueColor;
    shape.strokeColor = UIColor.systemTealColor;
    shape.lineWidth = 2;
    shape.cornerRadius = 20;
    shape.accessibilityLabel = @"异步绘制".jobsTr();
    shape.isAccessibilityElement = YES;
    [self addSampleView:shape height:160];
}

@end
