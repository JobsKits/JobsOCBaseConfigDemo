//
//  ReachabilityExtraStabilityTests.m
//  ReachabilityExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "ReachabilityExtraStabilityTests.h"

@implementation ReachabilityExtraStabilityTests

- (void)testCellularPolicyRoundTripsWithoutStartingNotifier {
    Reachability *reachability = [Reachability reachabilityForInternetConnection];
    XCTAssertEqual(reachability.byReachableOnWWAN(NO), reachability);
    XCTAssertFalse(reachability.reachableOnWWAN);
    XCTAssertEqual(reachability.byReachableOnWWAN(YES), reachability);
    XCTAssertTrue(reachability.reachableOnWWAN);
}

@end
