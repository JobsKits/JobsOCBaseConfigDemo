//
//  BRPickerViewExtraStabilityTests.m
//  BRPickerViewExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "BRPickerViewExtraStabilityTests.h"

@implementation BRPickerViewExtraStabilityTests

- (void)testPickerAppearanceWritesBothColorProperties {
    BRPickerStyle *style = [BRPickerStyle new];
    XCTAssertEqual(style.bySeparatorColor(UIColor.redColor).byPickerColor(UIColor.whiteColor), style);
    XCTAssertEqualObjects(style.separatorColor, UIColor.redColor);
    XCTAssertEqualObjects(style.pickerColor, UIColor.whiteColor);
}

@end
