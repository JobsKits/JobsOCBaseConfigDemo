//
//  JobsLockerStabilityTests.m
//  JobsLocker
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsLockerStabilityTests.h"

@implementation JobsLockerStabilityTests

- (void)testConcurrentCallersExecuteOnceUntilReset {
    JobsLocker *locker = [JobsLocker lock];
    __block NSUInteger calls = 0;
    dispatch_apply(16, dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^(size_t index) {
        locker.executeOnce(^{
            calls++;
        });
    });
    XCTAssertEqual(calls, 1u);
    XCTAssertTrue(locker.didExecuteOnce);
    locker.resetOnceState();
    XCTAssertFalse(locker.didExecuteOnce);
    locker.executeOnce(^{
        calls++;
    });
    XCTAssertEqual(calls, 2u);
}

@end
