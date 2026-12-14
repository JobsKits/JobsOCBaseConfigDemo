//
//  ZMJCellExtraStabilityTests.m
//  ZMJCellExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "ZMJCellExtraStabilityTests.h"

@implementation ZMJCellExtraStabilityTests

- (void)testCellAppearanceAssociationsArePerInstance {
    ZMJCell *first = [[ZMJCell alloc] initWithFrame:CGRectZero];
    ZMJCell *second = [[ZMJCell alloc] initWithFrame:CGRectZero];
    first.color = UIColor.redColor;
    XCTAssertEqualObjects(first.color, UIColor.redColor);
    XCTAssertNotEqualObjects(second.color, first.color);
}

@end
