//
//  JobsAsyncUIKitComponentDemoVC+UITextField.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UITextField.h"

@implementation JobsAsyncUIKitComponentDemoVC (UITextField)

- (void)showTextField {
    UITextField *field = [self exampleTextField];
    [field addTarget:self action:@selector(fieldChanged:) forControlEvents:UIControlEventEditingChanged];
    [self addSampleView:field height:48];
    self.sampleStatus.byText(@"0");
}

- (void)fieldChanged:(UITextField *)field {
    self.sampleStatus.byText([NSString localizedStringWithFormat:@"%lu", (unsigned long)field.text.length]);
}

@end
