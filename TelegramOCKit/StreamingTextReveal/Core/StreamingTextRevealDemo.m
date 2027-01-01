//
//  StreamingTextRevealDemo.m
//  TelegramOCStreamingTextReveal
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCStreamingTextReveal.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawStreamingTextReveal(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSString *draft = @"Telegram · Streaming text";
    NSInteger length = MIN(draft.length, (mode + 1) * 9);
    NSString *revealed = [draft substringToIndex:length];
    TGOCResult(canvas, [NSString stringWithFormat:@"%ld / %lu", (long)length, (unsigned long)draft.length],
           [revealed stringByAppendingString:length < draft.length ? @"▌" : @""]);
}
