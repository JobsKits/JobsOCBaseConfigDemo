//
//  TabSelectionRecognizerDemo.m
//  TelegramOCTabSelectionRecognizer
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCTabSelectionRecognizer.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawTabSelectionRecognizer(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    TGOCGestures(canvas, mode, @"Tab");
}
