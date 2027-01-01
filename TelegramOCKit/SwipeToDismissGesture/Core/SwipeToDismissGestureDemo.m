//
//  SwipeToDismissGestureDemo.m
//  TelegramOCSwipeToDismissGesture
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCSwipeToDismissGesture.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawSwipeToDismissGesture(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    TGOCGestures(canvas, mode, @"Dismiss");
}
