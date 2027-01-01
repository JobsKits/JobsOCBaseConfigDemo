//
//  AppBundleDemo.m
//  TelegramOCAppBundle
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCAppBundle.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/PublicHeaders/AppBundle/AppBundle.h"

void DrawAppBundle(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSBundle *bundle = getAppBundle();
    NSString *key = @[@"CFBundleIdentifier", @"CFBundleShortVersionString", @"CFBundleVersion"][mode];
    TGOCResult(canvas, key, [bundle objectForInfoDictionaryKey:key] ?: @"—");
}
