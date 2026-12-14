//
//  JobsAsyncUIKitSystemComponentSamples+UITabBar.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UITabBar.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UITabBar)

- (void)mountTabBar {
    UITabBar *bar = [JobsAsyncUIKitControls tabBar];
    UITabBarItem *home = [JobsAsyncUIKitControls tabBarItem];
    home.title = @"首页";
    home.image = [UIImage systemImageNamed:@"house"];
    UITabBarItem *profile = [JobsAsyncUIKitControls tabBarItem];
    profile.title = @"我的";
    profile.image = [UIImage systemImageNamed:@"person.crop.circle"];
    bar.items = @[home, profile];
    bar.selectedItem = home;
    bar.delegate = self;
    [self mount:bar height:52];
    [self showOutput:@"已选中：首页"];
}

- (void)tabBar:(UITabBar *)tabBar didSelectItem:(UITabBarItem *)item {
    [self showOutput:[@"已选中：" stringByAppendingString:item.title ?: @""]];
}

@end
