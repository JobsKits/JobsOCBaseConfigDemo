//
//  MimeTypesDemo.m
//  TelegramOCMimeTypes
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCMimeTypes.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/PublicHeaders/MimeTypes/TGMimeTypeMap.h"

void DrawMimeTypes(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSString *ext = @[@"png", @"mp4", @"pdf"][mode];
    TGOCResult(canvas, [@"file." stringByAppendingString:ext], [TGMimeTypeMap mimeTypeForExtension:ext] ?: @"—");
}
