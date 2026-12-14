//
//  JobsAsyncUIKitComponentDemoVC+UIVisualEffectView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIVisualEffectView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIVisualEffectView)

- (void)showVisualEffect {
    UIView *backdrop = JobsAsyncUIKitControls.view;
    backdrop.byBgColor(UIColor.systemIndigoColor);
    UIView *accent = JobsAsyncUIKitControls.view;
    accent.byBgColor(UIColor.systemPinkColor);
    accent.addOn(backdrop).byAdd(^(MASConstraintMaker *make) {
        make.top.trailing.bottom.equalTo(backdrop);
        make.width.equalTo(backdrop).multipliedBy(0.5);
    });
    UIVisualEffectView *glass = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemMaterial]];
    glass.layer.cornerRadius = 14;
    glass.clipsToBounds = YES;
    glass.addOn(backdrop).byAdd(^(MASConstraintMaker *make) {
        make.edges.equalTo(backdrop).insets(UIEdgeInsetsMake(24, 24, 24, 24));
    });
    UILabel *label = [self sampleLabel:@"System material"];
    label.byTextAlignment(NSTextAlignmentCenter);
    label.addOn(glass.contentView).byAdd(^(MASConstraintMaker *make) {
        make.edges.equalTo(glass.contentView).inset(10);
    });
    [self addSampleView:backdrop height:170];
}

@end
