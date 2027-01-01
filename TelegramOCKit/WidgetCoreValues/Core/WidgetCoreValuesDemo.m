//
//  WidgetCoreValuesDemo.m
//  TelegramOCWidgetCoreValues
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCWidgetCoreValues.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawWidgetCoreValues(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSDictionary *data = @{@"theme":@[@"light", @"dark", @"auto"][mode], @"unread":@(mode * 12)};
    NSData *json = [NSJSONSerialization dataWithJSONObject:data options:NSJSONWritingSortedKeys error:nil];
    NSDictionary *snapshot = [NSJSONSerialization JSONObjectWithData:json options:0 error:nil];
    TGOCResult(canvas, [[NSString alloc] initWithData:json encoding:NSUTF8StringEncoding],
           [NSString stringWithFormat:@"%@  ·  %@ unread", snapshot[@"theme"], snapshot[@"unread"]]);
}
