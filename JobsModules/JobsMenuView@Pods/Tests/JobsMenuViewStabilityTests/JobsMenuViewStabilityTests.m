//
//  JobsMenuViewStabilityTests.m
//  JobsMenuView
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsMenuView/JobsMenuViewHeader.h>

@interface JobsMenuViewStabilityTests : XCTestCase
@end

@implementation JobsMenuViewStabilityTests

- (void)testCreatesItsLinkedMenuWhenFirstConfigured{
    JobsMenuView *menu = [[JobsMenuView alloc] initWithFrame:CGRectMake(0, 0, 320, 200)];
    menu.titleMutArr = [NSMutableArray arrayWithObject:@"General"];
    menu.subViewMutArr = [NSMutableArray arrayWithObject:[UIView new]];
    menu.jobsRichViewByModel(nil);
    NSArray<UIView *> *firstSubviews = [menu.subviews copy];
    XCTAssertGreaterThan(firstSubviews.count, 0u);
    menu.jobsRichViewByModel(nil);
    XCTAssertEqualObjects(menu.subviews, firstSubviews);
}

@end
