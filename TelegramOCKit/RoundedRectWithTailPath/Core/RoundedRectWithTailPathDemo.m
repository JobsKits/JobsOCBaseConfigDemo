//
//  RoundedRectWithTailPathDemo.m
//  TelegramOCRoundedRectWithTailPath
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCRoundedRectWithTailPath.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawRoundedRectWithTailPath(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGFloat width = canvas.bounds.size.width - 64;
    CGFloat x = 44 + mode * (width - 24) * 0.5;
    UIBezierPath *path = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(32, 36, width, 96) cornerRadius:22];
    [path moveToPoint:CGPointMake(x - 10, 130)];
    [path addLineToPoint:CGPointMake(x, 154)];
    [path addLineToPoint:CGPointMake(x + 10, 130)];
    [path closePath];
    UIView *bubble = [[UIView alloc] initWithFrame:canvas.bounds];
    CAShapeLayer *shape = [CAShapeLayer layer];
    shape.fillColor = TGOCTone(mode).CGColor;
    shape.path = path.CGPath;
    [bubble.layer addSublayer:shape];
    [canvas addSubview:bubble];
}
