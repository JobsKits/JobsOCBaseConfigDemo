//
//  JobsAsyncUIKitComponentDemoVC+UIPickerView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIPickerView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIPickerView)

- (void)showPicker {
    UIPickerView *picker = [UIPickerView new];
    picker.dataSource = self;
    picker.delegate = self;
    [picker selectRow:1 inComponent:0 animated:NO];
    [self addSampleView:picker height:156];
    [self pickerView:picker didSelectRow:1 inComponent:0];
}

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)picker {
    return 2;
}

- (NSInteger)pickerView:(UIPickerView *)picker numberOfRowsInComponent:(NSInteger)component {
    return 5;
}

- (NSString *)pickerView:(UIPickerView *)picker titleForRow:(NSInteger)row forComponent:(NSInteger)component {
    return component == 0 ? [NSString stringWithFormat:@"%ld", (long)row + 1] : @[@"A", @"B", @"C", @"D", @"E"][row];
}

- (void)pickerView:(UIPickerView *)picker didSelectRow:(NSInteger)row inComponent:(NSInteger)component {
    NSString *left = [self pickerView:picker titleForRow:[picker selectedRowInComponent:0] forComponent:0];
    NSString *right = [self pickerView:picker titleForRow:[picker selectedRowInComponent:1] forComponent:1];
    self.sampleStatus.byText([NSString stringWithFormat:@"%@ · %@", left, right]);
}

@end
