//
//  JobsOCEditableListStabilityTests.m
//  JobsOCEditableList
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsOCEditableList/JobsOCEditableList.h>

@interface JobsOCEditableListStabilityTests : XCTestCase
@end

@implementation JobsOCEditableListStabilityTests

- (void)testCopiesInputsBeforeTheCallerMutatesThem{
    NSMutableString *identifier = [@"first" mutableCopy];
    JobsOCListItem *item = [[JobsOCListItem alloc] initWithIdentifier:identifier
                                                               title:@"Title"
                                                            subtitle:nil
                                                             payload:nil];
    NSMutableArray<JobsOCListItem *> *items = [NSMutableArray arrayWithObject:item];
    JobsOCEditableListModel *model = [JobsOCEditableListModel new];
    XCTAssertEqual(model.byItems(items), model);
    [identifier appendString:@"-changed"];
    [items removeAllObjects];
    XCTAssertEqual(model.items.count, 1u);
    XCTAssertEqualObjects(model.items.firstObject.identifier, @"first");
}

@end
