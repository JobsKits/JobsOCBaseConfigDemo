//
//  JobsAsyncUIKitComponentDemoVC+UIActivityIndicatorView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIActivityIndicatorView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIActivityIndicatorView)

- (void)showActivityIndicator {
    UIActivityIndicatorView *indicator = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleLarge];
    indicator.color = UIColor.systemBlueColor;
    indicator.hidesWhenStopped = NO;
    [indicator startAnimating];
    [self addSampleView:indicator height:70];
    UIButton *toggle = [self sampleButton:@"开始或停止".jobsTr() action:^{
        if (indicator.isAnimating) {
            [indicator stopAnimating];
        } else {
            [indicator startAnimating];
        }
    }];
    [self addSampleView:toggle height:48];
}

@end
