//
//  JobsAsyncUIKitComponentDemoVC+UIPageViewController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIPageViewController.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIPageViewController)

- (void)showPageController {
    UIPageViewController *controller = [[UIPageViewController alloc] initWithTransitionStyle:UIPageViewControllerTransitionStyleScroll
                                                                       navigationOrientation:UIPageViewControllerNavigationOrientationHorizontal
                                                                                     options:nil];
    self.samplePages = @[[self sampleChild:@"Page 1" symbol:@"1.circle"],
                         [self sampleChild:@"Page 2" symbol:@"2.circle"],
                         [self sampleChild:@"Page 3" symbol:@"3.circle"]];
    controller.dataSource = self;
    [controller setViewControllers:@[self.samplePages.firstObject]
                         direction:UIPageViewControllerNavigationDirectionForward
                          animated:NO
                        completion:nil];
    [self embedController:controller height:240];
}

- (UIViewController *)pageViewController:(UIPageViewController *)controller viewControllerBeforeViewController:(UIViewController *)child {
    NSUInteger index = [self.samplePages indexOfObjectIdenticalTo:child];
    return (index == NSNotFound || index == 0) ? nil : self.samplePages[index - 1];
}

- (UIViewController *)pageViewController:(UIPageViewController *)controller viewControllerAfterViewController:(UIViewController *)child {
    NSUInteger index = [self.samplePages indexOfObjectIdenticalTo:child];
    return (index == NSNotFound || index + 1 == self.samplePages.count) ? nil : self.samplePages[index + 1];
}

@end
