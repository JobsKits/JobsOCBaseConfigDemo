//
//  MosaicLayoutDemo.m
//  TelegramOCMosaicLayout
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCMosaicLayout.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "MosaicLayoutObjC/include/MosaicLayoutObjC.h"

void DrawMosaicLayout(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSMutableArray *sizes = [NSMutableArray array];
    for (NSInteger i = 0; i < mode + 2; i++) {
        [sizes addObject:TGBoxMosaicSize(CGSizeMake(240 - i * 40, 140 + i * 15))];
    }
    CGSize available = CGRectInset(canvas.bounds, 14, 10).size;
    TGMosaicLayout *layout = TGChatMessageBubbleMosaicLayout(available, sizes, 3, NO);
    CGFloat ratio = MIN(1, available.height / MAX(1, layout.dimensions.height));
    CGAffineTransform scale = CGAffineTransformMakeScale(ratio, ratio);
    CGFloat dx = CGRectGetMidX(canvas.bounds) - layout.dimensions.width * ratio / 2;
    CGFloat dy = CGRectGetMidY(canvas.bounds) - layout.dimensions.height * ratio / 2;
    NSInteger index = 0;
    for (TGMosaicLayoutItem *item in layout.items) {
        CGRect frame = CGRectOffset(CGRectApplyAffineTransform(item.frame, scale), dx, dy);
        TGOCPlace(canvas, @(index + 1).stringValue, frame, index);
        index++;
    }
}
