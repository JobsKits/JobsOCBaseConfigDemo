//
//  JobsOCBaseConfigDemoUITests.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2025年7月3日，星期四.
//

#import "JobsOCBaseConfigDemoUITests.h"

// 用途：通过 XCUIApplication 启动被测 App，并测量启动耗时。
// 运行：选用包含 JobsOCBaseConfigDemoUITests 的测试 Scheme 执行 XCTest。
// 边界：由独立 UI 测试进程驱动 App，不随主 App 正常启动执行。

static XCUIApplication *JobsLaunchDemoFromSearch(NSString *query, NSString *title) {
    XCUIApplication *app = XCUIApplication.alloc.init;
    app.launchArguments = @[@"--jobs-coverage-route", @"ViewController_1",
                            @"-com.BSports.JobsOCSplashEnabledUserDefaultsKey", @"NO",
                            @"-AppleLanguages", @"(zh-Hans)", @"-AppleLocale", @"zh_CN"];
    [app launch];

    XCUIElement *menu = app.buttons[@"jobs.coverage.open.functionMenu"];
    XCTAssertTrue([menu waitForExistenceWithTimeout:15], @"功能实验室的菜单应可打开。");
    [menu tap];
    XCUIElement *search = app.cells[@"jobs.coverage.open.function.0"];
    XCTAssertTrue([search waitForExistenceWithTimeout:5]);
    [search tap];
    XCUIElement *field = app.textFields[@"jobs.root.search.field"];
    XCTAssertTrue([field waitForExistenceWithTimeout:5]);
    [field tap];
    [field typeText:query];

    XCUIElement *entry = app.staticTexts[title].firstMatch;
    XCTAssertTrue([entry waitForExistenceWithTimeout:8], @"首页搜索应能定位 %@。", title);
    [entry tap];
    return app;
}

static void JobsCheckMobileDB(XCUIElement *list, NSString *chinese, NSString *english,
                              NSInteger count, NSInteger pending, NSInteger sent) {
    NSString *zh = [chinese stringByAppendingString:@" · 核对通过 · "];
    NSString *en = [english stringByAppendingString:@" · Verified · "];
    NSPredicate *verified = [NSPredicate predicateWithFormat:@"label BEGINSWITH %@ OR label BEGINSWITH %@", zh, en];
    XCUIElement *status = [list.staticTexts matchingPredicate:verified].firstMatch;
    XCTAssertTrue([status waitForExistenceWithTimeout:15], @"%@ 未完成或未通过核对", chinese);
    NSString *format = [status.label hasPrefix:zh]
        ? @"消息总数 %ld · 待发 %ld · 已发送 %ld"
        : @"Messages %ld · Pending %ld · Sent %ld";
    NSString *expected = [NSString stringWithFormat:format, (long)count, (long)pending, (long)sent];
    NSPredicate *snapshot = [NSPredicate predicateWithFormat:@"label BEGINSWITH %@ AND label ENDSWITH %@",
                                                          @"JobsMobileDB ", expected];
    XCTAssertTrue([[list.staticTexts matchingPredicate:snapshot].firstMatch waitForExistenceWithTimeout:5],
                  @"%@ 之后应显示 %@", chinese, expected);
    NSLog(@"JobsMobileDB | %@ | %@", status.label, expected);
}

static XCUIApplication *JobsLaunchAsyncUIKitDemo(void) {
    return JobsLaunchDemoFromSearch(@"JobsAsyncUIKit", @"JobsAsyncUIKit");
}

static XCUIApplication *JobsLaunchMediaGridDemo(void) {
    return JobsLaunchDemoFromSearch(@"MediaGridMenu", @"九宫格");
}

static void JobsKeepAsyncUIKitScreenshot(XCTestCase *test, NSString *name) {
    XCTAttachment *attachment = [XCTAttachment attachmentWithScreenshot:XCUIScreen.mainScreen.screenshot];
    attachment.name = name;
    attachment.lifetime = XCTAttachmentLifetimeKeepAlways;
    [test addAttachment:attachment];
}

static CGRect JobsAsyncUIKitSnapshotFrame(id<XCUIElementSnapshot> element, NSString *identifier) {
    if ([element.identifier isEqualToString:identifier] && !CGRectIsEmpty(element.frame)) {
        return element.frame;
    }
    for (id<XCUIElementSnapshot> child in element.children) {
        CGRect frame = JobsAsyncUIKitSnapshotFrame(child, identifier);
        if (!CGRectIsNull(frame)) {
            return frame;
        }
    }
    return CGRectNull;
}

// UI 测试运行于独立 XCTest 进程，仅使用系统生命周期和测试接口。
@implementation JobsOCBaseConfigDemoUITests

- (void)setUp {
    [super setUp];
    self.continueAfterFailure = NO;
}

- (void)testVoIPDemoRejectsExpiredPayloadFromHome {
    XCUIApplication *app = JobsLaunchDemoFromSearch(@"CallKit", @"CallKit · PushKit");
    XCUIElement *valid = app.buttons[@"jobs.voip.payload"];
    XCUIElement *expired = app.buttons[@"jobs.voip.expired"];
    XCUIElement *local = app.buttons[@"jobs.parity.primaryAction"];
    XCTAssertTrue([valid waitForExistenceWithTimeout:8]);
    XCTAssertTrue(expired.exists);
    XCTAssertTrue(local.exists);
    [expired tap];
    XCUIElement *status = app.staticTexts[@"jobs.parity.status"];
    NSPredicate *rejection = [NSPredicate predicateWithFormat:@"label CONTAINS %@ OR label CONTAINS %@",
                              @"载荷已过期或格式无效", @"Expired or invalid payload"];
    [self expectationForPredicate:rejection evaluatedWithObject:status handler:nil];
    [self waitForExpectationsWithTimeout:5 handler:nil];
    XCTAssertTrue(valid.enabled);
    XCTAssertTrue(expired.enabled);
    XCTAssertTrue(local.enabled);
    JobsKeepAsyncUIKitScreenshot(self, @"VoIP · Expired payload");
}

