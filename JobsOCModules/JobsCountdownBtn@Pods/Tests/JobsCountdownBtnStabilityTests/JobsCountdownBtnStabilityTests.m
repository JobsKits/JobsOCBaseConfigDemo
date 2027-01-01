//
//  JobsCountdownBtnStabilityTests.m
//  JobsCountdownBtn
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsCountdownBtn/JobsCountdownBtn.h>

@interface JobsCountdownBtnStabilityTests : XCTestCase
@end

@implementation JobsCountdownBtnStabilityTests

- (void)testRestoresEnabledStateAndConfiguredTitleAfterCountdown{
    JobsCountdownBtn *button = JobsCountdownBtn.verificationCodeButton();
    button.byJobsCountdownNormalTitle(@"Resend code");
    button.enabled = NO;
    button.jobsResetCountdownTitle();
    XCTAssertTrue(button.enabled);
    NSString *title = button.configuration.attributedTitle.string ?: button.configuration.title ?: button.currentTitle;
    XCTAssertEqualObjects(title, @"Resend code");
}

@end
