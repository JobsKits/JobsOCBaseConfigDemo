//
//  ObjCRuntimeUtilsDemo.m
//  TelegramOCObjCRuntimeUtils
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCObjCRuntimeUtils.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/Source/ObjCRuntimeUtils/RuntimeUtils.h"

void DrawObjCRuntimeUtils(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    static char key;
    NSObject *sample = [NSObject new];
    [sample setAssociatedObject:@[@"row", @"column", @"overlay"][mode] forKey:&key];
    TGOCResult(canvas, @"NSObject · associatedObjectForKey", [sample associatedObjectForKey:&key]);
}
