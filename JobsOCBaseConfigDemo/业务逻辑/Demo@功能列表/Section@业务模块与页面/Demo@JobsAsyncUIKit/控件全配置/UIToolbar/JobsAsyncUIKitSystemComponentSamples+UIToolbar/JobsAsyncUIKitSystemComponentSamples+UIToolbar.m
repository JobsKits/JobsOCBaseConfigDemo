//
//  JobsAsyncUIKitSystemComponentSamples+UIToolbar.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UIToolbar.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UIToolbar)

- (void)mountToolbar {
    UIToolbar *toolbar = [JobsAsyncUIKitControls toolbar];
    toolbar.items = @[
        [JobsAsyncUIKitControls barButtonItemWithSystemItem:UIBarButtonSystemItemRewind target:self action:@selector(previousItem)],
        [JobsAsyncUIKitControls barButtonItemWithSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
        [JobsAsyncUIKitControls barButtonItemWithSystemItem:UIBarButtonSystemItemFastForward target:self action:@selector(nextItem)]
    ];
    [self mount:toolbar height:44];
}

- (void)previousItem {
    [self showOutput:@"工具条：上一项"];
}

- (void)nextItem {
    [self showOutput:@"工具条：下一项"];
}

@end