- (void)testJobsMobileDBFromHome {
    XCUIApplication *app = JobsLaunchDemoFromSearch(@"JobsMobileDB", @"JobsMobileDB");
    XCUIElement *list = app.tables[@"jmdb.list"];
    JobsCheckMobileDB(list, @"读取状态", @"Refresh status", 0, 0, 0);
    [list.cells[@"jmdb.seed"] tap];
    JobsCheckMobileDB(list, @"生成 1,000 条消息", @"Create 1,000 messages", 1000, 0, 0);
    [list.cells[@"jmdb.send"] tap];
    JobsCheckMobileDB(list, @"离线发送一条", @"Send one offline", 1001, 1, 0);

    // 退出进程后仍从首页进入，排除仅保存在页面内存里的待发状态。
    [app terminate];
    app = JobsLaunchDemoFromSearch(@"JobsMobileDB", @"JobsMobileDB");
    list = app.tables[@"jmdb.list"];
    JobsCheckMobileDB(list, @"读取状态", @"Refresh status", 1001, 1, 0);
    JobsKeepAsyncUIKitScreenshot(self, @"JobsMobileDB-cold");
    [list.cells[@"jmdb.reopen"] tap];
    JobsCheckMobileDB(list, @"重开数据库", @"Reopen database", 1001, 1, 0);
    [list.cells[@"jmdb.ack"] tap];
    JobsCheckMobileDB(list, @"重复确认两次", @"Confirm twice", 1001, 0, 1);
    JobsKeepAsyncUIKitScreenshot(self, @"JobsMobileDB-ack");
    [list.cells[@"jmdb.rollback"] tap];
    JobsCheckMobileDB(list, @"验证事务回滚", @"Verify rollback", 1001, 0, 1);
    [list.cells[@"jmdb.bench"] tap];
    JobsCheckMobileDB(list, @"独立压测 10,000 条", @"Benchmark 10,000 in a separate database", 1001, 0, 1);
    JobsKeepAsyncUIKitScreenshot(self, @"JobsMobileDB-bench");

    [list.cells[@"jmdb.next"] tap];
    XCTAssertTrue([list.cells[@"jmdb.prev"] waitForExistenceWithTimeout:5]);
    NSPredicate *secondPage = [NSPredicate predicateWithFormat:@"label ENDSWITH %@", @" · 2 / 21"];
    XCTAssertTrue([[list.staticTexts matchingPredicate:secondPage].firstMatch waitForExistenceWithTimeout:5]);
    [list.cells[@"jmdb.account"] tap];
    JobsCheckMobileDB(list, @"读取状态", @"Refresh status", 0, 0, 0);
    [list.cells[@"jmdb.account"] tap];
    JobsCheckMobileDB(list, @"读取状态", @"Refresh status", 1001, 0, 1);

    [list.cells[@"jmdb.reset"] tap];
    NSPredicate *reset = [NSPredicate predicateWithFormat:@"label == %@ OR label == %@",
                                                      @"重置当前账号", @"Reset this account"];
    XCUIElement *confirm = [app.alerts.buttons matchingPredicate:reset].firstMatch;
    XCTAssertTrue([confirm waitForExistenceWithTimeout:5]);
    [confirm tap];
    JobsCheckMobileDB(list, @"重置当前账号", @"Reset this account", 0, 0, 0);
}

