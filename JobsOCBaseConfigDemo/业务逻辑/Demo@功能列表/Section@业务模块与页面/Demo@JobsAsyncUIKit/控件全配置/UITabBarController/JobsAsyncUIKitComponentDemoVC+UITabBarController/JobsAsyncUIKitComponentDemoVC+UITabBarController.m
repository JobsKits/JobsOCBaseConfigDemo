//
//  JobsAsyncUIKitComponentDemoVC+UITabBarController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UITabBarController.h"

@implementation JobsAsyncUIKitComponentDemoVC (UITabBarController)

- (void)showTabController {
    UITabBarController *controller = [UITabBarController new];
    controller.viewControllers = @[[self sampleChild:@"First" symbol:@"1.circle"],
                                   [self sampleChild:@"Second" symbol:@"2.circle"]];
    controller.selectedIndex = 0;
    [self embedController:controller height:240];
}

@end
