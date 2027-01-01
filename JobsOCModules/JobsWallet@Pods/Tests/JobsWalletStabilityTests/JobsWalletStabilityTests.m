//
//  JobsWalletStabilityTests.m
//  JobsWallet
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsWalletStabilityTests.h"

@implementation JobsWalletStabilityTests

- (void)testWalletLayoutChainPreservesCardGeometry {
    JobsWalletCollectionViewLayout *layout = [JobsWalletCollectionViewLayout new];
    XCTAssertEqual(layout.byItemHeight(180).byOverlapRatio(0.3).byPadding(12), layout);
    XCTAssertEqualWithAccuracy(layout.itemHeight, 180, 0.01);
    XCTAssertEqualWithAccuracy(layout.overlapRatio, 0.3, 0.01);
    XCTAssertEqualWithAccuracy(layout.padding, 12, 0.01);
}

@end
