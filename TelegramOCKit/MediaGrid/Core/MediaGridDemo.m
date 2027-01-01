//
//  MediaGridDemo.m
//  TelegramOCMediaGrid
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCMediaGrid.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawMediaGrid(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSInteger columns = 2 + mode;
    TGOCGrid(canvas, columns * 3, columns, 6);
}