- (void)testHomeFloatingControlsFollowWindow {
    XCUIApplication *app = XCUIApplication.alloc.init;
    app.launchArguments = @[@"--jobs-coverage-route", @"ViewController_1",
                            @"-com.BSports.JobsOCSplashEnabledUserDefaultsKey", @"NO",
                            @"-com.jobs.demoList.showsSuspendTimeButton", @"YES"];
    [app launch];
    XCUIElement *table = app.tables[@"jobs.coverage.root.table"];
    XCUIElement *clock = app.buttons[@"jobs.coverage.root.time"];
    XCUIElement *spin = app.buttons[@"jobs.coverage.root.spin"];
    XCUIElement *fuse = app.buttons[@"jobs.coverage.root.fuse"];
    XCTAssertTrue([table waitForExistenceWithTimeout:20]);
    XCTAssertTrue([clock waitForExistenceWithTimeout:10]);
    XCTAssertTrue(spin.exists && fuse.exists);

    /// 使用同一页面的列表坐标，等待过渡结束后再读取动画按钮的中心。
    void (^checkLayout)(CGRect) = ^(CGRect differentFrom) {
        __block CGRect previous = CGRectNull;
        NSPredicate *stable = [NSPredicate predicateWithBlock:^BOOL(XCUIElement *list, NSDictionary *bindings) {
            CGRect current = list.frame;
            BOOL ready = !CGRectIsEmpty(current) && CGRectEqualToRect(current, previous) &&
                !CGRectEqualToRect(current, differentFrom);
            previous = current;
            return ready;
        }];
        [self expectationForPredicate:stable evaluatedWithObject:table handler:nil];
        [self waitForExpectationsWithTimeout:10 handler:nil];
        CGRect bounds = table.frame;
        XCTAssertEqualWithAccuracy(CGRectGetMinY(clock.frame), CGRectGetMinY(bounds) + 8, 2);
        if (UIDevice.currentDevice.userInterfaceIdiom == UIUserInterfaceIdiomPad) {
            XCTAssertGreaterThanOrEqual(CGRectGetMinY(table.cells.firstMatch.frame), CGRectGetMaxY(clock.frame));
        }
        XCTAssertEqualWithAccuracy(CGRectGetMidX(spin.frame), CGRectGetMaxX(bounds) - 40, 2);
        XCTAssertEqualWithAccuracy(CGRectGetMidX(fuse.frame), CGRectGetMinX(bounds) + 40, 2);
        XCTAssertEqualWithAccuracy(CGRectGetMidY(spin.frame), CGRectGetMaxY(bounds) - 45, 2);
        XCTAssertEqualWithAccuracy(CGRectGetMidY(fuse.frame), CGRectGetMaxY(bounds) - 45, 2);
    };
    checkLayout(CGRectNull);
    if (UIDevice.currentDevice.userInterfaceIdiom == UIUserInterfaceIdiomPad) {
        XCUIDevice *device = XCUIDevice.sharedDevice;
        UIDeviceOrientation initial = device.orientation;
        @try {
            device.orientation = UIDeviceOrientationPortrait;
            checkLayout(CGRectNull);
            JobsKeepAsyncUIKitScreenshot(self, @"iPad-home-portrait");
            CGRect portrait = table.frame;
            device.orientation = UIDeviceOrientationLandscapeLeft;
            checkLayout(portrait);
            JobsKeepAsyncUIKitScreenshot(self, @"iPad-home-landscape");
            [app.buttons[@"jobs.coverage.open.sideMenu"] tap];
            XCUIElement *settings = app.cells[@"jobs.coverage.open.side.settings"];
            XCTAssertTrue([settings waitForExistenceWithTimeout:5]);
            XCTAssertEqualWithAccuracy(CGRectGetHeight(settings.frame), 64, 1);
            JobsKeepAsyncUIKitScreenshot(self, @"iPad-drawer");
        } @finally {
            device.orientation = initial;
        }
    }
#if TARGET_OS_SIMULATOR && __has_include(<XCUIAutomation/XCUIHinge.h>)
    XCUIHinge *hinge = XCUIDevice.sharedDevice.hinge;
    if (hinge) {
        CGFloat initialAngle = hinge.angle;
        @try {
            hinge.angle = 0;
            checkLayout(CGRectNull);
            CGRect folded = table.frame;
            hinge.angle = M_PI_2;
            checkLayout(CGRectNull);
            hinge.angle = M_PI;
            checkLayout(folded);
        } @finally {
            hinge.angle = initialAngle;
        }
    }
#endif
}

- (void)testProfileChoicesOpenFromEachRow {
    XCUIApplication *app = JobsLaunchDemoFromSearch(@"EditProfile", @"编辑个人资料");
    for (NSString *key in @[@"性别", @"情感"]) {
        XCUIElement *row = app.cells[[@"jobs.profile.row." stringByAppendingString:key]];
        XCTAssertTrue([row waitForExistenceWithTimeout:8]);
        if (UIDevice.currentDevice.userInterfaceIdiom == UIUserInterfaceIdiomPad) {
            XCTAssertEqualWithAccuracy(CGRectGetHeight(row.frame), 52, 1);
            XCTAssertLessThanOrEqual(CGRectGetWidth(row.frame), 761);
        }
        [row tap];
        XCUIElement *choice = app.buttons[@"不想透露"].firstMatch;
        XCTAssertTrue([choice waitForExistenceWithTimeout:5]);
        JobsKeepAsyncUIKitScreenshot(self, [@"profile-" stringByAppendingString:key]);
        [choice tap];
        XCTAssertTrue([choice waitForNonExistenceWithTimeout:5]);
        XCTAssertTrue(row.hittable);
    }
}

- (void)testHomeClockDragOpenHideAndRestore {
    XCUIApplication *app = XCUIApplication.alloc.init;
    app.launchArguments = @[@"--jobs-coverage-route", @"ViewController_1",
                            @"-com.BSports.JobsOCSplashEnabledUserDefaultsKey", @"NO",
                            @"-AppleLanguages", @"(zh-Hans)", @"-AppleLocale", @"zh_CN"];
    [app launch];
    XCUIElement *clock = app.buttons[@"jobs.coverage.root.time"];
    XCTAssertTrue([clock waitForExistenceWithTimeout:20]);
    CGRect initial = clock.frame;
    XCUICoordinate *start = [clock coordinateWithNormalizedOffset:CGVectorMake(0.5, 0.5)];
    XCUICoordinate *end = [app coordinateWithNormalizedOffset:CGVectorMake(0.8, 0.6)];
    [start pressForDuration:0.7 thenDragToCoordinate:end];
    XCTAssertTrue(clock.isHittable);
    XCTAssertGreaterThan(fabs(CGRectGetMidY(initial) - CGRectGetMidY(clock.frame)), 20);
    [clock tap];
    XCUIElement *title = app.staticTexts[@"jobs.worldClock.title"];
    XCTAssertTrue([title waitForExistenceWithTimeout:5]);
    XCTAssertEqualObjects(title.label, @"世界时钟");
    XCTAssertEqualWithAccuracy(CGRectGetMidX(title.frame), CGRectGetMidX(app.frame), 2);
    [app.buttons[@"jobs.worldClock.back"] tap];
    XCTAssertTrue([clock waitForExistenceWithTimeout:5]);
    [clock pressForDuration:0.7];
    XCTAssertTrue([clock waitForNonExistenceWithTimeout:3]);
    XCTAssertFalse(app.alerts.firstMatch.exists);
    XCTAssertFalse(title.exists);
    [app.buttons[@"jobs.coverage.open.functionMenu"] tap];
    [app.cells[@"jobs.coverage.open.function.2"] tap];
    XCUIElement *toggle = app.staticTexts[@"悬浮时间：关"];
    XCTAssertTrue([toggle waitForExistenceWithTimeout:5]);
    [toggle tap];
    XCTAssertTrue([app.staticTexts[@"悬浮时间：开"] waitForExistenceWithTimeout:5]);
    [app.navigationBars.firstMatch.buttons.firstMatch tap];
    XCTAssertTrue([clock waitForExistenceWithTimeout:5]);
}

