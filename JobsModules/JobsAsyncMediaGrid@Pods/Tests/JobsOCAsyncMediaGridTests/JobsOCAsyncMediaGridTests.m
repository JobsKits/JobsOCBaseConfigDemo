//
//  JobsOCAsyncMediaGridTests.m
//  JobsAsyncMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#if __has_include(<JobsAsyncMediaGrid/JobsAsyncMediaGrid.h>)
#import <JobsAsyncMediaGrid/JobsAsyncMediaGrid.h>
#else
#import "JobsAsyncMediaGrid.h"
#endif
#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif
#import <XCTest/XCTest.h>

@interface JobsOCAsyncMediaGridTests : XCTestCase
@end

@implementation JobsOCAsyncMediaGridTests

- (void)testStaticThumbnailUsesTheAsyncRendererAndClearsReusedSource {
    JobsOCAsyncMediaGridView *grid = [[JobsOCAsyncMediaGridView alloc] initWithFrame:CGRectZero];
    UIView *thumbnail = [grid makeStaticThumbnailView];
    XCTAssertTrue([thumbnail isKindOfClass:JobsAsyncUIKitImageView.class]);
    JobsAsyncUIKitImageView *imageView = (JobsAsyncUIKitImageView *)thumbnail;
    NSURL *URL = [NSURL fileURLWithPath:@"/sample.jpg"];
    [grid configureStaticThumbnail:thumbnail withItem:[JobsOCMediaItem imageAtURL:URL kind:JobsOCMediaKindImage]];
    XCTAssertEqualObjects(imageView.imageURL, URL);
    [grid configureStaticThumbnail:thumbnail withItem:nil];
    XCTAssertNil(imageView.imageURL);
    XCTAssertNil(imageView.imageData);
}

@end
