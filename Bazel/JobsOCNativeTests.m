//
//  JobsOCNativeTests.m
//  JobsOCNativeTests
//
//  Created by Jobs on 2026年12月27日，星期日.
//

#import <XCTest/XCTest.h>
#import "JobsAsyncUIKitTask.h"
#import "JobsAvatarInitials.h"
#import "JobsOCListCellContextMenuBuilder.h"
#import "JobsPodsStabilitySceneDelegate.h"
#import "JobsRandomUtils.h"
#import "JobsStringUtils.h"

// 独立 XCTest bundle 直接链接六个组件，验证未启动业务 App 时的基础行为。
@interface JobsOCNativeTests : XCTestCase
@end

@implementation JobsOCNativeTests

- (void)testAvatarUsesSingleGraphemeAndNormalizedName {
    XCTAssertEqualObjects([JobsAvatarInitials textForName:@"  👩🏽‍💻 Jobs"], @"👩🏽‍💻");
    XCTAssertEqualObjects([JobsAvatarInitials textForName:@"\n\t"], @"#");
    XCTAssertEqual([JobsAvatarInitials paletteIndexForName:@"  ＪＯＢＳ "],
                   [JobsAvatarInitials paletteIndexForName:@"jobs"]);
}

- (void)testSingleValueRandomRanges {
    XCTAssertEqual(JobsRandomXY(-7, -7), -7);
    XCTAssertEqual(JobsBaseRandomOffsetValueWithNoContainBorderValue(6, 5), 5);
    XCTAssertEqual(JobsBaseRandomNoContainBorderValue(0), 0);
}

- (void)testStringGuardDistinguishesEmptyValuesFromZero {
    XCTAssertTrue(isNull(NSNull.null));
    XCTAssertNil(JobsUrl(@" \n"));
    XCTAssertEqualObjects(Guard(@"<null>"), @"");
    XCTAssertEqualObjects(Guard(@"0"), @"0");
    XCTAssertEqualObjects(JobsFormattedString(@"%@: %d", @"共计", 0), @"共计: 0");
}

- (void)testCancellingRenderTaskTwiceLeavesItCancelled {
    JobsAsyncUIKitTask *task = JobsAsyncUIKitTask.new;
    XCTAssertFalse(task.isCancelled);
    [task cancel];
    XCTAssertTrue(task.isCancelled);
    [task cancel];
    XCTAssertTrue(task.isCancelled);
}

- (void)testMenuRetainsRowIdentityWithoutRunningActions {
    __block NSUInteger calls = 0;
    dispatch_block_t record = ^{
        calls += 1;
    };
    UIContextMenuConfiguration *menu =
        [JobsOCListCellContextMenuBuilder configurationWithIdentifier:@"row-42"
                                                               title:@"置顶"
                                                              pinned:NO
                                                         deleteTitle:@"删除"
                                                               onPin:record
                                                            onDelete:record];
    XCTAssertEqualObjects(menu.identifier, @"row-42");
    XCTAssertEqual(calls, 0u);
}

- (void)testStabilityDelegateWaitsForWindowScene {
    JobsPodsStabilitySceneDelegate *delegate = JobsPodsStabilitySceneDelegate.new;
    XCTAssertTrue([delegate respondsToSelector:@selector(scene:willConnectToSession:options:)]);
    XCTAssertNil(delegate.window);
}

@end
