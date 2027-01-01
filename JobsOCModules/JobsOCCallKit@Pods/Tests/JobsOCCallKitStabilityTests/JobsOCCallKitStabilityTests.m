//
//  JobsOCCallKitStabilityTests.m
//  JobsOCCallKit
//
//  Created by Jobs on 2026年12月25日，星期五.
//

#import <XCTest/XCTest.h>
#import <CallKit/CallKit.h>
#if __has_include(<JobsOCCallKit/JobsOCCallKit.h>)
#import <JobsOCCallKit/JobsOCCallKit.h>
#else
#import "JobsOCCallKit.h"
#endif

// 仅注入内存上报器。验证必报时序、迟到处理、重复请求和系统动作，不连接 APNs。
@interface JobsOCCallCenter (Testing)
- (instancetype)initWithHost:(id<JobsOCCallHost>)host provider:(CXProvider *)provider;
- (void)handlePayload:(NSDictionary *)payload mustReport:(BOOL)required completion:(jobsByVoidBlock)completion;
@end

@interface JobsOCCallKitStabilityTests : XCTestCase <JobsOCCallHost>
Prop_assign() NSUInteger reports;
Prop_assign() NSUInteger deliveries;
Prop_assign() NSUInteger ended;
Prop_assign() NSUInteger terminations;
Prop_assign() NSUInteger hangups;
Prop_assign() CXCallEndedReason lastReason;
Prop_copy(nullable) jobsByBOOLBlock answerResult;
@end

@implementation JobsOCCallKitStabilityTests

- (void)setDelegate:(id<CXProviderDelegate>)delegate queue:(dispatch_queue_t)queue {}
- (void)invalidate {}

- (void)reportNewIncomingCallWithUUID:(NSUUID *)uuid
                               update:(CXCallUpdate *)update
                           completion:(void (^)(NSError *))completion {
    self.reports += 1;
    completion(nil);
}

- (void)reportCallWithUUID:(NSUUID *)uuid endedAtDate:(NSDate *)date reason:(CXCallEndedReason)reason {
    self.ended += 1;
    self.lastReason = reason;
}

- (JobsOCIncomingCall *)callCenter:(JobsOCCallCenter *)center decodePush:(NSDictionary *)payload {
    NSUUID *uuid = payload[@"id"];
    return uuid ? [[JobsOCIncomingCall alloc] initWithID:uuid name:@"VoIP" video:NO] : nil;
}

- (void)callCenter:(JobsOCCallCenter *)center didChangeToken:(NSData *)token {}
- (void)callCenter:(JobsOCCallCenter *)center didTerminate:(NSUUID *)callID {
    self.terminations += 1;
}
- (void)callCenter:(JobsOCCallCenter *)center audioSession:(AVAudioSession *)session active:(BOOL)active {}

- (void)callCenter:(JobsOCCallCenter *)center didReport:(JobsOCIncomingCall *)call error:(NSError *)error {
    self.deliveries += 1;
}

- (void)callCenter:(JobsOCCallCenter *)center answer:(NSUUID *)callID completion:(jobsByBOOLBlock)completion {
    self.answerResult = completion;
}

- (void)callCenter:(JobsOCCallCenter *)center end:(NSUUID *)callID completion:(jobsByBOOLBlock)completion {
    self.hangups += 1;
    completion(YES);
    completion(NO);
}

