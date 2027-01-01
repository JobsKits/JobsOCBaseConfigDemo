//
//  ChatOverscrollIslandLayoutDemo.m
//  TelegramOCChatOverscrollIslandLayout
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCChatOverscrollIslandLayout.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawChatOverscrollIslandLayout(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGFloat fraction = 0.5 * mode;
    CGFloat side = 42 + 36 * fraction;
    UILabel *island = TGOCPlace(canvas, fraction < 1 ? @"↓" : @"✓",
                            CGRectMake((canvas.bounds.size.width - side) / 2, 20 + 27 * fraction, side, side), mode);
    island.layer.cornerRadius = side / 2;
    TGOCPlace(canvas, [NSString stringWithFormat:@"%.0f%%", 100 * fraction], CGRectMake(0, 138, canvas.bounds.size.width, 42), -1);
}
