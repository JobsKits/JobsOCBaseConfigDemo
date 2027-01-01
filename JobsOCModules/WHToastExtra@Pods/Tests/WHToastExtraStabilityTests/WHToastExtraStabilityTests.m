//
//  WHToastExtraStabilityTests.m
//  WHToastExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "WHToastExtraStabilityTests.h"

@implementation WHToastExtraStabilityTests

- (void)testClassAndObjectExposeToastCallbacks {
    NSObject *receiver = [NSObject new];
    XCTAssertNotNil(NSObject.jobsToastMsg);
    XCTAssertNotNil(NSObject.jobsToastLoadingMsg);
    XCTAssertNotNil(receiver.jobsToastSuccessMsg);
    XCTAssertNotNil(receiver.jobsToastErrMsg);
    XCTAssertNotNil(receiver.jobsToastHide);
}

- (void)testLoadingGIFIsBundledWithTheTestHost {
    NSURL *gif = [[NSBundle bundleForClass:self.class] URLForResource:@"toastLoading" withExtension:@"gif"];
    if (!gif) {
        gif = [NSBundle.mainBundle URLForResource:@"toastLoading" withExtension:@"gif"];
    }
    XCTAssertNotNil(gif);
    if (!gif) {
        return;
    }
    NSData *data = [NSData dataWithContentsOfURL:gif];
    XCTAssertGreaterThan(data.length, 6u);
    if (data.length >= 6) {
        NSData *signature = [data subdataWithRange:NSMakeRange(0, 6)];
        NSString *format = [[NSString alloc] initWithData:signature encoding:NSASCIIStringEncoding];
        XCTAssertTrue([format isEqualToString:@"GIF87a"] || [format isEqualToString:@"GIF89a"]);
    }
}

@end
