//
//  JobsMobileDBStabilityTests.m
//  JobsMobileDB
//
//  Created by Jobs on 2026年12月15日，星期二.
//

#import "JobsMobileDBStabilityTests.h"

@implementation JobsMobileDBStabilityTests

- (void)testRejectsInvalidInput {
    XCTAssertEqualObjects(JMDBDemoExecute(@{})[@"ok"], @NO);
    XCTAssertEqualObjects(JMDBDemoExecute(@{@"action": NSNull.null, @"dir": NSDate.date})[@"error"], @"input");
}

- (void)testPendingSurvivesReopenAndDuplicateAcknowledgement {
    NSFileManager *files = NSFileManager.defaultManager;
    NSURL *directory = [files.temporaryDirectory URLByAppendingPathComponent:NSUUID.UUID.UUIDString isDirectory:YES];
    XCTAssertTrue([files createDirectoryAtURL:directory withIntermediateDirectories:NO attributes:nil error:NULL]);
    [self addTeardownBlock:^{
        XCTAssertTrue([files removeItemAtURL:directory error:NULL]);
    }];

    NSDictionary *(^run)(NSString *, NSString *, NSUInteger) = ^NSDictionary *(NSString *account, NSString *action, NSUInteger page) {
        NSDictionary *result = JMDBDemoExecute(@{@"dir": directory.path, @"account": account, @"action": action, @"page": @(page)});
        XCTAssertEqualObjects(result[@"ok"], @YES, @"%@ %@", action, result[@"error"]);
        XCTAssertEqualObjects(result[@"verified"], @YES);
        return result;
    };

    XCTAssertEqualObjects(run(@"A", @"seed", 0)[@"count"], @1000);
    XCTAssertEqualObjects(run(@"A", @"send", 0)[@"pending"], @1);
    XCTAssertEqualObjects(run(@"A", @"reopen", 0)[@"pending"], @1);
    XCTAssertEqualObjects(run(@"B", @"status", 0)[@"count"], @0);
    XCTAssertEqualObjects(run(@"A", @"ack", 0)[@"sent"], @1);
    NSDictionary *again = run(@"A", @"ack", 0);
    XCTAssertEqualObjects(again[@"sent"], @1);
    XCTAssertEqualObjects(again[@"pending"], @0);
    XCTAssertEqualObjects(run(@"A", @"rollback", 0)[@"count"], @1001);
    NSArray *last = run(@"A", @"page", 20)[@"rows"];
    XCTAssertEqual(last.count, 1U);
    XCTAssertEqualObjects(last.firstObject[@"id"], @1);
    XCTAssertEqualObjects(run(@"A", @"reset", 0)[@"count"], @0);
}

@end
