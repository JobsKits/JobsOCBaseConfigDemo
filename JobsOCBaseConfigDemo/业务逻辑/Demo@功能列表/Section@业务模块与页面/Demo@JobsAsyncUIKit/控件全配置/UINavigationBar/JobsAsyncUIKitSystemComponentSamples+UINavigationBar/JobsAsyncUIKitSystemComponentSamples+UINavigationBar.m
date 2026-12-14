//
//  JobsAsyncUIKitSystemComponentSamples+UINavigationBar.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UINavigationBar.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UINavigationBar)

- (void)mountNavigationBar {
    UINavigationBar *bar = [JobsAsyncUIKitControls navigationBar];
    UINavigationItem *item = [JobsAsyncUIKitControls navigationItem];
    item.title = @"原生导航栏";
    item.rightBarButtonItem = [JobsAsyncUIKitControls barButtonItemWithTitle:@"详情"
                                                                      style:UIBarButtonItemStylePlain
                                                                    target:self
                                                                    action:@selector(showDetails)];
    [bar setItems:@[item] animated:NO];
    [self mount:bar height:44];
}

- (void)showDetails {
    [self showOutput:@"导航栏的详情操作已触发"];
}

@end
