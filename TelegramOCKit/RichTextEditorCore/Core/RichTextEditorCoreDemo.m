//
//  RichTextEditorCoreDemo.m
//  TelegramOCRichTextEditorCore
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCRichTextEditorCore.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawRichTextEditorCore(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSMutableAttributedString *document = [[NSMutableAttributedString alloc] initWithString:@"Hello, Telegram"];
    NSRange selection = [document.string rangeOfString:@"Telegram"];
    NSArray *keys = @[NSUnderlineStyleAttributeName, NSStrikethroughStyleAttributeName, NSBackgroundColorAttributeName];
    [document addAttribute:keys[mode] value:mode == 2 ? TGOCTone(2) : @1 range:selection];
    TGOCResult(canvas, NSStringFromRange(selection), @"");
    [(UILabel *)canvas.subviews.lastObject setAttributedText:document];
}
