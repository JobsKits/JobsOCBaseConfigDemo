//
//  TinyThumbnailDemo.m
//  TelegramOCTinyThumbnail
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCTinyThumbnail.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawTinyThumbnail(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGSize size = CGSizeMake(1200, 800);
    CGFloat edge = 20 * (mode + 1);
    CGFloat ratio = edge / MAX(size.width, size.height);
    CGSize thumb = CGSizeMake(round(size.width * ratio), round(size.height * ratio));
    TGOCResult(canvas, @"1200 × 800  ·  fit", [NSString stringWithFormat:@"%.0f × %.0f", thumb.width, thumb.height]);
}