- (void)testExample {
    XCUIApplication *app = [[XCUIApplication alloc] init];
    [app launch];
}

- (void)testLaunchPerformance {
    if (@available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 7.0, *)) {
        [self measureWithMetrics:@[[[XCTApplicationLaunchMetric alloc] init]] block:^{
            [[[XCUIApplication alloc] init] launch];
        }];
    }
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

- (void)testAsyncUIKitControlsOpenFromHomeSearch {
    XCUIApplication *app = JobsLaunchAsyncUIKitDemo();
    XCUIElement *controls = app.cells[@"jobs.asyncUIKit.controls"];
    XCTAssertTrue([controls waitForExistenceWithTimeout:8]);
    XCTAssertTrue(app.cells[@"jobs.asyncUIKit.moments"].exists);
    XCTAssertFalse(app.cells[@"jobs.mediaGrid.demo.uikit"].exists);
    XCTAssertFalse(app.cells[@"jobs.mediaGrid.demo.async"].exists);
    [controls tap];
    XCUIElement *catalog = app.tables[@"jobs.asyncUIKit.controlsPage"];
    XCTAssertTrue([catalog waitForExistenceWithTimeout:8]);
    NSPredicate *fallbackTitle = [NSPredicate predicateWithFormat:@"label BEGINSWITH %@", @"JobsAsyncUIKitControlsDemo"];
    XCTAssertFalse([app.staticTexts matchingPredicate:fallbackTitle].firstMatch.exists);
    JobsKeepAsyncUIKitScreenshot(self, @"JobsAsyncUIKit UIKit Catalog");

    XCUIElement *firstSection = catalog.buttons[@"jobs.asyncUIKit.controls.section.0"];
    XCUIElement *firstComponent = catalog.cells[@"jobs.asyncUIKit.controls.item.UIViewController"];
    XCUIElement *secondComponent = catalog.cells[@"jobs.asyncUIKit.controls.item.UIView"];
    XCTAssertTrue([firstSection waitForExistenceWithTimeout:5]);
    XCTAssertTrue(firstComponent.exists);
    [firstSection tap];
    XCTAssertTrue([firstComponent waitForNonExistenceWithTimeout:5]);
    XCTAssertTrue([secondComponent waitForExistenceWithTimeout:5]);
    [firstSection tap];
    XCTAssertTrue([firstComponent waitForExistenceWithTimeout:5]);

    NSArray<NSString *> *types = @[@"UIViewController", @"UINavigationController", @"UIScrollView",
                                   @"UITableView", @"UICollectionView"];
    NSDictionary<NSString *, XCUIElement *> *sampleViews = @{
        @"UIScrollView": app.scrollViews[@"jobs.asyncUIKit.controls.scroll.sample"],
        @"UITableView": app.tables[@"jobs.asyncUIKit.controls.table.sample"],
        @"UICollectionView": app.collectionViews[@"jobs.asyncUIKit.controls.collection.sample"],
    };
    for (NSString *type in types) {
        NSString *rowIdentifier = [@"jobs.asyncUIKit.controls.item." stringByAppendingString:type];
        XCUIElement *row = catalog.cells[rowIdentifier];
        XCTAssertTrue([row waitForExistenceWithTimeout:5], @"目录应有 %@ 的独立入口。", type);
        [row tap];

        NSString *exampleIdentifier = [@"jobs.asyncUIKit.controls.example." stringByAppendingString:type];
        XCUIElement *example = app.scrollViews[exampleIdentifier];
        XCTAssertTrue([example waitForExistenceWithTimeout:5], @"%@ 应打开自己的示例页。", type);
        XCUIElement *sample = sampleViews[type];
        if (sample) {
            XCTAssertTrue([sample waitForExistenceWithTimeout:5], @"%@ 应展示实际的 UIKit 控件。", type);
        }
        if ([type isEqualToString:@"UINavigationController"]) {
            XCUIElement *push = app.buttons[@"jobs.asyncUIKit.controls.navigation.push"];
            XCTAssertTrue([push waitForExistenceWithTimeout:5]);
            [push tap];
            XCTAssertTrue([app.staticTexts[@"Detail"].firstMatch waitForExistenceWithTimeout:5]);
        }
        if ([type isEqualToString:@"UITableView"]) {
            JobsKeepAsyncUIKitScreenshot(self, @"JobsAsyncUIKit UITableView Example");
        }

        XCUIElement *back = app.buttons[@"jobs.asyncUIKit.controls.back"];
        XCTAssertTrue([back waitForExistenceWithTimeout:5]);
        [back tap];
        XCTAssertTrue([catalog waitForExistenceWithTimeout:5]);
    }
    XCTAssertEqual(app.state, XCUIApplicationStateRunningForeground);
}

