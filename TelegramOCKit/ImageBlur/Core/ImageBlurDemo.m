//
//  ImageBlurDemo.m
//  TelegramOCImageBlur
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCImageBlur.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import <TelegramOCFastBlur/TelegramOCFastBlur.h>

void DrawImageBlur(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    DrawFastBlur(canvas, mode);
}
