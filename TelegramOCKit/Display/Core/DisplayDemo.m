//
//  DisplayDemo.m
//  TelegramOCDisplay
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCDisplay.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawDisplay(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGFloat diameter = [@[@40, @76, @114][mode] doubleValue];
    CGFloat scale = MAX(1, canvas.traitCollection.displayScale);
    CGFloat x = floor((canvas.bounds.size.width - diameter) * scale / 2) / scale;
    UILabel *dot = TGOCPlace(canvas, @(diameter).stringValue, CGRectMake(x, 77 - diameter / 2, diameter, diameter), mode);
    dot.layer.cornerRadius = diameter / 2;
    NSString *value = [NSString stringWithFormat:@"x = %.2f pt    ·    %.0f px", x, x * scale];
    TGOCPlace(canvas, value, CGRectMake(8, 148, canvas.bounds.size.width - 16, 36), -1);
}
