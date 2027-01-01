//
//  MGSwipeTableCellExtraStabilityTests.m
//  MGSwipeTableCellExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "MGSwipeTableCellExtraStabilityTests.h"

@implementation MGSwipeTableCellExtraStabilityTests

- (void)testMultipleSwipeConfigurationCanBeCleared {
    MGSwipeTableCell *cell = [[MGSwipeTableCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    XCTAssertEqual(cell.byAllowsMultipleSwipe(YES), cell);
    XCTAssertTrue(cell.allowsMultipleSwipe);
    XCTAssertEqual(cell.byAllowsMultipleSwipe(NO), cell);
    XCTAssertFalse(cell.allowsMultipleSwipe);
}

@end
