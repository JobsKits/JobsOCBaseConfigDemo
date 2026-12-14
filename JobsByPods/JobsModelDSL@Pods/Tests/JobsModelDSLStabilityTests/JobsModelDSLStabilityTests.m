//
//  JobsModelDSLStabilityTests.m
//  JobsModelDSL
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsModelDSL/JobsTimeModel+DSL.h>

@interface JobsModelDSLStabilityTests : XCTestCase
@end

@implementation JobsModelDSLStabilityTests

- (void)testUpdatesTheCustomYearWithoutReplacingTheCurrentTimestamp{
    JobsTimeModel *model = [JobsTimeModel new];
    XCTAssertEqual(model.byCustomYear(2030), model);
    XCTAssertEqualWithAccuracy(model.currentTimestampSec, NSDate.date.timeIntervalSince1970, 1);
    XCTAssertEqual(model.customYear, 2030);
    model.byCustomYear(2040);
    XCTAssertEqualWithAccuracy(model.currentTimestampSec, NSDate.date.timeIntervalSince1970, 1);
    XCTAssertEqual(model.customYear, 2040);
}

@end
