//
//  FastBlurDemo.m
//  TelegramOCFastBlur
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCFastBlur.h"
#import "Upstream/PublicHeaders/FastBlur/FastBlur.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawFastBlur(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSMutableData *pixels = [NSMutableData dataWithLength:80 * 40 * 4];
    uint8_t *rgba = pixels.mutableBytes;
    for (NSInteger y = 0; y < 40; y++) {
        for (NSInteger x = 0; x < 80; x++) {
            NSUInteger offset = 4 * (y * 80 + x);
            BOOL light = (x / 10 + y / 10) % 2;
            rgba[offset] = light ? 246 : 36;
            rgba[offset + 1] = light ? 171 : 92;
            rgba[offset + 2] = light ? 62 : 191;
            rgba[offset + 3] = 255;
        }
    }
    for (NSInteger i = 0; i < 1 + mode * 3; i++) {
        imageFastBlur(80, 40, 320, rgba);
    }
    CGColorSpaceRef space = CGColorSpaceCreateDeviceRGB();
    CGContextRef context = CGBitmapContextCreate(rgba, 80, 40, 8, 320, space, (CGBitmapInfo)kCGImageAlphaPremultipliedLast);
    CGImageRef cg = CGBitmapContextCreateImage(context);
    UIImageView *view = [[UIImageView alloc] initWithImage:[UIImage imageWithCGImage:cg]];
    view.contentMode = UIViewContentModeScaleAspectFit;
    view.frame = CGRectInset(canvas.bounds, 14, 14);
    [canvas addSubview:view];
    CGImageRelease(cg);
    CGContextRelease(context);
    CGColorSpaceRelease(space);
}
