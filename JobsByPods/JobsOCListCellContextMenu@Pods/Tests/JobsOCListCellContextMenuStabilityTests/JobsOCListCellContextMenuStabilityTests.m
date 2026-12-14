//
//  JobsOCListCellContextMenuStabilityTests.m
//  JobsOCListCellContextMenu
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsOCListCellContextMenu/JobsOCListCellContextMenu.h>

@interface JobsOCListCellContextMenuStabilityTests : XCTestCase
@end

@implementation JobsOCListCellContextMenuStabilityTests

- (void)testSetsTheIdentifierUsedToRouteMenuRequests{
    UIContextMenuConfiguration *configuration =
        [JobsOCListCellContextMenuBuilder configurationWithIdentifier:@"message-42"
                                                               title:@"Actions"
                                                              pinned:YES
                                                         deleteTitle:@"Delete"
                                                               onPin:^{}
                                                            onDelete:^{}];
    XCTAssertEqualObjects(configuration.identifier, @"message-42");
    UIContextMenuConfiguration *other =
        [JobsOCListCellContextMenuBuilder configurationWithIdentifier:@"message-43"
                                                               title:@"Actions"
                                                              pinned:NO
                                                         deleteTitle:@"Delete"
                                                               onPin:^{}
                                                            onDelete:^{}];
    XCTAssertNotEqualObjects(configuration.identifier, other.identifier);
}

@end
