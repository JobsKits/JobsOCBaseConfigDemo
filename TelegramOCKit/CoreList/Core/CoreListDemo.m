//
//  CoreListDemo.m
//  TelegramOCCoreList
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCCoreList.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawCoreList(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGFloat rowHeight = 38;
    NSInteger offset = mode * 247;
    NSInteger start = floor(offset / rowHeight);
    for (NSInteger i = 0; i < 6; i++) {
        CGFloat y = (start + i) * rowHeight - offset;
        TGOCPlace(canvas, [NSString stringWithFormat:@"Row %ld    ·    slot %ld", (long)(start + i), (long)((start + i) % 6)],
              CGRectMake(12, y, canvas.bounds.size.width - 24, 34), (start + i) % 6);
    }
}
