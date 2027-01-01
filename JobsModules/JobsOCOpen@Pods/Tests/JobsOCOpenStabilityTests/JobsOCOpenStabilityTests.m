//
//  JobsOCOpenStabilityTests.m
//  JobsOCOpen
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCOpenStabilityTests.h"

@implementation JobsOCOpenStabilityTests

- (void)testURLNormalizationDoesNotLaunchAnApplication {
    XCTAssertNil(JobsOCOpenConfiguration.jobsURLWithString(@"  \n"));
    NSURL *webURL = JobsOCOpenConfiguration.jobsURLWithString(@" example.invalid/path ");
    XCTAssertEqualObjects(webURL.scheme, @"https");
    XCTAssertEqualObjects(webURL.host, @"example.invalid");
    NSURL *mailURL = JobsOCOpenConfiguration.jobsURLWithString(@"mailto:person@example.invalid");
    XCTAssertEqualObjects(mailURL.scheme, @"mailto");
}

@end