- (void)testAsyncUIKitCatalogueThemeSwitchesInPlace {
    XCUIApplication *app = JobsLaunchAsyncUIKitDemo();
    XCUIElement *entry = app.cells[@"jobs.asyncUIKit.controls"];
    XCTAssertTrue([entry waitForExistenceWithTimeout:8]);
    [entry tap];
    XCUIElement *catalogue = app.tables[@"jobs.asyncUIKit.controlsPage"];
    XCTAssertTrue([catalogue waitForExistenceWithTimeout:8]);
    XCUIElement *theme = app.buttons[@"JobsOCDemoActionMenuTrigger"].firstMatch;
    XCTAssertTrue([theme waitForExistenceWithTimeout:5]);

    for (NSString *mode in @[@"Dark", @"Light", @"System"]) {
        NSString *identifier = [NSString stringWithFormat:@"JobsOCDemoTheme%@Choice", mode];
        [theme tap];
        XCUIElement *choice = app.buttons[identifier];
        XCTAssertTrue([choice waitForExistenceWithTimeout:5]);
        [choice tap];
        XCTAssertTrue([choice waitForNonExistenceWithTimeout:5]);
        XCTAssertTrue(catalogue.exists);
        JobsKeepAsyncUIKitScreenshot(self, [NSString stringWithFormat:@"JobsAsyncUIKit Theme %@", mode]);
        [theme tap];
        XCTAssertTrue([choice waitForExistenceWithTimeout:5]);
        XCTAssertTrue(choice.selected);
        [choice tap];
    }
}

- (void)testAsyncUIKitMomentsOpenAndScroll {
    XCUIApplication *app = JobsLaunchAsyncUIKitDemo();
    XCUIElement *moments = app.cells[@"jobs.asyncUIKit.moments"];
    XCTAssertTrue([moments waitForExistenceWithTimeout:8]);
    [moments tap];
    XCUIElement *feed = app.tables[@"jobs.asyncUIKit.momentsPage"];
    XCTAssertTrue([feed waitForExistenceWithTimeout:8]);
    XCTAssertTrue([feed.cells.firstMatch waitForExistenceWithTimeout:5]);
    XCUIElement *body = [feed descendantsMatchingType:XCUIElementTypeAny][@"jobs.asyncUIKit.moments.body.1"].firstMatch;
    XCTAssertTrue([body waitForExistenceWithTimeout:5]);
    XCTAssertTrue([body.label hasSuffix:@"…显示"]);
    XCTAssertFalse(app.buttons[@"全文"].exists);
    XCTAssertTrue([feed.staticTexts[@"10:09"] waitForExistenceWithTimeout:5]);
    NSString *moreIdentifier = @"jobs.asyncUIKit.moments.more.1";
    XCUIElement *more = app.buttons[moreIdentifier].firstMatch;
    XCTAssertTrue([more waitForExistenceWithTimeout:5]);
    CGRect moreFrame = CGRectNull;
    for (NSUInteger attempt = 0; attempt < 3; attempt++) {
        moreFrame = JobsAsyncUIKitSnapshotFrame([app snapshotWithError:nil], moreIdentifier);
        if (!CGRectIsNull(moreFrame) && CGRectContainsRect(feed.frame, moreFrame)) {
            break;
        }
        if (attempt < 2) {
            XCUICoordinate *from = [feed coordinateWithNormalizedOffset:CGVectorMake(0.85, 0.77)];
            XCUICoordinate *to = [feed coordinateWithNormalizedOffset:CGVectorMake(0.85, 0.59)];
            [from pressForDuration:0.05 thenDragToCoordinate:to withVelocity:XCUIGestureVelocitySlow thenHoldForDuration:0];
        }
    }
    XCTAssertFalse(CGRectIsNull(moreFrame));
    XCTAssertTrue(CGRectContainsRect(feed.frame, moreFrame));
    JobsKeepAsyncUIKitScreenshot(self, @"JobsAsyncUIKit Moments");
    id previousValue = more.value;
    XCTAssertEqualObjects(previousValue, @"点赞 2");
    CGRect appFrame = app.frame;
    CGVector offset = CGVectorMake(CGRectGetMidX(moreFrame) - CGRectGetMinX(appFrame),
                                   CGRectGetMidY(moreFrame) - CGRectGetMinY(appFrame));
    XCUICoordinate *origin = [app coordinateWithNormalizedOffset:CGVectorMake(0, 0)];
    XCUICoordinate *moreCenter = [origin coordinateWithOffset:offset];
    [moreCenter tap];
    XCUIElementQuery *actions = [app descendantsMatchingType:XCUIElementTypeAny];
    XCUIElement *likeAction = [actions matchingPredicate:[NSPredicate predicateWithFormat:@"label == %@", @"点赞 2"]].firstMatch;
    XCTAssertTrue([likeAction waitForExistenceWithTimeout:5]);
    XCUIElement *parallelComment = app.buttons[@"jobs.asyncUIKit.moments.action.comment"];
    XCTAssertTrue(parallelComment.exists);
    XCTAssertLessThan(CGRectGetMidX(likeAction.frame), CGRectGetMidX(parallelComment.frame));
    XCTAssertEqualWithAccuracy(CGRectGetMidY(likeAction.frame), CGRectGetMidY(parallelComment.frame), 2);
    JobsKeepAsyncUIKitScreenshot(self, @"JobsAsyncUIKit Moments Actions");
    [likeAction tap];
    NSPredicate *selectionChanged = [NSPredicate predicateWithFormat:@"value == %@", @"取消 3"];
    XCTNSPredicateExpectation *updated = [[XCTNSPredicateExpectation alloc] initWithPredicate:selectionChanged
                                                                                       object:more];
    XCTAssertEqual([XCTWaiter waitForExpectations:@[updated] timeout:5], XCTWaiterResultCompleted);
    [moreCenter tap];
    XCUIElement *commentAction = [actions matchingPredicate:[NSPredicate predicateWithFormat:@"label == %@", @"评论"]].firstMatch;
    XCTAssertTrue([commentAction waitForExistenceWithTimeout:5]);
    [commentAction tap];
    XCUIElement *input = app.textFields[@"jobs.asyncUIKit.moments.composer.input"];
    XCTAssertTrue([input waitForExistenceWithTimeout:5]);
    XCTAssertTrue([app.keyboards.firstMatch waitForExistenceWithTimeout:5]);
    [input typeText:@"Jobs comment"];
    [app.buttons[@"jobs.asyncUIKit.moments.composer.send"] tap];
    XCTAssertTrue([input waitForNonExistenceWithTimeout:5]);
    [feed swipeUp];
    [feed swipeDown];
    XCTAssertEqual(app.state, XCUIApplicationStateRunningForeground);
}

