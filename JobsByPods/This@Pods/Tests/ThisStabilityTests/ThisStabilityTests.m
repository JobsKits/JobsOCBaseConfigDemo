//
//  ThisStabilityTests.m
//  This
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "ThisStabilityTests.h"

@implementation ThisStabilityTests

- (void)testReplacementRootRetainsNSObjectIdentitySemantics {
    This *first = [This new];
    This *second = [This new];
    XCTAssertTrue([first isKindOfClass:NSObject.class]);
    XCTAssertTrue([first isMemberOfClass:This.class]);
    XCTAssertEqualObjects(first, first);
    XCTAssertNotEqualObjects(first, second);
}

@end
