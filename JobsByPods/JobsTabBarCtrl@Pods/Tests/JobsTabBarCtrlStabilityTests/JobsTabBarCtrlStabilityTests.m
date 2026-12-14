//
//  JobsTabBarCtrlStabilityTests.m
//  JobsTabBarCtrl
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsTabBarCtrl/JobsTabBarCtrlHeader.h>

@interface JobsTabBarCtrlStabilityTests : XCTestCase
@end

@implementation JobsTabBarCtrlStabilityTests

- (void)testSelectsTheMatchingChildInATwoTabDataSource{
    JobsTabBarCtrl *controller = [JobsTabBarCtrl new];
    NSArray<UIButton *> *buttons = @[[UIButton buttonWithType:UIButtonTypeSystem], [UIButton buttonWithType:UIButtonTypeSystem]];
    NSArray<UIViewController *> *children = @[[UIViewController new], [UIViewController new]];
    [controller setDataSourceByButtons:buttons controllers:children];
    [controller loadViewIfNeeded];
    [controller selectIndex:1 animated:NO];
    XCTAssertEqual(controller.selectedIndex, 1);
    XCTAssertEqual(controller.controllers[controller.selectedIndex], children[1]);
}

@end
