//
//  NumberPluralizationFormDemo.m
//  TelegramOCNumberPluralizationForm
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCNumberPluralizationForm.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/PublicHeaders/NumberPluralizationForm/NumberPluralizationForm.h"

void DrawNumberPluralizationForm(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    int32_t value = 123456789;
    NSString *separator = @[@" ", @",", @"."][mode];
    TGOCResult(canvas, @(value).stringValue, formatNumberWithGroupingSeparator(separator, value));
}
