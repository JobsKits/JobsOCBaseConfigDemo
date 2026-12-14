//
//  JobsOCStabilitySupportStabilityTests.m
//  JobsOCStabilitySupport
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCStabilitySupportStabilityTests.h"

@implementation JobsOCStabilitySupportStabilityTests

- (void)testNonWindowSceneDoesNotAllocateAWindow {
    JobsPodsStabilitySceneDelegate *delegate = [JobsPodsStabilitySceneDelegate new];
    XCTAssertTrue([delegate conformsToProtocol:@protocol(UIWindowSceneDelegate)]);
    XCTAssertNil(delegate.window);

    // A UIWindow can only be attached when UIKit supplies a UIWindowScene.
    UIScene *nonWindowScene = (id)[NSObject new];
    UISceneSession *session = (id)[NSObject new];
    UISceneConnectionOptions *options = (id)[NSObject new];
    [delegate scene:nonWindowScene willConnectToSession:session options:options];
    XCTAssertNil(delegate.window);
}

@end
