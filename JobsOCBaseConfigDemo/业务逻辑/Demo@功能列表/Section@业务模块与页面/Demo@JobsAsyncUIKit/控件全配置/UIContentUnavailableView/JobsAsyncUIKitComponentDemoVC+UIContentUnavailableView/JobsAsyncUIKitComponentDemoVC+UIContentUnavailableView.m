//
//  JobsAsyncUIKitComponentDemoVC+UIContentUnavailableView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIContentUnavailableView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIContentUnavailableView)

- (void)showUnavailableContent {
    if (@available(iOS 17.0, *)) {
        UIContentUnavailableConfiguration *configuration = [UIContentUnavailableConfiguration emptyConfiguration];
        configuration.image = [UIImage systemImageNamed:@"tray"];
        configuration.text = @"暂无数据".jobsTr();
        UIContentUnavailableView *view = [[UIContentUnavailableView alloc] initWithConfiguration:configuration];
        [self addSampleView:view height:240];
    } else {
        [self showUnsupportedSample];
    }
}

@end
