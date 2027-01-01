//
//  DirectionalPanGestureDemo.m
//  TelegramOCDirectionalPanGesture
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCDirectionalPanGesture.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawDirectionalPanGesture(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    TGOCGestures(canvas, mode, @"Axis");
}
