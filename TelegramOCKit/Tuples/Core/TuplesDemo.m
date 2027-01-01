//
//  TuplesDemo.m
//  TelegramOCTuples
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCTuples.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawTuples(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *tuple = @[@"Telegram", @42, @YES];
    id value = tuple[mode];
    TGOCResult(canvas, [NSString stringWithFormat:@"(Telegram, 42, true).%ld", (long)mode], [value description]);
}
