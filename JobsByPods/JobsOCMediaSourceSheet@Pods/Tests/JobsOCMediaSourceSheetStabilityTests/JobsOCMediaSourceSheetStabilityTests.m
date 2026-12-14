//
//  JobsOCMediaSourceSheetStabilityTests.m
//  JobsOCMediaSourceSheet
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaSourceSheetStabilityTests.h"

@implementation JobsOCMediaSourceSheetStabilityTests

- (void)testOffscreenPresenterRejectsTheSheetWithoutSendingSelection {
    UIViewController *presenter = [UIViewController new];
    [presenter loadViewIfNeeded];
    __block BOOL sentSelection = NO;
    BOOL presented = [JobsOCMediaSourceSheetViewController presentFrom:presenter
                                                        libraryTitle:@"Library"
                                                         cameraTitle:@"Camera"
                                                         cancelTitle:@"Cancel"
                                                           selection:^(JobsOCMediaSource source) {
        sentSelection = YES;
    }];
    XCTAssertFalse(presented);
    XCTAssertFalse(sentSelection);
    XCTAssertNil(presenter.presentedViewController);
}

@end
