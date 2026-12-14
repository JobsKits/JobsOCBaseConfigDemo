//
//  JobsAsyncUIKitComponentDemoVC+UISplitViewController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UISplitViewController.h"

@implementation JobsAsyncUIKitComponentDemoVC (UISplitViewController)

- (void)showSplitController {
    UISplitViewController *controller = [[UISplitViewController alloc] initWithStyle:UISplitViewControllerStyleDoubleColumn];
    controller.preferredDisplayMode = UISplitViewControllerDisplayModeOneBesideSecondary;
    [controller setViewController:[self sampleChild:@"Primary" symbol:@"sidebar.left"] forColumn:UISplitViewControllerColumnPrimary];
    [controller setViewController:[self sampleChild:@"Secondary" symbol:@"rectangle"] forColumn:UISplitViewControllerColumnSecondary];
    [self embedController:controller height:280];
}

@end
