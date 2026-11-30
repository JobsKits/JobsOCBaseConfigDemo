//
//  JobsOCBaseConfigDemoUITests.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2025年7月3日，星期四.
//

#import "JobsOCBaseConfigDemoUITests.h"

// 用途：通过 XCUIApplication 启动被测 App，并测量启动耗时。
// 运行：选用包含 JobsOCBaseConfigDemoUITests 的测试 Scheme 执行 XCTest；当前共享 Scheme 尚未登记测试。
// 边界：由独立 UI 测试进程驱动 App，不随主 App 正常启动执行。

@implementation JobsOCBaseConfigDemoUITests

- (void)setUp {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCBaseConfigDemoUITests.class, @selector(jobsSetUp)))(self, @selector(jobsSetUp));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsSetUp{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        // Put setup code here. This method is called before the invocation of each test method in the class.
        // In UI tests it is usually best to stop immediately when a failure occurs.
        self.byContinueAfterFailure(NO);
        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    };
}

- (void)tearDown {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCBaseConfigDemoUITests.class, @selector(jobsTearDown)))(self, @selector(jobsTearDown));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsTearDown{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    };
}

- (void)testExample {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCBaseConfigDemoUITests.class, @selector(jobsTestExample)))(self, @selector(jobsTestExample));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsTestExample{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        // UI tests must launch the application that they test.
        XCUIApplication *app = [[XCUIApplication alloc] init];
        [app launch];
        // Use XCTAssert and related functions to verify your tests produce the correct results.
    };
}

- (void)testLaunchPerformance {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCBaseConfigDemoUITests.class, @selector(jobsTestLaunchPerformance)))(self, @selector(jobsTestLaunchPerformance));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsTestLaunchPerformance{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        if (@available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 7.0, *)) {
            // This measures how long it takes to launch your application.
            [self measureWithMetrics:@[[[XCTApplicationLaunchMetric alloc] init]] block:^{
                [[[XCUIApplication alloc] init] launch];
            }];
        }
    };
}

- (void)testAvatarHistoryKeepsMixedMediaManualAndMutesVideoByDefault {
    XCUIApplication *app = XCUIApplication.alloc.init;
    app.launchArguments = @[@"--jobs-coverage-route", @"JobsOCAvatarHistoryDemoVC",
                            @"-com.BSports.JobsOCSplashEnabledUserDefaultsKey", @"NO"];
    [app launch];
    XCUIElement *table = app.tables[@"jobs.avatarHistory.list"];
    XCUIElement *avatar = app.buttons[@"jobs.avatarHistory.image"];
    XCTAssertTrue([avatar waitForExistenceWithTimeout:10]);
    XCUICoordinate *top = [table coordinateWithNormalizedOffset:CGVectorMake(0.72, 0.12)];
    XCUICoordinate *bottom = [table coordinateWithNormalizedOffset:CGVectorMake(0.72, 0.92)];
    [top pressForDuration:0.12 thenDragToCoordinate:bottom withVelocity:XCUIGestureVelocitySlow thenHoldForDuration:0.20];
    NSPredicate *firstPage = [NSPredicate predicateWithFormat:@"value == %@", @"1 / 3"];
    XCTAssertEqual([XCTWaiter waitForExpectations:@[[XCTNSPredicateExpectation.alloc initWithPredicate:firstPage object:avatar]]
                                         timeout:5], XCTWaiterResultCompleted);
    XCTNSPredicateExpectation *pageChanged = [XCTNSPredicateExpectation.alloc initWithPredicate:
        [NSCompoundPredicate notPredicateWithSubpredicate:firstPage] object:avatar];
    XCTAssertEqual([XCTWaiter waitForExpectations:@[pageChanged] timeout:4.3], XCTWaiterResultTimedOut);
    [avatar swipeLeft];
    XCUIElement *speaker = app.buttons[@"jobs.avatarHistory.videoSound"];
    XCTAssertTrue([speaker waitForExistenceWithTimeout:5]);
    NSString *mutedAction = speaker.label;
    [speaker tap];
    XCTAssertNotEqualObjects(speaker.label, mutedAction);
}

- (void)testAuthCardValidatesRegistersAndSupportsRecovery {
    XCUIApplication *app = XCUIApplication.alloc.init;
    app.launchArguments = @[@"--jobs-coverage-route", @"JobsAppDoorDemoListVC",
                            @"-com.BSports.JobsOCSplashEnabledUserDefaultsKey", @"NO",
                            @"-AppleLanguages", @"(zh-Hans)", @"-AppleLocale", @"zh_CN"];
    [app launch];
    XCUIElement *entry = app.cells[@"jobs.coverage.open.JobsAuthCardDemoVC"];
    XCTAssertTrue([entry waitForExistenceWithTimeout:10]);
    [[entry coordinateWithNormalizedOffset:CGVectorMake(0.75, 0.50)] tap];
    XCUIElement *modes = app.segmentedControls[@"jobs.auth.modes"];
    XCUIElement *primary = app.buttons[@"jobs.auth.submit"];
    XCUIElement *feedback = app.staticTexts[@"jobs.auth.feedback"];
    XCTAssertTrue([modes waitForExistenceWithTimeout:5]);
    [primary tap];
    XCTAssertTrue(feedback.exists);
    [[modes.buttons elementBoundByIndex:1] tap];
    XCUIElement *username = app.textFields[@"jobs.auth.username"];
    [username tap];
    [username typeText:@"JobsCardQA"];
    XCUIElement *password = app.secureTextFields[@"jobs.auth.password"];
    [password tap];
    [password typeText:@"test"];
    XCUIElement *eye = app.buttons[@"jobs.auth.password.visibility"];
    XCTAssertTrue(eye.exists);
    NSString *closedEye = eye.label;
    [eye tap];
    XCTAssertNotEqualObjects(eye.label, closedEye);
    [app.buttons[@"jobs.auth.password.clear"] tap];
    XCTAssertFalse(app.buttons[@"jobs.auth.password.clear"].exists);
    XCUIElement *visiblePassword = app.textFields[@"jobs.auth.password"];
    [visiblePassword typeText:@"test"];
    XCUIElement *confirmation = app.secureTextFields[@"jobs.auth.confirmation"];
    [confirmation tap];
    [confirmation typeText:@"test"];
    [primary tap];
    XCTAssertEqualObjects(feedback.label, @"本地校验通过");
    [[modes.buttons elementBoundByIndex:2] tap];
    XCTAssertFalse(app.secureTextFields[@"jobs.auth.confirmation"].exists);
    [primary tap];
    XCTAssertTrue(feedback.exists);
}

// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_BEGIN JobsOCBaseConfigDemoUITests
-(JobsRetJobsOCBaseConfigDemoUITestsByBOOLBlock _Nonnull)byContinueAfterFailure{
    @jobs_weakify(self)
    return ^__kindof JobsOCBaseConfigDemoUITests * _Nullable(BOOL data){
        @jobs_strongify(self)
        [self setContinueAfterFailure:data];
        return self;
    };
}
// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_END JobsOCBaseConfigDemoUITests

@end
