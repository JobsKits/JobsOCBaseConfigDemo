//
//  JobsOCBaseConfigDemoUITestsLaunchTests.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年6月27日，星期六.
//

#import "JobsOCBaseConfigDemoUITestsLaunchTests.h"

// 用途：实现自动化测试；按目标 UI 配置启动 App，并保留启动界面截图附件。
// 运行：在 Xcode 的 JobsOCBaseConfigDemoUITests 测试 Target 执行，或由现有 CI 调用；不编入主 App。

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
