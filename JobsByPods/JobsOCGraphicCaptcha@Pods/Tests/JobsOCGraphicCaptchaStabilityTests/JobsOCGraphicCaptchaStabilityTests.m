//
//  JobsOCGraphicCaptchaStabilityTests.m
//  JobsOCGraphicCaptcha
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsOCGraphicCaptcha/JobsOCGraphicCaptchaHeader.h>

@interface JobsOCGraphicCaptchaStabilityTests : XCTestCase
@end

@implementation JobsOCGraphicCaptchaStabilityTests

- (void)testValidatesTrimmedInputWithTheConfiguredCasePolicy{
    XCTAssertTrue([JobsOCGraphicCaptchaGenerator validateInput:@"  aB2\n" captcha:@"Ab2" caseSensitive:NO]);
    XCTAssertFalse([JobsOCGraphicCaptchaGenerator validateInput:@"aB2" captcha:@"Ab2" caseSensitive:YES]);
    XCTAssertFalse([JobsOCGraphicCaptchaGenerator validateInput:@" \n" captcha:@" " caseSensitive:NO]);
}

@end
