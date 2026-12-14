//
//  JobsAsyncUIKitComponentDemoVC+UIInputView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIInputView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIInputView)

- (void)showInputView {
    UITextField *field = [self exampleTextField];
    UIInputView *keyboard = [[UIInputView alloc] initWithFrame:CGRectMake(0, 0, 1, 156)
                                              inputViewStyle:UIInputViewStyleKeyboard];
    __weak UITextField *weakField = field;
    UIButton *key = [self sampleButton:@"UIKit" action:^{
        [weakField insertText:@"UIKit"];
    }];
    key.addOn(keyboard).byAdd(^(MASConstraintMaker *make) {
        make.top.equalTo(keyboard).offset(16);
        make.leading.trailing.equalTo(keyboard).inset(20);
        make.height.mas_equalTo(48);
    });
    field.inputView = keyboard;
    [self addSampleView:field height:48];
}

@end
