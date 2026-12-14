//
//  JobsDebugPanelStabilityTests.m
//  JobsDebugPanel
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsDebugPanelStabilityTests.h"

@implementation JobsDebugPanelStabilityTests

- (void)testEnvironmentCopiesInputAndReturnsItself {
    NSMutableString *identifier = [NSMutableString stringWithString:@"qa"];
    JobsDebugEnvironment *environment = [JobsDebugEnvironment new];
    XCTAssertEqual(environment.byIdentifier(identifier).byTitle(@"QA").byBaseURL(@"https://example.invalid"), environment);
    [identifier appendString:@"-changed"];
    XCTAssertEqualObjects(environment.identifier, @"qa");
    XCTAssertEqualObjects(environment.title, @"QA");
    XCTAssertEqualObjects(environment.baseURL, @"https://example.invalid");
}

@end
