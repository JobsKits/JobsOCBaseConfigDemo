//
//  JobsAsyncUIKitComponentDemoVC+UIBackgroundExtensionView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIBackgroundExtensionView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIBackgroundExtensionView)

- (void)showBackgroundExtension {
    if (@available(iOS 26.0, *)) {
        UIBackgroundExtensionView *view = [UIBackgroundExtensionView new];
        UILabel *label = [self sampleLabel:@"UIBackgroundExtensionView"];
        label.byTextAlignment(NSTextAlignmentCenter).byBgColor(UIColor.systemTealColor);
        view.contentView = label;
        [self addSampleView:view height:140];
    } else {
        [self showUnsupportedSample];
    }
}

@end
