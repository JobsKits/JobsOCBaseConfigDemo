//
//  JobsOCCalendarStabilityTests.m
//  JobsOCCalendar
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCCalendarStabilityTests.h"

@implementation JobsOCCalendarStabilityTests

- (void)testSelectingThenDeselectingDateClearsSelection {
    JobsOCCalendar *calendar = [[JobsOCCalendar alloc] initWithFrame:CGRectMake(0, 0, 320, 280)];
    [calendar reloadData];
    NSDate *date = [calendar.gregorian startOfDayForDate:[NSDate date]];
    calendar.selectDate(date);
    XCTAssertEqualObjects(calendar.selectedDates, (@[date]));
    calendar.deselectDate(date);
    XCTAssertEqual(calendar.selectedDates.count, 0u);
}

@end
