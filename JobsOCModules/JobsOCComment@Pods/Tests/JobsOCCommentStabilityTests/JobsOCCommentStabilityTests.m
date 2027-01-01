//
//  JobsOCCommentStabilityTests.m
//  JobsOCComment
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsOCComment/JobsOCComment.h>

@interface JobsOCCommentStabilityTests : XCTestCase
@end

@implementation JobsOCCommentStabilityTests

- (void)testReplyTreeRemainsStableWhenSourceArrayChanges{
    JobsOCCommentModel *parent = [JobsOCCommentModel new];
    JobsOCCommentModel *reply = [JobsOCCommentModel new];
    parent.byMessageID(@"parent");
    reply.byReplyID(@"parent");
    NSMutableArray<JobsOCCommentModel *> *children = [NSMutableArray arrayWithObject:reply];
    XCTAssertFalse(parent.hasChildComments());
    parent.byChildren(children);
    [children removeAllObjects];
    XCTAssertTrue(parent.hasChildComments());
    XCTAssertEqualObjects(parent.children.firstObject.replyID, parent.messageID);
}

@end
