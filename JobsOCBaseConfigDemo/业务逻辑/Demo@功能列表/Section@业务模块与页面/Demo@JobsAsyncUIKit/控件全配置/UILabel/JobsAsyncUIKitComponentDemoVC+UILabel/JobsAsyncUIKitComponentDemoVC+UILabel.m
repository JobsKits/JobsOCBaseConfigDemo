//
//  JobsAsyncUIKitComponentDemoVC+UILabel.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UILabel.h"
#import "JobsOCThemeAwareDemoVC.h"

@implementation JobsAsyncUIKitComponentDemoVC (UILabel)

- (void)showLabel {
    NSString *text = @"中英文排版 · UIKit 👩‍💻";
    UILabel *nativeLabel = [self sampleLabel:text];
    nativeLabel.byTextAlignment(NSTextAlignmentCenter);
    [self addSampleView:nativeLabel height:44];

    JobsAsyncUIKitLabel *asyncLabel = [JobsAsyncUIKitLabel new];
    asyncLabel.text = text;
    JobsOCBindAsyncDemoLabelColor(asyncLabel);
    asyncLabel.textStyle = UIFontTextStyleTitle3;
    asyncLabel.adjustsFontForContentSizeCategory = YES;
    asyncLabel.numberOfLines = 2;
    asyncLabel.textAlignment = NSTextAlignmentCenter;
    asyncLabel.textInsets = UIEdgeInsetsMake(8, 8, 8, 8);
    [self addSampleView:asyncLabel height:82];
}

@end
