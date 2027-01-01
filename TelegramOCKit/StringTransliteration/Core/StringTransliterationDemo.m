//
//  StringTransliterationDemo.m
//  TelegramOCStringTransliteration
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCStringTransliteration.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/PublicHeaders/StringTransliteration/StringTransliteration.h"

void DrawStringTransliteration(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSString *name = @[@"上海", @"Москва", @"Αθήνα"][mode];
    TGOCResult(canvas, name, postboxTransformedString((__bridge CFStringRef)name, true, false));
}
