//
//  LMJDropdownMenuExtraStabilityTests.m
//  LMJDropdownMenuExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "LMJDropdownMenuExtraStabilityTests.h"

@implementation LMJDropdownMenuExtraStabilityTests

- (void)testMainButtonAccessorReturnsTheSameLiveControl {
    LMJDropdownMenu *menu = [[LMJDropdownMenu alloc] initWithFrame:CGRectMake(0, 0, 180, 44)];
    UIButton *mainButton = menu.great();
    XCTAssertTrue([mainButton isKindOfClass:UIButton.class]);
    XCTAssertTrue([mainButton isDescendantOfView:menu]);
    XCTAssertEqual(menu.great(), mainButton);
}

@end
