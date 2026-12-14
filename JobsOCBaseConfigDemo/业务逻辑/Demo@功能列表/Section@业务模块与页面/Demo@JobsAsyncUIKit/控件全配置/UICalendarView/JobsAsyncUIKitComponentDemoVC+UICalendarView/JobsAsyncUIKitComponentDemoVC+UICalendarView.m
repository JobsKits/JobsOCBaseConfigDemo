//
//  JobsAsyncUIKitComponentDemoVC+UICalendarView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UICalendarView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UICalendarView)

- (void)showCalendar {
    UICalendarView *calendar = [UICalendarView new];
    calendar.calendar = NSCalendar.currentCalendar;
    calendar.selectionBehavior = [[UICalendarSelectionSingleDate alloc] initWithDelegate:self];
    calendar.tintColor = UIColor.systemBlueColor;
    self.sampleStatus.byText(@"选择日期".jobsTr());
    [self addSampleView:calendar height:340];
}

- (void)dateSelection:(UICalendarSelectionSingleDate *)selection didSelectDate:(NSDateComponents *)components {
    NSDate *date = components ? [NSCalendar.currentCalendar dateFromComponents:components] : nil;
    self.sampleStatus.byText(date ? [NSDateFormatter localizedStringFromDate:date dateStyle:NSDateFormatterMediumStyle timeStyle:NSDateFormatterNoStyle] : @"选择日期".jobsTr());
}

@end
