//
//  JobsOCListCellSwipeActionsStabilityTests.m
//  JobsOCListCellSwipeActions
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsOCListCellSwipeActions/JobsOCListCellSwipeActions.h>

@interface JobsOCListCellSwipeActionsStabilityTests : XCTestCase
@end

@implementation JobsOCListCellSwipeActionsStabilityTests

- (void)testDeliversButtonActionAndResetsVisibilityWhenReused{
    JobsOCListCellSwipeActionsView *view = [[JobsOCListCellSwipeActionsView alloc] initWithFrame:CGRectMake(0, 0, 200, 44)];
    __block NSUInteger callbackCount = 0;
    UIButton *action = [JobsOCListCellSwipeActionsView buttonWithTitle:@"Delete"
                                                              image:nil
                                                              color:UIColor.redColor
                                                         showsTitle:YES
                                                            handler:^{
        callbackCount += 1;
    }];
    [view configureActionButtons:@[action]];
    [action sendActionsForControlEvents:UIControlEventTouchUpInside];
    XCTAssertEqual(callbackCount, 1u);
    [view configureActionButtons:@[]];
    [view closeActionsAnimated:NO];
    XCTAssertFalse(view.actionsVisible);
    XCTAssertEqual(view.contentView.superview, view);
}

@end
