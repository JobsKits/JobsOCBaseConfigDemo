//
//  FDFullscreenPopGestureStabilityTests.m
//  FDFullscreenPopGesture
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <FDFullscreenPopGesture/FDFullscreenPopGesture.h>

@interface FDFullscreenPopGestureStabilityTests : XCTestCase
@end

@implementation FDFullscreenPopGestureStabilityTests

- (void)testKeepsGestureConfigurationScopedToEachNavigationController{
    UINavigationController *first = [[UINavigationController alloc] initWithRootViewController:[UIViewController new]];
    UINavigationController *second = [[UINavigationController alloc] initWithRootViewController:[UIViewController new]];
    XCTAssertTrue(first.fd_viewControllerBasedNavigationBarAppearanceEnabled);
    XCTAssertEqual(first.byFd_viewControllerBasedNavigationBarAppearanceEnabled(NO), first);
    XCTAssertFalse(first.fd_viewControllerBasedNavigationBarAppearanceEnabled);
    XCTAssertTrue(second.fd_viewControllerBasedNavigationBarAppearanceEnabled);
    XCTAssertEqual(first.fd_fullscreenPopGestureRecognizer, first.fd_fullscreenPopGestureRecognizer);
    XCTAssertNotEqual(first.fd_fullscreenPopGestureRecognizer, second.fd_fullscreenPopGestureRecognizer);
}

@end
