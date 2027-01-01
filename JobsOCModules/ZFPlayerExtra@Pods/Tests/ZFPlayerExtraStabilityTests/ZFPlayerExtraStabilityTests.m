//
//  ZFPlayerExtraStabilityTests.m
//  ZFPlayerExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "ZFPlayerExtraStabilityTests.h"

@implementation ZFPlayerExtraStabilityTests

- (void)testAVPlayerVolumeCanBeConfiguredWithoutStartingPlayback {
    ZFAVPlayerManager *player = [ZFAVPlayerManager new];
    XCTAssertEqual(player.byVolume(0.25), player);
    XCTAssertEqualWithAccuracy(player.volume, 0.25, 0.01);
    XCTAssertNil(player.assetURL);
    XCTAssertFalse(player.isPlaying);
}

@end