- (void)testRequiredPushReportsSynchronouslyButDeliversOnlyOnce {
    JobsOCCallCenter *center = [[JobsOCCallCenter alloc] initWithHost:self provider:(id)self];
    NSUUID *uuid = NSUUID.UUID;
    XCTestExpectation *finished = [self expectationWithDescription:@"Each push finishes once"];
    finished.expectedFulfillmentCount = 3;
    finished.assertForOverFulfill = YES;
    jobsByVoidBlock done = ^{
        [finished fulfill];
    };
    [center handlePayload:@{} mustReport:NO completion:done];
    XCTAssertEqual(self.reports, 0u);
    [center handlePayload:@{@"id":uuid} mustReport:YES completion:done];
    [center handlePayload:@{@"id":uuid} mustReport:YES completion:done];
    XCTAssertEqual(self.reports, 2u);
    [self waitForExpectations:@[finished] timeout:2];
    XCTAssertEqual(self.deliveries, 1u);
    XCTAssertEqual(self.ended, 0u);

    CXAnswerCallAction *answer = [[CXAnswerCallAction alloc] initWithCallUUID:uuid];
    CXEndCallAction *end = [[CXEndCallAction alloc] initWithCallUUID:uuid];
    id<CXProviderDelegate> delegate = (id)center;
    [delegate provider:(id)self performAnswerCallAction:answer];
    [delegate provider:(id)self performEndCallAction:end];
    // 独立构造的 CXAction 没有系统事务。以实际宿主结果和再次上报的行为验证收尾。
    XCTAssertNotNil(self.answerResult);
    XCTAssertEqual(self.hangups, 1u);
    if (self.answerResult) {
        self.answerResult(YES);
    }
    XCTestExpectation *settled = [self expectationWithDescription:@"Hangup wins"];
    dispatch_async(dispatch_get_main_queue(), ^{
        XCTAssertEqual(self.terminations, 1u);
        XCTAssertEqual(self.ended, 0u);
        [settled fulfill];
    });
    [self waitForExpectations:@[settled] timeout:2];
    [delegate provider:(id)self timedOutPerformingAction:answer];
    XCTAssertEqual(self.terminations, 1u);
    [center handlePayload:@{@"id":uuid} mustReport:YES completion:^{
        XCTAssertEqual(self.ended, 1u);
        XCTAssertEqual(self.deliveries, 1u);
    }];
    XCTestExpectation *retired = [self expectationWithDescription:@"Retired"];
    dispatch_async(dispatch_get_main_queue(), ^{
        [retired fulfill];
    });
    [self waitForExpectations:@[retired] timeout:2];
    center.stopCallCenter();
}

- (void)testRemoteEndWhileReportingAndRepeatedForegroundReport {
    JobsOCCallCenter *center = [[JobsOCCallCenter alloc] initWithHost:self provider:(id)self];
    JobsOCIncomingCall *call = [[JobsOCIncomingCall alloc] initWithID:NSUUID.UUID name:@"Local" video:NO];
    XCTestExpectation *finished = [self expectationWithDescription:@"Both callers notified"];
    finished.expectedFulfillmentCount = 2;
    for (NSUInteger index = 0; index < 2; index++) {
        [center reportIncomingCall:call completion:^(NSError *error) {
            XCTAssertNotNil(error);
            [finished fulfill];
        }];
    }
    [center endCall:call.callID reason:JobsOCCallEndReasonAnsweredElsewhere];
    [self waitForExpectations:@[finished] timeout:2];
    XCTAssertEqual(self.reports, 1u);
    XCTAssertEqual(self.ended, 1u);
    XCTAssertEqual(self.lastReason, CXCallEndedReasonAnsweredElsewhere);
    XCTAssertEqual(self.terminations, 1u);
    XCTAssertEqual(self.deliveries, 0u);
    center.stopCallCenter();
}

- (void)testInvalidAndLatePushDoNotReachHost {
    JobsOCCallCenter *center = [[JobsOCCallCenter alloc] initWithHost:self provider:(id)self];
    NSUUID *uuid = NSUUID.UUID;
    [center endCall:uuid reason:JobsOCCallEndReasonRemoteEnded];
    XCTestExpectation *finished = [self expectationWithDescription:@"Anonymous and late calls terminated"];
    finished.expectedFulfillmentCount = 2;
    for (NSDictionary *payload in @[@{}, @{@"id":uuid}]) {
        [center handlePayload:payload mustReport:YES completion:^{
            [finished fulfill];
        }];
    }
    [self waitForExpectations:@[finished] timeout:2];
    XCTAssertEqual(self.reports, 2u);
    XCTAssertEqual(self.ended, 2u);
    XCTAssertEqual(self.deliveries, 0u);
    center.stopCallCenter();
}

@end
