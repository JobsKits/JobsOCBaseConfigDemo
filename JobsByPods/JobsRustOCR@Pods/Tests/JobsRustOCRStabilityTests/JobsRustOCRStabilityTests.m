//
//  JobsRustOCRStabilityTests.m
//  JobsRustOCR
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsRustOCRStabilityTests.h"

@implementation JobsRustOCRStabilityTests

- (void)testInvalidImageDataReturnsSameErrorOnMainThread {
    NSData *invalidImage = [@"not an encoded image" dataUsingEncoding:NSUTF8StringEncoding];
    XCTAssertNil([JobsRustOCR imageFromData:invalidImage]);
    XCTestExpectation *completion = [self expectationWithDescription:@"OCR reports invalid image"];
    [JobsRustOCR recognizeImageData:invalidImage completion:^(NSDictionary *result, NSError *error) {
        XCTAssertTrue(NSThread.isMainThread);
        XCTAssertNil(result);
        XCTAssertEqualObjects(error.domain, JobsRustOCRErrorDomain);
        XCTAssertNotEqual(error.code, 0);
        [completion fulfill];
    }];
    [self waitForExpectationsWithTimeout:3 handler:nil];
}

@end
