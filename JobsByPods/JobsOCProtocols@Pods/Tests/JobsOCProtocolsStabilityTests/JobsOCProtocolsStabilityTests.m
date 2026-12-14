//
//  JobsOCProtocolsStabilityTests.m
//  JobsOCProtocols
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <objc/runtime.h>
#import <JobsOCProtocols/TimerProtocol.h>
#import <JobsOCProtocols/JobsDoorInputViewProtocol.h>

@interface JobsOCProtocolsStabilityTests : XCTestCase
@end

@implementation JobsOCProtocolsStabilityTests

- (void)testExportsRequiredTimerControlsAndOptionalDoorContent{
    XCTAssertNotEqual(protocol_getMethodDescription(@protocol(TimerProtocol), @selector(start), YES, YES).name, NULL);
    XCTAssertNotEqual(protocol_getMethodDescription(@protocol(TimerProtocol), @selector(countdownTimerProgress), YES, YES).name, NULL);
    XCTAssertNotEqual(protocol_getMethodDescription(@protocol(JobsDoorInputViewProtocol), @selector(textFieldValue), NO, YES).name, NULL);
    XCTAssertEqual(protocol_getMethodDescription(@protocol(JobsDoorInputViewProtocol), @selector(textFieldValue), YES, YES).name, NULL);
}

@end
