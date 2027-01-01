//
//  SYSAlertControllerExtraStabilityTests.m
//  SYSAlertControllerExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "SYSAlertControllerExtraStabilityTests.h"

@implementation SYSAlertControllerExtraStabilityTests

- (UIViewController *)activePresenter {
    UIViewController *presenter = nil;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if ([scene isKindOfClass:UIWindowScene.class]) {
            presenter = ((UIWindowScene *)scene).keyWindow.rootViewController;
            if (presenter) {
                break;
            }
        }
    }
    XCTAssertNotNil(presenter);
    return presenter;
}

- (void)testActionSheetFollowsSenderAndFallsBackAfterRemoval {
    UIViewController *presenter = self.activePresenter;
    if (!presenter) return;
    BOOL pad = presenter.traitCollection.userInterfaceIdiom == UIUserInterfaceIdiomPad;
    UIControl *sender = [[UIControl alloc] initWithFrame:CGRectMake(48, 80, 88, 44)];
    [presenter.view addSubview:sender];
    SYSAlertControllerConfig *config = SYSAlertControllerConfig.new;
    config.targetVC = presenter;
    config.sender = sender;
    config.animated = NO;
    config.btnTitleArr = @[@"完成"];
    config.alertBtnActionArr = @[@""];

    for (NSNumber *attached in @[@YES, @NO]) {
        if (!attached.boolValue) {
            [sender removeFromSuperview];
        }
        XCTestExpectation *shown = [self expectationWithDescription:@"操作菜单已显示"];
        [NSObject showSYSActionSheetConfig:config
                              alertVCBlock:nil
                           completionBlock:^{
            [shown fulfill];
        }];
        [self waitForExpectations:@[shown] timeout:5];
        UIViewController *sheet = presenter.presentedViewController;
        XCTAssertTrue([sheet isKindOfClass:UIAlertController.class]);
        if (pad) {
            UIPopoverPresentationController *popover = sheet.popoverPresentationController;
            XCTAssertNotNil(popover);
            if (attached.boolValue) {
                XCTAssertEqual(popover.sourceView, sender);
                XCTAssertTrue(CGRectEqualToRect(popover.sourceRect, sender.bounds));
            } else {
                XCTAssertEqual(popover.sourceView, presenter.view);
                XCTAssertTrue(CGRectContainsPoint(presenter.view.bounds, popover.sourceRect.origin));
                XCTAssertEqual(popover.permittedArrowDirections, 0u);
            }
        }
        XCTestExpectation *closed = [self expectationWithDescription:@"操作菜单已收起"];
        [presenter dismissViewControllerAnimated:NO completion:^{
            [closed fulfill];
        }];
        [self waitForExpectations:@[closed] timeout:5];
    }
}

- (void)testLoginAlertRequiresBothFieldsBeforeEnablingConfirmation {
    UIViewController *presenter = self.activePresenter;
    if (!presenter) {
        return;
    }

    NSObject.showLoginAlertViewWithTargetVC(presenter);
    UIAlertController *alert = (UIAlertController *)presenter.presentedViewController;
    XCTAssertTrue([alert isKindOfClass:UIAlertController.class]);
    XCTAssertEqual(alert.textFields.count, 2u);
    XCTAssertTrue(alert.textFields.lastObject.isSecureTextEntry);

    UIAlertAction *confirmation = alert.actions.lastObject;
    XCTAssertFalse(confirmation.enabled);
    UITextField *name = alert.textFields.firstObject;
    UITextField *password = alert.textFields.lastObject;
    name.text = @"Tester";
    [name sendActionsForControlEvents:UIControlEventEditingChanged];
    XCTAssertFalse(confirmation.enabled);
    password.text = @"test-value";
    [password sendActionsForControlEvents:UIControlEventEditingChanged];
    XCTAssertTrue(confirmation.enabled);
    [presenter dismissViewControllerAnimated:NO completion:nil];
}

@end
