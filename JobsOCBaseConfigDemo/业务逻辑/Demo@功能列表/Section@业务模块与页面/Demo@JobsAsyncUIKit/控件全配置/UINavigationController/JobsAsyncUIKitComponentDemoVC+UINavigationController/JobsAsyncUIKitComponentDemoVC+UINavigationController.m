//
//  JobsAsyncUIKitComponentDemoVC+UINavigationController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UINavigationController.h"

@implementation JobsAsyncUIKitComponentDemoVC (UINavigationController)

- (void)showNavigationController {
    UIViewController *root = [self sampleChild:@"Root" symbol:@"square.stack"];
    UINavigationController *navigation = [JobsAsyncUIKitControls navigationControllerWithRoot:root];
    navigation.navigationBar.prefersLargeTitles = NO;
    navigation.navigationBar.tintColor = UIColor.systemBlueColor;
    root.navigationItem.title = @"Root";
    [self embedController:navigation height:240];
    __weak typeof(self) weakSelf = self;
    __weak UINavigationController *weakNavigation = navigation;
    UIButton *button = [self sampleButton:@"入栈".jobsTr() action:^{
        UINavigationController *stack = weakNavigation;
        if (stack.viewControllers.count == 1) {
            [stack pushViewController:[weakSelf sampleChild:@"Detail" symbol:@"rectangle"] animated:YES];
        }
    }];
    button.accessibilityIdentifier = @"jobs.asyncUIKit.controls.navigation.push";
    [self addSampleView:button height:48];
}

@end