- (void)testAsyncUIKitMomentsActionMenuDismissesAndSwitchesPosts {
    XCUIApplication *app = JobsLaunchAsyncUIKitDemo();
    XCUIElement *moments = app.cells[@"jobs.asyncUIKit.moments"];
    XCTAssertTrue([moments waitForExistenceWithTimeout:8]);
    [moments tap];

    XCUIElement *feed = app.tables[@"jobs.asyncUIKit.momentsPage"];
    XCTAssertTrue([feed waitForExistenceWithTimeout:8]);
    NSString *firstID = @"jobs.asyncUIKit.moments.more.1";
    NSString *secondID = @"jobs.asyncUIKit.moments.more.2";
    XCTAssertTrue([app.buttons[firstID] waitForExistenceWithTimeout:5]);
    XCUICoordinate *blank = [feed coordinateWithNormalizedOffset:CGVectorMake(0.05, 0.75)];
    XCUICoordinate *bottom = [feed coordinateWithNormalizedOffset:CGVectorMake(0.15, 0.78)];
    XCUICoordinate *top = [feed coordinateWithNormalizedOffset:CGVectorMake(0.15, 0.56)];
    CGRect firstFrame = CGRectNull;
    CGRect secondFrame = CGRectNull;
    for (NSUInteger attempt = 0; attempt < 4; attempt++) {
        id<XCUIElementSnapshot> snapshot = [app snapshotWithError:nil];
        firstFrame = JobsAsyncUIKitSnapshotFrame(snapshot, firstID);
        secondFrame = JobsAsyncUIKitSnapshotFrame(snapshot, secondID);
        if (CGRectContainsRect(feed.frame, firstFrame) && CGRectContainsRect(feed.frame, secondFrame)) {
            break;
        }
        [bottom pressForDuration:0.05 thenDragToCoordinate:top withVelocity:XCUIGestureVelocitySlow thenHoldForDuration:0];
    }
    XCTAssertTrue(CGRectContainsRect(feed.frame, firstFrame));
    XCTAssertTrue(CGRectContainsRect(feed.frame, secondFrame));

    CGRect appFrame = app.frame;
    XCUICoordinate *origin = [app coordinateWithNormalizedOffset:CGVectorMake(0, 0)];
    XCUICoordinate *first = [origin coordinateWithOffset:CGVectorMake(
        CGRectGetMidX(firstFrame) - CGRectGetMinX(appFrame), CGRectGetMidY(firstFrame) - CGRectGetMinY(appFrame))];
    XCUICoordinate *second = [origin coordinateWithOffset:CGVectorMake(
        CGRectGetMidX(secondFrame) - CGRectGetMinX(appFrame), CGRectGetMidY(secondFrame) - CGRectGetMinY(appFrame))];
    XCUIElement *firstLike = [app.buttons matchingPredicate:[NSPredicate predicateWithFormat:@"label == %@", @"点赞 2"]].firstMatch;
    XCUIElement *secondLike = [app.buttons matchingPredicate:[NSPredicate predicateWithFormat:@"label == %@", @"点赞"]].firstMatch;

    [first tap];
    XCTAssertTrue([firstLike waitForExistenceWithTimeout:5]);
    [blank tap];
    XCTAssertTrue([firstLike waitForNonExistenceWithTimeout:5]);
    [first tap];
    XCTAssertTrue([firstLike waitForExistenceWithTimeout:5]);
    [second tap];
    XCTAssertTrue([firstLike waitForNonExistenceWithTimeout:5]);
    XCTAssertTrue([secondLike waitForExistenceWithTimeout:5]);
    [bottom pressForDuration:0.05 thenDragToCoordinate:top withVelocity:XCUIGestureVelocitySlow thenHoldForDuration:0];
    XCTAssertTrue([secondLike waitForNonExistenceWithTimeout:5]);

    XCTAssertTrue(app.buttons[secondID].isHittable);
    [app.buttons[secondID] tap];
    XCTAssertTrue([secondLike waitForExistenceWithTimeout:5]);
    [top pressForDuration:0.05 thenDragToCoordinate:bottom withVelocity:XCUIGestureVelocitySlow thenHoldForDuration:0];
    XCTAssertTrue([secondLike waitForNonExistenceWithTimeout:5]);
}

