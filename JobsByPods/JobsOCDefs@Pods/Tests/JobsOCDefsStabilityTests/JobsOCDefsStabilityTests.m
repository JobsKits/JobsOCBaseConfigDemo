//
//  JobsOCDefsStabilityTests.m
//  JobsOCDefs
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCDefsStabilityTests.h"

@implementation JobsOCDefsStabilityTests

- (void)testFallbackHelpersPreserveValidValues {
    NSString *primary = @"value";
    XCTAssertEqualObjects(Jobs3TO(primary, @"fallback"), primary);
    XCTAssertEqualObjects(Jobs3TO(nil, @"fallback"), @"fallback");
    XCTAssertEqualWithAccuracy(jobs3TO(4, 10), 4, 0.01);
    XCTAssertEqualWithAccuracy(jobs3TO(0, 10), 10, 0.01);
}

@end
