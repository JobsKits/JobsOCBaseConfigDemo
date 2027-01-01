//
//  HierarchyTrackingLayerDemo.m
//  TelegramOCHierarchyTrackingLayer
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCHierarchyTrackingLayer.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawHierarchyTrackingLayer(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CALayer *child = [CALayer layer];
    child.backgroundColor = TGOCTone(2).CGColor;
    child.frame = CGRectMake(8, 8, 24, 24);
    UIView *holder = [[UIView alloc] initWithFrame:canvas.bounds];
    [canvas addSubview:holder];
    [holder.layer addSublayer:child];
    if (mode == 1) {
        [child removeFromSuperlayer];
    } else if (mode == 2) {
        [canvas.layer addSublayer:child];
    }
    TGOCResult(canvas, @"CALayer.superlayer", child.superlayer == holder.layer ? @"holder" : child.superlayer == canvas.layer ? @"canvas" : @"nil");
}