- (void)testAsyncUIKitMomentsPreviewsBundledPhoto {
    XCUIApplication *app = JobsLaunchAsyncUIKitDemo();
    XCUIElement *moments = app.cells[@"jobs.asyncUIKit.moments"];
    XCTAssertTrue([moments waitForExistenceWithTimeout:8]);
    [moments tap];

    XCUIElement *feed = app.tables[@"jobs.asyncUIKit.momentsPage"];
    XCTAssertTrue([feed waitForExistenceWithTimeout:8]);
    NSString *photoIdentifier = @"jobs.asyncUIKit.moments.media.1.0";
    XCTAssertTrue([app.buttons[photoIdentifier].firstMatch waitForExistenceWithTimeout:5]);
    CGRect photoFrame = JobsAsyncUIKitSnapshotFrame([app snapshotWithError:nil], photoIdentifier);
    XCTAssertFalse(CGRectIsNull(photoFrame));
    XCTAssertTrue(CGRectContainsRect(feed.frame, photoFrame));

    CGRect appFrame = app.frame;
    CGVector offset = CGVectorMake(CGRectGetMidX(photoFrame) - CGRectGetMinX(appFrame),
                                   CGRectGetMidY(photoFrame) - CGRectGetMinY(appFrame));
    XCUICoordinate *origin = [app coordinateWithNormalizedOffset:CGVectorMake(0, 0)];
    [[origin coordinateWithOffset:offset] tap];

    XCUIElementQuery *previewElements = [app descendantsMatchingType:XCUIElementTypeAny];
    XCUIElement *preview = previewElements[@"jobs.asyncUIKit.moments.preview"].firstMatch;
    XCTAssertTrue([preview waitForExistenceWithTimeout:8], @"媒体预览应显示随包原图。");
    JobsKeepAsyncUIKitScreenshot(self, @"JobsAsyncUIKit Bundled Photo");
    NSPredicate *sourceSize = [NSPredicate predicateWithFormat:@"value == %@", @"560×560"];
    XCTNSPredicateExpectation *originalSize = [[XCTNSPredicateExpectation alloc] initWithPredicate:sourceSize object:preview];
    XCTAssertEqual([XCTWaiter waitForExpectations:@[originalSize] timeout:5], XCTWaiterResultCompleted);
    XCUIElement *pager = app.scrollViews[@"jobs.mediaGrid.pager"];
    XCTAssertTrue([pager waitForExistenceWithTimeout:5]);
    [pager swipeLeft];
    XCUIElement *mute = app.buttons[@"jobs.mediaGrid.mute"];
    XCTAssertTrue([mute waitForExistenceWithTimeout:5], @"滑到第二个资源后，统一浏览器应显示视频音量按钮。");
    [pager swipeDown];
    XCTAssertTrue([preview waitForNonExistenceWithTimeout:5]);
    XCTAssertTrue(feed.exists);
    XCTAssertEqual(app.state, XCUIApplicationStateRunningForeground);
}


- (void)testPostDraftUsesSharedMediaSourceSheet {
    XCUIApplication *app = JobsLaunchDemoFromSearch(@"图文草稿编辑", @"图文草稿编辑");
    XCUIElement *grid = app.collectionViews[@"jobs.post.media"];
    XCTAssertTrue([grid waitForExistenceWithTimeout:8]);
    [grid.cells.firstMatch tap];

    XCUIElement *camera = app.buttons[@"jobs.mediaSource.camera"];
    XCUIElement *library = app.buttons[@"jobs.mediaSource.library"];
    XCUIElement *cancel = app.buttons[@"jobs.mediaSource.cancel"];
    XCTAssertTrue([camera waitForExistenceWithTimeout:5]);
    XCTAssertEqualObjects(camera.label, @"📷 拍摄");
    XCTAssertEqualObjects(camera.value, @"照片或视频");
    XCTAssertEqualObjects(library.label, @"从手机相册选择");
    XCTAssertEqualObjects(cancel.label, @"取消");
    XCTAssertEqualWithAccuracy(CGRectGetWidth(camera.frame), CGRectGetWidth(app.frame), 1);
    XCTAssertLessThan(CGRectGetMidY(camera.frame), CGRectGetMidY(library.frame));
    XCTAssertEqualWithAccuracy(CGRectGetMinY(cancel.frame) - CGRectGetMaxY(library.frame), 8, 1);
    JobsKeepAsyncUIKitScreenshot(self, @"图文草稿编辑共用资源来源面板");

    [cancel tap];
    XCTAssertTrue([cancel waitForNonExistenceWithTimeout:5]);
    [grid.cells.firstMatch tap];
    XCTAssertTrue([camera waitForExistenceWithTimeout:5]);
    [[app coordinateWithNormalizedOffset:CGVectorMake(0.5, 0.25)] tap];
    XCTAssertTrue([cancel waitForNonExistenceWithTimeout:5]);
}

