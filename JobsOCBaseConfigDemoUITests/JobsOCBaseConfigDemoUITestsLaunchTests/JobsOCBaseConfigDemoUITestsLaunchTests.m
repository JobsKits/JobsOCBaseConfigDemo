//
//  JobsOCBaseConfigDemoUITestsLaunchTests.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2025年7月3日，星期四.
//

#import "JobsOCBaseConfigDemoUITestsLaunchTests.h"

// 用途：在各目标 UI 配置下启动 App，将启动画面作为保留的 XCTest 截图附件。
// 运行：选用包含 JobsOCBaseConfigDemoUITests 的测试 Scheme 执行 XCTest。
// 边界：由独立 UI 测试进程采集截图，不随主 App 正常启动执行。

@implementation JobsOCBaseConfigDemoUITestsLaunchTests

+ (BOOL)runsForEachTargetApplicationUIConfiguration {
    return YES;
}

- (void)setUp {
    [super setUp];
    self.continueAfterFailure = NO;
}

- (void)testLaunch {
    XCUIApplication *app = [[XCUIApplication alloc] init];
    [app launch];
    XCTAttachment *attachment = [XCTAttachment attachmentWithScreenshot:XCUIScreen.mainScreen.screenshot];
    attachment.name = @"Launch Screen";
    attachment.lifetime = XCTAttachmentLifetimeKeepAlways;
    [self addAttachment:attachment];
}

@end
