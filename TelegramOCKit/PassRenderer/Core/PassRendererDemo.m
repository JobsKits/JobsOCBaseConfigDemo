//
//  PassRendererDemo.m
//  TelegramOCPassRenderer
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCPassRenderer.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawPassRenderer(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGFloat width = MIN(canvas.bounds.size.width - 36, 300);
    CGFloat x = (canvas.bounds.size.width - width) * 0.5;
    TGOCPlace(canvas, @"", CGRectMake(x, 16, width, 170), mode);
    TGOCPlace(canvas, @"SAMPLE   ·   BOARDING PASS", CGRectMake(x + 4, 26, width - 8, 32), mode);
    TGOCPlace(canvas, @[@"PVG  →  HKG", @"TYO  →  SEL", @"LHR  →  CDG"][mode], CGRectMake(x + 4, 73, width - 8, 44), mode);
    TGOCPlace(canvas, [NSString stringWithFormat:@"Gate %02ld", (long)(mode + 1) * 4], CGRectMake(x + 4, 127, width - 8, 36), mode);
}
