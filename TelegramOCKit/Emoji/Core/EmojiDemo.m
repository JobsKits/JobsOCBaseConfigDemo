//
//  EmojiDemo.m
//  TelegramOCEmoji
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCEmoji.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawEmoji(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSString *sample = @[@"A", @"👋", @"🇨🇳"][mode];
    __block NSInteger count = 0;
    [sample enumerateSubstringsInRange:NSMakeRange(0, sample.length) options:NSStringEnumerationByComposedCharacterSequences
                           usingBlock:^(NSString *part, NSRange range, NSRange enclosing, BOOL *stop) {
        count++;
    }];
    TGOCResult(canvas, sample, [NSString stringWithFormat:@"%ld grapheme · %lu UTF-16", (long)count, (unsigned long)sample.length]);
}
