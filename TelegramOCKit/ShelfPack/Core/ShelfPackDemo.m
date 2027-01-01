//
//  ShelfPackDemo.m
//  TelegramOCShelfPack
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCShelfPack.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/PublicHeaders/ShelfPack/ShelfPack.h"

void DrawShelfPack(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    ShelfPackContext *pack = [[ShelfPackContext alloc] initWithWidth:240 height:140];
    CGFloat scale = MIN((canvas.bounds.size.width - 32) / 240, 1.14);
    for (int i = 0; i < 5 + mode * 3; i++) {
        ShelfPackItem box = [pack addItemWithWidth:32 + 14 * (i % 3) height:24 + 10 * (i % 2)];
        CGRect frame = CGRectMake((canvas.bounds.size.width - 240 * scale) / 2 + box.x * scale,
                                  20 + box.y * scale, box.width * scale, box.height * scale);
        TGOCPlace(canvas, @(i + 1).stringValue, CGRectInset(frame, 1, 1), i);
    }
}
