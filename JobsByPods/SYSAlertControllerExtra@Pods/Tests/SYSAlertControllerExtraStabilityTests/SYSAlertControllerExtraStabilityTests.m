//
//  SYSAlertControllerExtraStabilityTests.m
//  SYSAlertControllerExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "SYSAlertControllerExtraStabilityTests.h"

@implementation SYSAlertControllerExtraStabilityTests

- (void)testLoginAlertRequiresBothFieldsBeforeEnablingConfirmation {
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
