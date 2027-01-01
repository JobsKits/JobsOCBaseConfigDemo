//
//  MotionBakeDemo.m
//  TelegramOCMotionBake
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCMotionBake.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawMotionBake(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGFloat duration = 0.25 * (mode + 1);
    UILabel *tile = TGOCPlace(canvas, @"●", CGRectMake(16, 36, 54, 54), mode);
    TGOCPlace(canvas, [NSString stringWithFormat:@"%.2f s", duration], CGRectMake(0, 122, canvas.bounds.size.width, 40), -1);
    [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : duration animations:^{
        tile.center = CGPointMake(canvas.bounds.size.width - 43, 63);
    }];
}