- (void)testMediaGridUIKitCompactsAfterDragDeletion {
    XCUIApplication *app = JobsLaunchMediaGridDemo();
    XCUIElement *entry = app.cells[@"jobs.mediaGrid.demo.uikit"];
    XCTAssertTrue([entry waitForExistenceWithTimeout:8]);
    XCUIElement *gridList = app.tables[@"jobs.mediaGrid.demo.menu"];
    XCTAssertTrue([gridList waitForExistenceWithTimeout:5]);
    XCTAssertEqual(gridList.cells.count, 2);
    [entry tap];

    XCUIElement *mode = app.switches[@"jobs.mediaGrid.demo.editing"];
    XCTAssertTrue([mode waitForExistenceWithTimeout:8]);
    [mode tap];
    XCUIElement *add = app.buttons[@"jobs.mediaGrid.tile.add"];
    XCTAssertTrue([add waitForExistenceWithTimeout:5]);
    [add tap];
    XCUIElement *cancel = app.buttons[@"jobs.mediaSource.cancel"];
    XCTAssertTrue([cancel waitForExistenceWithTimeout:5]);
    XCTAssertTrue(app.buttons[@"jobs.mediaSource.library"].exists);
    XCTAssertEqualObjects(app.buttons[@"jobs.mediaSource.camera"].label, @"📷 拍摄");
    XCTAssertEqualObjects(app.buttons[@"jobs.mediaSource.camera"].value, @"照片或视频");
    [cancel tap];
    XCTAssertTrue([cancel waitForNonExistenceWithTimeout:5]);

    XCUIElement *first = app.buttons[@"jobs.mediaGrid.tile.0"];
    XCUIElement *second = app.buttons[@"jobs.mediaGrid.tile.1"];
    XCTAssertTrue([first waitForExistenceWithTimeout:5]);
    [first pressForDuration:0.75];
    XCUIElement *editPreview = app.scrollViews[@"jobs.mediaGrid.pager"];
    XCTAssertTrue([editPreview waitForExistenceWithTimeout:8]);
    [editPreview swipeDown];
    XCTAssertTrue([editPreview waitForNonExistenceWithTimeout:5]);
    CGRect lastResourceSlot = app.buttons[@"jobs.mediaGrid.tile.3"].frame;
    XCUICoordinate *firstCoordinate = [first coordinateWithNormalizedOffset:CGVectorMake(0.5, 0.5)];
    XCUICoordinate *secondCoordinate = [second coordinateWithNormalizedOffset:CGVectorMake(0.5, 0.5)];
    [firstCoordinate pressForDuration:0.7 thenDragToCoordinate:secondCoordinate];
    XCTAssertTrue([first.label containsString:@"视频"]);
    XCUICoordinate *bin = [app coordinateWithNormalizedOffset:CGVectorMake(0.5, 0.92)];
    [firstCoordinate pressForDuration:0.7 thenDragToCoordinate:bin];
    NSPredicate *compacted = [NSPredicate predicateWithBlock:^BOOL(XCUIElement *tile, NSDictionary *bindings) {
        if (!tile.exists) {
            return NO;
        }
        CGRect frame = tile.frame;
        return fabs(CGRectGetMidX(frame) - CGRectGetMidX(lastResourceSlot)) <= 2 &&
               fabs(CGRectGetMidY(frame) - CGRectGetMidY(lastResourceSlot)) <= 2;
    }];
    XCTNSPredicateExpectation *trailingAdd = [[XCTNSPredicateExpectation alloc] initWithPredicate:compacted object:add];
    XCTAssertEqual([XCTWaiter waitForExpectations:@[trailingAdd] timeout:5], XCTWaiterResultCompleted);
    XCTAssertFalse(app.buttons[@"jobs.mediaGrid.tile.3"].exists);
}

- (void)testMediaGridAsyncPaginatesPhotoAndVideoInOnePreview {
    XCUIApplication *app = JobsLaunchMediaGridDemo();
    XCUIElement *entry = app.cells[@"jobs.mediaGrid.demo.async"];
    XCTAssertTrue([entry waitForExistenceWithTimeout:8]);
    [entry tap];

    XCUIElement *first = app.buttons[@"jobs.mediaGrid.tile.0"];
    XCTAssertTrue([first waitForExistenceWithTimeout:8]);
    [first pressForDuration:0.75];

    XCUIElement *pager = app.scrollViews[@"jobs.mediaGrid.pager"];
    XCTAssertTrue([pager waitForExistenceWithTimeout:8]);
    XCUIElementQuery *elements = [app descendantsMatchingType:XCUIElementTypeAny];
    XCUIElement *indicator = elements[@"jobs.mediaGrid.pageIndicator"].firstMatch;
    XCTAssertTrue([indicator waitForExistenceWithTimeout:5]);
    XCTAssertEqualObjects(indicator.value, @"1 / 4");
    [pager swipeLeft];
    XCUIElement *mute = app.buttons[@"jobs.mediaGrid.mute"];
    XCTAssertTrue([mute waitForExistenceWithTimeout:5]);
    XCTAssertEqualObjects(indicator.value, @"2 / 4");
    XCTAssertEqualObjects(mute.label, @"开启声音");
    [mute tap];
    XCTAssertEqualObjects(mute.label, @"关闭声音");
    [pager swipeUp];
    XCTAssertTrue([pager waitForNonExistenceWithTimeout:5]);
    XCTAssertTrue(first.exists);
}

@end
