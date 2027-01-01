//
//  JXCategoryViewExtraStabilityTests.m
//  JXCategoryViewExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JXCategoryViewExtraStabilityTests.h"

@implementation JXCategoryViewExtraStabilityTests

- (void)testTitleStyleSettersPreserveBothColorStates {
    JXCategoryTitleView *view = [JXCategoryTitleView new];
    XCTAssertEqual(view.byTitleColor(UIColor.darkGrayColor).byTitleSelectedColor(UIColor.blueColor), view);
    XCTAssertEqualObjects(view.titleColor, UIColor.darkGrayColor);
    XCTAssertEqualObjects(view.titleSelectedColor, UIColor.blueColor);
}

@end
