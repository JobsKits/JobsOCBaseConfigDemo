//
//  JobsOCTimerStabilityTests.m
//  JobsOCTimer
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCTimerStabilityTests.h"

@implementation JobsOCTimerStabilityTests

- (void)testCancellingAConfiguredTimerLeavesItStopped {
    JobsTimer *timer = [JobsTimer new];
    XCTAssertEqual(timer.byTimeInterval(0.25).byAutoManageAppState(NO), timer);
    XCTAssertEqualWithAccuracy(timer.timeInterval, 0.25, 0.001);
    [timer stop];
    [timer stop];
    XCTAssertFalse(timer.running);
    XCTAssertFalse(timer.paused);
    XCTAssertTrue(timer.isStop);
}

@end
