//
//  HLSPlaybackDemo.m
//  TelegramOCHLSPlayback
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCHLSPlayback.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawHLSPlayback(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *rates = @[@300, @800, @1600, @3000];
    NSInteger bandwidth = [@[@500, @1400, @3600][mode] integerValue];
    NSNumber *selected = rates.firstObject;
    for (NSNumber *rate in rates) {
        if (rate.integerValue <= bandwidth * 0.8) {
            selected = rate;
        }
    }
    TGOCResult(canvas, [NSString stringWithFormat:@"%ld kbps × 80%%", (long)bandwidth], [NSString stringWithFormat:@"%@ kbps", selected]);
}
