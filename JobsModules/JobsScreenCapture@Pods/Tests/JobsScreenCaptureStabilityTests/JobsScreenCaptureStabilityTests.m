//
//  JobsScreenCaptureStabilityTests.m
//  JobsScreenCapture
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsScreenCapture/JobsScreenCapture.h>

@interface JobsScreenCaptureStabilityTests : XCTestCase
@end

@implementation JobsScreenCaptureStabilityTests

- (void)testRejectsEmptyBoundsAndCapturesNonemptyBoundsAtTheSameSize{
    JobsScreenshotCapturer *capturer = [JobsScreenshotCapturer new];
    UIView *view = [[UIView alloc] initWithFrame:CGRectZero];
    XCTAssertNil([capturer captureView:view afterScreenUpdates:NO]);
    UIWindow *window = nil;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if ([scene isKindOfClass:UIWindowScene.class]) {
            window = ((UIWindowScene *)scene).windows.firstObject;
            if (window) {
                break;
            }
        }
    }
    XCTAssertNotNil(window.rootViewController.view);
    view.frame = CGRectMake(0, 0, 28, 16);
    view.backgroundColor = UIColor.redColor;
    [window.rootViewController.view addSubview:view];
    UIImage *image = [capturer captureView:view afterScreenUpdates:YES];
    [view removeFromSuperview];
    XCTAssertNotNil(image);
    XCTAssertTrue(CGSizeEqualToSize(image.size, view.bounds.size));
}

@end
