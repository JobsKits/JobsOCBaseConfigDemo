//
//  WidgetItemsDemo.m
//  TelegramOCWidgetItems
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCWidgetItems.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawWidgetItems(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *history = @[@"Jobs", @"Lina", @"Owen", @"Jo", @"Nia"];
    NSArray *recent = [history subarrayWithRange:NSMakeRange(0, 2 + mode)];
    TGOCResult(canvas, [NSString stringWithFormat:@"Recent · top %ld", (long)(mode + 2)], [recent componentsJoinedByString:@"  /  "]);
}
