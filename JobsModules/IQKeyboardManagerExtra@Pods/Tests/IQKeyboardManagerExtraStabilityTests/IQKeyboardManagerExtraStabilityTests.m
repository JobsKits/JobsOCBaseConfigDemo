//
//  IQKeyboardManagerExtraStabilityTests.m
//  IQKeyboardManagerExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "IQKeyboardManagerExtraStabilityTests.h"

@implementation IQKeyboardManagerExtraStabilityTests

- (void)testKeyboardConfigurationRoundTripsAndRestoresSharedState {
    IQKeyboardManager *manager = IQKeyboardManager.sharedManager;
    BOOL original = manager.shouldResignOnTouchOutside;
    @try {
        XCTAssertEqual(manager.byShouldResignOnTouchOutside(!original), manager);
        XCTAssertEqual(manager.shouldResignOnTouchOutside, !original);
    } @finally {
        manager.byShouldResignOnTouchOutside(original);
    }
}

@end
