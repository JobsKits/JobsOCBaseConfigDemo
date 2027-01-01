//
//  UrlEscapingDemo.m
//  TelegramOCUrlEscaping
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCUrlEscaping.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawUrlEscaping(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSString *input = @[@"a b", @"杭州", @"a&b"][mode];
    NSCharacterSet *allowed = [NSCharacterSet characterSetWithCharactersInString:@"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~"];
    TGOCResult(canvas, input, [input stringByAddingPercentEncodingWithAllowedCharacters:allowed]);
}
