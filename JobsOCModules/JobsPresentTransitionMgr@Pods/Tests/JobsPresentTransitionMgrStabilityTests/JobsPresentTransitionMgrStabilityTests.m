//
//  JobsPresentTransitionMgrStabilityTests.m
//  JobsPresentTransitionMgr
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsPresentTransitionMgrStabilityTests.h"

@implementation JobsPresentTransitionMgrStabilityTests

- (void)testTransitionSettingsSurviveChaining {
    JobsPresentTransitionMgr *transition = [[JobsPresentTransitionMgr alloc] initWithPresentedViewController:[UIViewController new]
                                                                                   presentingViewController:[UIViewController new]];
    XCTAssertEqual(transition.byDirection(JobsTransitionDirectionLeft).byPresentedRatio(0.7).byDimmingAlpha(0.2), transition);
    XCTAssertEqual(transition.direction, JobsTransitionDirectionLeft);
    XCTAssertEqualWithAccuracy(transition.presentedRatio, 0.7, 0.01);
    XCTAssertEqualWithAccuracy(transition.dimmingAlpha, 0.2, 0.01);
}

@end
