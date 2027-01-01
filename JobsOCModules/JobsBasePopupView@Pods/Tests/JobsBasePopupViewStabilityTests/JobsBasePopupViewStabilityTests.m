//
//  JobsBasePopupViewStabilityTests.m
//  JobsBasePopupView
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsBasePopupView/JobsBasePopupViewHeader.h>

@interface JobsBasePopupViewStabilityTests : XCTestCase
@end

@implementation JobsBasePopupViewStabilityTests

- (void)testAppliesTheProvidedBackgroundToThePopup{
    JobsBasePopupView *popup = [[JobsBasePopupView alloc] initWithFrame:CGRectMake(0, 0, 250, 160)];
    UIViewModel *model = [UIViewModel new];
    model.bgCor = UIColor.magentaColor;
    popup.jobsRichViewByModel(model);
    XCTAssertEqualObjects(popup.backgroundColor, UIColor.magentaColor);
    XCTAssertEqual(popup.viewModel, model);
}

@end
