//
//  JobsMonitorNetwokingStabilityTests.m
//  JobsMonitorNetwoking
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsMonitorNetwoking/JobsMonitorNetwokingHeader.h>

@interface JobsMonitorNetwokingStabilityTests : XCTestCase
@end

@implementation JobsMonitorNetwokingStabilityTests

- (void)testChangesDisplayUnitsAtEachBinaryBoundary{
    JobsMonitorNetwoking *monitor = [JobsMonitorNetwoking sharedManager];
    XCTAssertEqualObjects(monitor.formatNetWork(1023), @"1023B/秒");
    XCTAssertEqualObjects(monitor.formatNetWork(1024), @"1.0KB/秒");
    XCTAssertEqualObjects(monitor.formatNetWork(1024 * 1024), @"1.00MB/秒");
    XCTAssertEqualObjects(monitor.formatNetWork(1024LL * 1024 * 1024), @"1.00GB/秒");
}

@end
