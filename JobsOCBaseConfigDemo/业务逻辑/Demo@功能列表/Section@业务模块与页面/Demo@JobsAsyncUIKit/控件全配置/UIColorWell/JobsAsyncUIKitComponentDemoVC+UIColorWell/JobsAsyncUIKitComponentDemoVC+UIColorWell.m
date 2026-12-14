//
//  JobsAsyncUIKitComponentDemoVC+UIColorWell.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIColorWell.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIColorWell)

- (void)showColorWell {
    UIColorWell *well = [UIColorWell new];
    well.title = @"选择颜色".jobsTr();
    well.selectedColor = UIColor.systemBlueColor;
    well.supportsAlpha = YES;
    [well addTarget:self action:@selector(colorChanged:) forControlEvents:UIControlEventValueChanged];
    UIView *swatch = jobsMakeView(^(__kindof UIView *view) {
        view.byBgColor(well.selectedColor);
        view.layer.cornerRadius = 12;
        view.accessibilityIdentifier = @"jobs.asyncUIKit.controls.colorPreview";
    });
    [self addSampleView:well height:48];
    [self addSampleView:swatch height:82];
}

- (void)colorChanged:(UIColorWell *)well {
    for (UIView *view in self.sampleStack.arrangedSubviews) {
        if ([view.accessibilityIdentifier isEqualToString:@"jobs.asyncUIKit.controls.colorPreview"]) {
            view.byBgColor(well.selectedColor);
            break;
        }
    }
}

@end
