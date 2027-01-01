//
//  JobsDeviceInfoStabilityTests.m
//  JobsDeviceInfo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsDeviceInfo/JobsDeviceInfo.h>

@interface JobsDeviceInfoStabilityTests : XCTestCase
@end

@implementation JobsDeviceInfoStabilityTests

- (void)testReportsTheNativeSystemVersionAndName{
    NSObject *reader = [NSObject new];
    NSString *systemVersion = UIDevice.currentDevice.systemVersion;
    XCTAssertGreaterThan(systemVersion.length, 0u);
    XCTAssertEqualObjects(reader.deviceSystemVersion(), systemVersion);
    XCTAssertEqualObjects(reader.deviceSystemName(), UIDevice.currentDevice.systemName);
}

@end
