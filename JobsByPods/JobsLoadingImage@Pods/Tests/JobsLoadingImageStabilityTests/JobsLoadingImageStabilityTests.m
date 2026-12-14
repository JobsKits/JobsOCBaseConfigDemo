//
//  JobsLoadingImageStabilityTests.m
//  JobsLoadingImage
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsLoadingImage/JobsLoadingImageHeader.h>

@interface JobsLoadingImageStabilityTests : XCTestCase
@end

@implementation JobsLoadingImageStabilityTests

- (void)testAppendsExplicitSuffixAndHandlesBlankInput{
    XCTAssertEqualObjects(JobsAppendExtensionIfNeeded(@"avatar", @"png"), @"avatar.png");
    XCTAssertEqualObjects(JobsAppendExtensionIfNeeded(@"avatar.jpeg", nil), @"avatar.jpeg");
    XCTAssertEqualObjects(JobsAppendExtensionIfNeeded(@" \n", @"png"), @"");
    XCTAssertFalse(JobsObjectIsValue(NSNull.null));
    XCTAssertFalse(JobsObjectIsValue(@""));
    XCTAssertTrue(JobsObjectIsValue(@0));
}

@end
