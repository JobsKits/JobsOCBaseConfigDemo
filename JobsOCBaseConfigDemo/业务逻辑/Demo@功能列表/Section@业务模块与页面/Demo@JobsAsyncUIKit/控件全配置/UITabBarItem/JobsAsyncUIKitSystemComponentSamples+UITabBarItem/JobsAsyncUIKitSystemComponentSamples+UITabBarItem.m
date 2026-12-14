//
//  JobsAsyncUIKitSystemComponentSamples+UITabBarItem.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UITabBarItem.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UITabBarItem)

- (void)mountTabBarItem {
    UITabBar *bar = [JobsAsyncUIKitControls tabBar];
    self.inbox = [JobsAsyncUIKitControls tabBarItem];
    self.inbox.title = @"收件箱";
    self.inbox.image = [UIImage systemImageNamed:@"envelope"];
    self.inbox.selectedImage = [UIImage systemImageNamed:@"envelope.fill"];
    self.inbox.badgeValue = @"3";
    bar.items = @[self.inbox];
    [self mount:bar height:52];
    [self mountButton:@"清除角标" action:@selector(clearBadge)];
}

- (void)clearBadge {
    self.inbox.badgeValue = nil;
    [self showOutput:@"角标已清除"];
}

@end
