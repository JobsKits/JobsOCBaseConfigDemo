//
//  GKCustomNavigationBarExtraStabilityTests.m
//  GKCustomNavigationBarExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "GKCustomNavigationBarExtraStabilityTests.h"

@implementation GKCustomNavigationBarExtraStabilityTests

- (void)testEmptyViewModelDoesNotCreateAnEmptyNavigationTitle {
    UIViewController *controller = [UIViewController new];
    XCTAssertNotNil(controller.gk_navTitleBtnBy);
    XCTAssertNil(controller.gk_navTitleViewBy(nil));
}

@end
