//
//  JobsFuseAnimationStabilityTests.m
//  JobsFuseAnimation
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsFuseAnimation/JobsFuseAnimation.h>

@interface JobsFuseAnimationStabilityTests : XCTestCase
@end

@implementation JobsFuseAnimationStabilityTests

- (void)testCopiesBubbleTimingAndCapacityIndependently{
    JobsFuseBubbleConfig *original = JobsFuseBubbleConfig.config();
    original.byEmissionInterval(0.25).byMaximumConcurrentCount(4);
    JobsFuseBubbleConfig *copy = [original copy];
    copy.byMaximumConcurrentCount(2);
    XCTAssertEqual(original.maximumConcurrentCount, 4);
    XCTAssertEqual(copy.maximumConcurrentCount, 2);
    XCTAssertEqualWithAccuracy(copy.emissionInterval, 0.25, 0.001);
}

@end
