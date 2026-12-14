//
//  RACExtraStabilityTests.m
//  RACExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "RACExtraStabilityTests.h"

@implementation RACExtraStabilityTests

- (void)testKeyPathMacroEmitsOnlyThePropertyPath {
    NSString *value = @"Jobs";
    XCTAssertEqualObjects(@keypath(value.lowercaseString.length), @"lowercaseString.length");
    XCTAssertEqualObjects(@keypath(value, length), @"length");
}

@end
