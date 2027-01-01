//
//  JobsViewPushStabilityTests.m
//  JobsViewPush
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsViewPush/JobsViewPush.h>

@interface JobsViewPushStabilityTests : XCTestCase
@end

@implementation JobsViewPushStabilityTests

- (void)testConfigurationCopyDoesNotSharePresentationSettings{
    JobsViewPushConfiguration *original = JobsViewPushConfiguration.defaultConfiguration();
    original.byPresentedRatio(0.4).byAnimationDuration(0.2).byDismissOnBackgroundTap(YES);
    JobsViewPushConfiguration *copy = [original copy];
    copy.byPresentedRatio(0.75).byDismissOnBackgroundTap(NO);
    XCTAssertEqualWithAccuracy(original.presentedRatio, 0.4, 0.001);
    XCTAssertEqualWithAccuracy(copy.presentedRatio, 0.75, 0.001);
    XCTAssertEqualWithAccuracy(copy.animationDuration, 0.2, 0.001);
    XCTAssertTrue(original.dismissOnBackgroundTap);
    XCTAssertFalse(copy.dismissOnBackgroundTap);
}

@end
