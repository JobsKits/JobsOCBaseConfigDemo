//
//  GraphCoreDemo.m
//  TelegramOCGraphCore
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCGraphCore.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawGraphCore(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *series = @[@[@5,@12,@24,@18,@36,@26], @[@18,@24,@37,@20,@12,@8], @[@6,@23,@17,@9,@38,@42]];
    TGOCGraph(canvas, series[mode]);
}
