//
//  SSignalKitDemo.m
//  TelegramOCSSignalKit
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCSSignalKit.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/Source/SSignalKit/SSignalKit.h"

void DrawSSignalKit(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSString *value = @[@"A", @"B", @"C"][mode];
    [[SSignal single:value] startWithNext:^(NSString *next) {
        TGOCResult(canvas, [NSString stringWithFormat:@"SSignal.single(%@)", value], next);
    }];
}
