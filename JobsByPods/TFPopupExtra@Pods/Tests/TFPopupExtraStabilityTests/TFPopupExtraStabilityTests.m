//
//  TFPopupExtraStabilityTests.m
//  TFPopupExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "TFPopupExtraStabilityTests.h"

@implementation TFPopupExtraStabilityTests

- (void)testSlidePopupKeepsCallerSuppliedSize {
    CGSize size = CGSizeMake(270, 134);
    TFPopupParam *parameters = makeSlidePopupParameterByViewSize(size);
    XCTAssertTrue(CGSizeEqualToSize(parameters.popupSize, size));
    XCTAssertEqual(parameters.byDragEnable(YES).byDuration(0.51), parameters);
    XCTAssertTrue(parameters.dragEnable);
    XCTAssertEqualWithAccuracy(parameters.duration, 0.51, 0.01);
}

@end
