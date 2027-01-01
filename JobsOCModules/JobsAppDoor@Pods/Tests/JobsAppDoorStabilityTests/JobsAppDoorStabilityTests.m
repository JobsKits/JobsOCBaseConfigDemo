//
//  JobsAppDoorStabilityTests.m
//  JobsAppDoor
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsAppDoor/JobsAppDoorGraphicCaptchaConfig.h>
#import <JobsOCGraphicCaptcha/JobsOCGraphicCaptchaConfig.h>

@interface JobsAppDoorStabilityTests : XCTestCase
@end

@implementation JobsAppDoorStabilityTests

- (void)testResolvesConfiguredCaptchaLengthAndCasePolicy{
    JobsAppDoorGraphicCaptchaConfig *configuration = JobsAppDoorGraphicCaptchaConfig.numberAndEnglishConfig();
    configuration.byLength(6).byCaseSensitive(YES);
    JobsOCGraphicCaptchaConfig *resolved = configuration.resolvedCaptchaConfig();
    XCTAssertEqual(resolved.length, 6u);
    XCTAssertTrue(resolved.caseSensitive);
    XCTAssertNotEqual(resolved.characterUnits, 0u);
}

@end
