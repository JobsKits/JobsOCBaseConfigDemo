//
//  JobsViewNavigatorStabilityTests.m
//  JobsViewNavigator
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsViewNavigator/JobsViewNavigatorHeader.h>

@interface JobsViewNavigatorStabilityTests : XCTestCase
@end

@implementation JobsViewNavigatorStabilityTests

- (void)testPopToRootRemovesTheOtherViewsAndRestoresRootFrame{
    JobsViewNavigator *navigator = [[JobsViewNavigator alloc] initWithFrame:CGRectMake(0, 0, 240, 120)];
    UIView *root = [UIView new];
    UIView *second = [UIView new];
    navigator.pushView(root, NO);
    navigator.pushView(second, NO);
    XCTAssertEqual(second.superview, navigator);
    XCTAssertTrue(CGRectEqualToRect(second.frame, navigator.bounds));
    XCTAssertEqual(navigator.popToRootViewAnimated(NO), navigator);
    XCTAssertNil(second.superview);
    XCTAssertEqual(root.superview, navigator);
    XCTAssertTrue(CGRectEqualToRect(root.frame, navigator.bounds));
}

@end
