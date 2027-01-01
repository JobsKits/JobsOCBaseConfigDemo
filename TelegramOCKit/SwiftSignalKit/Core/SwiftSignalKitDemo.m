//
//  SwiftSignalKitDemo.m
//  TelegramOCSwiftSignalKit
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCSwiftSignalKit.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import <SSignalKit/SSignalKit.h>

void DrawSwiftSignalKit(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSNumber *input = @((mode + 1) * 2);
    SSignal *transformed = [[SSignal single:input] map:^id(NSNumber *value) {
        return @(value.integerValue * value.integerValue);
    }];
    [transformed startWithNext:^(NSNumber *value) {
        TGOCResult(canvas, [NSString stringWithFormat:@"single(%@)  →  map(x × x)", input], value.stringValue);
    }];
}
