//
//  JobsLuckyEnvelopeRainStabilityTests.m
//  JobsLuckyEnvelopeRain
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsLuckyEnvelopeRain/JobsLuckyEnvelopeRain.h>

@interface JobsLuckyEnvelopeRainStabilityTests : XCTestCase
@end

@implementation JobsLuckyEnvelopeRainStabilityTests

- (void)testCopiesPacketSizeAndSpawnLimitIndependently{
    JobsRedPacketRainConfig *original = JobsRedPacketRainConfig.defaultConfig();
    original.byPacketSize(CGSizeMake(30, 46)).byMaxConcurrentCount(8);
    JobsRedPacketRainConfig *copy = [original copy];
    copy.byMaxConcurrentCount(2);
    XCTAssertEqual(original.maxConcurrentCount, 8u);
    XCTAssertEqual(copy.maxConcurrentCount, 2u);
    XCTAssertTrue(CGSizeEqualToSize(copy.packetSize, CGSizeMake(30, 46)));
}

@end
