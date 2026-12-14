//
//  JobsAsyncUIKitComponentDemoVC+UIDatePicker.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIDatePicker.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIDatePicker)

- (void)showDatePicker {
    UIDatePicker *picker = [UIDatePicker new];
    picker.datePickerMode = UIDatePickerModeDateAndTime;
    picker.preferredDatePickerStyle = UIDatePickerStyleWheels;
    picker.minuteInterval = 5;
    picker.minimumDate = [NSDate dateWithTimeIntervalSinceNow:-86400 * 7];
    picker.maximumDate = [NSDate dateWithTimeIntervalSinceNow:86400 * 7];
    [picker addTarget:self action:@selector(dateChanged:) forControlEvents:UIControlEventValueChanged];
    [self addSampleView:picker height:190];
    [self dateChanged:picker];
}

- (void)dateChanged:(UIDatePicker *)picker {
    self.sampleStatus.byText([NSDateFormatter localizedStringFromDate:picker.date
                                                           dateStyle:NSDateFormatterMediumStyle
                                                           timeStyle:NSDateFormatterShortStyle]);
}

@end
