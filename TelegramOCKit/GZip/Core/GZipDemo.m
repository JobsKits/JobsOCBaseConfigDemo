//
//  GZipDemo.m
//  TelegramOCGZip
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCGZip.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/Sources/GZip.h"

void DrawGZip(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSString *source = [@"" stringByPaddingToLength:9 * [@[@10, @100, @1000][mode] integerValue] withString:@"Telegram " startingAtIndex:0];
    NSData *bytes = [source dataUsingEncoding:NSUTF8StringEncoding];
    NSData *encoded = TGGZipData(bytes, 0.9);
    NSData *restored = TGGUnzipData(encoded, 1000000);
    TGOCResult(canvas, [NSString stringWithFormat:@"%lu B  →  %lu B", (unsigned long)bytes.length, (unsigned long)encoded.length],
           [restored isEqualToData:bytes] ? @"GZip  →  Unzip  ✓" : @"×");
}
