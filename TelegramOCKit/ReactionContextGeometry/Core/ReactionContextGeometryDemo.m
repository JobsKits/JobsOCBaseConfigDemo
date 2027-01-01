//
//  ReactionContextGeometryDemo.m
//  TelegramOCReactionContextGeometry
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCReactionContextGeometry.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawReactionContextGeometry(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGFloat width = canvas.bounds.size.width;
    CGFloat touch = 22 + mode * (width - 44) / 2;
    CGFloat bar = MIN(212, width - 32);
    CGFloat x = MAX(16, MIN(touch - bar / 2, width - bar - 16));
    TGOCPlace(canvas, @"👍  ❤️  🔥  🎉", CGRectMake(x, 42, bar, 50), 0);
    TGOCPlace(canvas, @"▴", CGRectMake(touch - 12, 94, 24, 28), -1);
    TGOCPlace(canvas, [NSString stringWithFormat:@"x = %.0f", touch], CGRectMake(0, 134, width, 42), -1);
}
