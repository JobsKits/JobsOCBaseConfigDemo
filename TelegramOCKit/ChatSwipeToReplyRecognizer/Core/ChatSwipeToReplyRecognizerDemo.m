//
//  ChatSwipeToReplyRecognizerDemo.m
//  TelegramOCChatSwipeToReplyRecognizer
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCChatSwipeToReplyRecognizer.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawChatSwipeToReplyRecognizer(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    TGOCGestures(canvas, mode, @"Reply");
}
