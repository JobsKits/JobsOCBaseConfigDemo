//
//  JobsAsyncUIKitSystemComponentSamples+UIBarButtonItem.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UIBarButtonItem.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UIBarButtonItem)

- (void)mountBarButtonItem {
    UIToolbar *toolbar = [JobsAsyncUIKitControls toolbar];
    toolbar.items = @[
        [JobsAsyncUIKitControls barButtonItemWithSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
        [JobsAsyncUIKitControls barButtonItemWithTitle:@"保存" style:UIBarButtonItemStyleDone target:self action:@selector(saveItem)]
    ];
    [self mount:toolbar height:44];
}

- (void)saveItem {
    [self showOutput:@"保存操作已触发"];
}

@end
