//
//  JobsBlockStabilityTests.m
//  JobsBlock
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsBlockStabilityTests.h"

@implementation JobsBlockStabilityTests

- (void)testStoredCallbacksAreIndependentAndCanBeCleared {
    NSObject *first = [NSObject new];
    NSObject *second = [NSObject new];
    __block NSString *received;
    first.stringBlock = ^(NSString *value) {
        received = value;
    };
    XCTAssertNil(second.stringBlock);
    first.stringBlock(@"first");
    XCTAssertEqualObjects(received, @"first");
    first.stringBlock = nil;
    XCTAssertNil(first.stringBlock);
}

@end
