//
//  SZTextViewExtraStabilityTests.m
//  SZTextViewExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "SZTextViewExtraStabilityTests.h"

@implementation SZTextViewExtraStabilityTests

- (void)testTextAndAppearanceChainReturnTheSameTextView {
    SZTextView *view = [[SZTextView alloc] initWithFrame:CGRectZero];
    XCTAssertEqual(view.byText(@"draft").byTextCor(UIColor.redColor), view);
    XCTAssertEqualObjects(view.text, @"draft");
    XCTAssertEqualObjects(view.textColor, UIColor.redColor);
}

@end
