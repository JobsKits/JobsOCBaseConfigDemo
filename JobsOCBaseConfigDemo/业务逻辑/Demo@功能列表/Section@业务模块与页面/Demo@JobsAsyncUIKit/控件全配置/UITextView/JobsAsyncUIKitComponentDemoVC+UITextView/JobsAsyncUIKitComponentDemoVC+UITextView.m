//
//  JobsAsyncUIKitComponentDemoVC+UITextView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UITextView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UITextView)

- (void)showTextView {
    UITextView *text = jobsMakeTextView(^(__kindof UITextView *editor) {
        editor.byText(@"编辑文本".jobsTr()).byBgColor(JobsSecondarySystemGroupedBackgroundColor);
        editor.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
        editor.adjustsFontForContentSizeCategory = YES;
        editor.textContainerInset = UIEdgeInsetsMake(14, 12, 14, 12);
        editor.layer.cornerRadius = 12;
        editor.delegate = self;
    });
    [self addSampleView:text height:160];
    [self textViewDidChange:text];
}

- (void)textViewDidChange:(UITextView *)textView {
    self.sampleStatus.byText([NSString localizedStringWithFormat:@"%lu", (unsigned long)textView.text.length]);
}

@end
