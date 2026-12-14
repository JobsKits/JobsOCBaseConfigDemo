//
//  JobsOCAvatarHistoryStabilityTests.m
//  JobsOCAvatarHistory
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCAvatarHistoryStabilityTests.h"

@implementation JobsOCAvatarHistoryStabilityTests

- (void)testReplacingVideoHistoryClearsPlaybackFlag {
    UIImage *placeholder = [[UIImage alloc] init];
    JobsOCAvatarHistoryView *history = [[JobsOCAvatarHistoryView alloc] initWithPlaceholder:placeholder];
    JobsOCAvatarHistoryItem *photo = [[JobsOCAvatarHistoryItem alloc] initWithIdentifier:@"photo" image:placeholder];
    JobsOCAvatarHistoryItem *video = [[JobsOCAvatarHistoryItem alloc] initWithIdentifier:@"video"
                                                                                 image:placeholder
                                                                              videoURL:[NSURL fileURLWithPath:@"/tmp/avatar.mp4"]];
    [history applyCurrentItem:photo historyItems:@[video]];
    XCTAssertTrue(history.containsVideo);
    [history applyCurrentItem:photo historyItems:@[]];
    XCTAssertFalse(history.containsVideo);
    XCTAssertFalse(history.isExpanded);
}

@end
