//
//  JobsCustomViewStabilityTests.m
//  JobsCustomView
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsCustomView/JobsCustomViewHeader.h>

@interface JobsCustomViewStabilityTests : XCTestCase
@end

@implementation JobsCustomViewStabilityTests

- (void)testReportsAPositivePreferredSizeWithoutBusinessData{
    CGSize preferredSize = JobsCustomView.viewSizeByModel(nil);
    XCTAssertGreaterThan(preferredSize.width, 0);
    XCTAssertGreaterThan(preferredSize.height, 0);
    JobsCustomView *dateFilter = [[JobsCustomView alloc] initWithFrame:(CGRect){CGPointZero, preferredSize}];
    XCTAssertEqual(dateFilter.byBtnSize(CGSizeMake(100, 44)), dateFilter);
    XCTAssertTrue(CGSizeEqualToSize(dateFilter.bounds.size, preferredSize));
}

@end
