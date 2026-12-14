//
//  JobsGestureLockStabilityTests.m
//  JobsGestureLock
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsGestureLock/JobsGestureLock.h>

@interface JobsGestureLockStabilityTests : XCTestCase
@end

@implementation JobsGestureLockStabilityTests

- (void)testCopiesConfigurationIndependentlyForDifferentLockScreens{
    JobsGestureLockConfiguration *original = JobsGestureLockConfiguration.defaultConfiguration();
    original.byMinimumPatternLength(4).byMismatchStatusText(@"Try again");
    JobsGestureLockConfiguration *copy = [original copy];
    copy.byMinimumPatternLength(6).byMismatchStatusText(@"Patterns differ");
    XCTAssertEqual(original.minimumPatternLength, 4u);
    XCTAssertEqual(copy.minimumPatternLength, 6u);
    XCTAssertEqualObjects(original.mismatchStatusText, @"Try again");
    XCTAssertEqualObjects(copy.mismatchStatusText, @"Patterns differ");
}

@end
