//
//  JobsLinkageMenuViewStabilityTests.m
//  JobsLinkageMenuView
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsLinkageMenuView/JobsLinkageMenuViewHeader.h>

@interface JobsLinkageMenuViewStabilityTests : XCTestCase
@end

@implementation JobsLinkageMenuViewStabilityTests

- (void)testKeepsPerItemHeightOverridesSeparateFromTheDefault{
    JobsLinkageMenuViewConfig *configuration = [JobsLinkageMenuViewConfig new];
    configuration.byDEFAULT_MENU_ITEM_HEIGHT(44).byMENU_ITEM_HEIGHT_MAP(@{@2: @68});
    XCTAssertEqualWithAccuracy(configuration.DEFAULT_MENU_ITEM_HEIGHT, 44, 0.001);
    XCTAssertEqualObjects(configuration.MENU_ITEM_HEIGHT_MAP[@2], @68);
    XCTAssertNil(configuration.MENU_ITEM_HEIGHT_MAP[@1]);
}

@end
