//
//  MarkdownDemo.m
//  TelegramOCMarkdown
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCMarkdown.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "MarkdownObjC/include/MarkdownObjC.h"

void DrawMarkdown(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSString *source = @[@"Hello, Telegram", @"Hello, **Telegram**", @"Hello, [Telegram](https://telegram.org)"][mode];
    UIFont *normal = [UIFont systemFontOfSize:21];
    UIFont *bold = [UIFont boldSystemFontOfSize:21];
    TGMarkdownAttributes *style = [[TGMarkdownAttributes alloc]
        initWithBody:[[TGMarkdownAttributeSet alloc] initWithFont:normal textColor:UIColor.labelColor]
                bold:[[TGMarkdownAttributeSet alloc] initWithFont:bold textColor:UIColor.labelColor]
                link:[[TGMarkdownAttributeSet alloc] initWithFont:normal textColor:TGOCInk()]
       linkAttribute:nil];
    TGOCResult(canvas, source, @"");
    UILabel *output = canvas.subviews.lastObject;
    output.backgroundColor = UIColor.secondarySystemFillColor;
    output.attributedText = TGParseMarkdownIntoAttributedString(source, style, NSTextAlignmentCenter);
}
