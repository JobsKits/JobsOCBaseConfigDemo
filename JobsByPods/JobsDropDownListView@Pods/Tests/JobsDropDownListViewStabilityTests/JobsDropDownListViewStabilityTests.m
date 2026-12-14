//
//  JobsDropDownListViewStabilityTests.m
//  JobsDropDownListView
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsDropDownListView/JobsDropDownListViewHeader.h>

@interface JobsDropDownListViewStabilityTests : XCTestCase
@end

@implementation JobsDropDownListViewStabilityTests

- (void)testChangesPresentationDirectionAndRemainsEmptyAfterReload{
    JobsDropDownListView *list = [[JobsDropDownListView alloc] initWithFrame:CGRectMake(0, 0, 200, 120)];
    XCTAssertEqual(list.byDirection(JobsDropDownListViewDirection_UP), list);
    XCTAssertEqual(list.direction, JobsDropDownListViewDirection_UP);
    XCTAssertEqual(list.jobsReloadDataWithModels(@[]), list);
    XCTAssertEqual([list tableView:[[UITableView alloc] initWithFrame:CGRectZero] numberOfRowsInSection:0], 0);
}

@end
