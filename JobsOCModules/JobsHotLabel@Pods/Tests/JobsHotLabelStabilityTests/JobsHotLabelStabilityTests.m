//
//  JobsHotLabelStabilityTests.m
//  JobsHotLabel
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsHotLabel/JobsHotLabel.h>

@interface JobsHotLabelStabilityTests : XCTestCase
@end

@implementation JobsHotLabelStabilityTests

- (void)testSingleLineAcceptsAnEmptyDataSource{
    JobsHotLabelBySingleLine *tags = [[JobsHotLabelBySingleLine alloc] initWithFrame:CGRectMake(0, 0, 280, 44)];
    XCTAssertEqual(tags.byElementDefaultSize(CGSizeMake(78, 32)), tags);
    XCTAssertEqual(tags.byViewModelDataArr(@[]), tags);
    tags.jobsRichViewByModel(@[]);
    [tags layoutIfNeeded];
    XCTAssertTrue(CGSizeEqualToSize(tags.bounds.size, CGSizeMake(280, 44)));
}

@end
