//
//  JobsNavBarStabilityTests.m
//  JobsNavBar
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsNavBarStabilityTests.h"

@implementation JobsNavBarStabilityTests

- (void)testNavbarConfigurationFactoryInvokesItsBlockOnce {
    __block JobsNavBarConfig *received;
    __block NSUInteger count = 0;
    JobsNavBarConfig *config = jobsMakeNavBarConfig(^(JobsNavBarConfig *candidate) {
        received = candidate;
        count++;
    });
    XCTAssertTrue([config isKindOfClass:JobsNavBarConfig.class]);
    XCTAssertEqual(config, received);
    XCTAssertEqual(count, 1u);
}

@end
