//
//  JobsFiltrationViewStabilityTests.m
//  JobsFiltrationView
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsFiltrationView/JobsFiltrationViewHeader.h>

@interface JobsFiltrationViewStabilityTests : XCTestCase
@end

@implementation JobsFiltrationViewStabilityTests

- (void)testCreatesTheFilterChoicesOnceAcrossModelRefreshes{
    JobsFiltrationView *filter = [[JobsFiltrationView alloc] initWithFrame:CGRectMake(0, 0, 300, 134)];
    UIViewModel *model = [UIViewModel new];
    filter.jobsRichViewByModel(model);
    NSArray<UIView *> *firstSubviews = [filter.subviews copy];
    XCTAssertGreaterThan(firstSubviews.count, 0u);
    filter.jobsRichViewByModel(model);
    XCTAssertEqualObjects(filter.subviews, firstSubviews);
}

@end
