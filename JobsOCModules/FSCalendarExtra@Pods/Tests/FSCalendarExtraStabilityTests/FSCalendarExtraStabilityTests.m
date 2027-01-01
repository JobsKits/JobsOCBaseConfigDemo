//
//  FSCalendarExtraStabilityTests.m
//  FSCalendarExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "FSCalendarExtraStabilityTests.h"

@implementation FSCalendarExtraStabilityTests

- (void)testCalendarFactoryReturnsConfiguredInstance {
    __block FSCalendar *configured;
    FSCalendar *calendar = jobsMakeFSCalendar(^(FSCalendar *candidate) {
        configured = candidate;
        candidate.scrollEnabled = NO;
    });
    XCTAssertEqual(calendar, configured);
    XCTAssertFalse(calendar.scrollEnabled);
}

@end
