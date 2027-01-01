//
//  ChatNavigationButtonDemo.m
//  TelegramOCChatNavigationButton
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCChatNavigationButton.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawChatNavigationButton(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGFloat w = canvas.bounds.size.width;
    UILabel *button = TGOCPlace(canvas, @"↓", CGRectMake(w * 0.5 - 32, 74, 64, 64), 0);
    button.layer.cornerRadius = 32;
    button.font = [UIFont systemFontOfSize:32];
    NSInteger count = [@[@0,@3,@140][mode] integerValue];
    if (count > 0) {
        TGOCPlace(canvas, count > 99 ? @"99+" : @(count).stringValue, CGRectMake(w * 0.5 + 4, 58, 45, 26), 3);
    }
}
