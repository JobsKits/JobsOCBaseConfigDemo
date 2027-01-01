//
//  UIKitRuntimeUtilsDemo.m
//  TelegramOCUIKitRuntimeUtils
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCUIKitRuntimeUtils.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/Source/UIKitRuntimeUtils/NSBag.h"

void DrawUIKitRuntimeUtils(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSBag *bag = [NSBag new];
    NSMutableArray *values = [NSMutableArray array];
    for (NSInteger index = 0; index < 3; index++) {
        NSInteger key = [bag addItem:@[@"A", @"B", @"C"][index]];
        if (index == mode) {
            [bag removeItem:key];
        }
    }
    [bag enumerateItems:^(id item) {
        [values addObject:item];
    }];
    TGOCResult(canvas, [NSString stringWithFormat:@"NSBag [A B C]  −  %@", @[@"A", @"B", @"C"][mode]], [values componentsJoinedByString:@"  "]);
}
