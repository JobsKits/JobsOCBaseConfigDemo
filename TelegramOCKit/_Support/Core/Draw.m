//
//  Draw.m
//  TelegramOCSupport
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCSupport.h"

UIColor *TGOCInk(void) {
    return [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *traits) {
        return [UIColor colorWithWhite:traits.userInterfaceStyle == UIUserInterfaceStyleDark ? 0.78 : 0.32 alpha:1];
    }];
}

UIColor *TGOCTone(NSInteger index) {
    NSArray *colors = @[@0x1363ad, @0x00776a, @0x7044b2, @0xb55121, @0x9d3973, @0x335794];
    NSInteger rgb = [colors[index % colors.count] integerValue];
    return [UIColor colorWithRed:((rgb >> 16) & 255) / 255.
                           green:((rgb >> 8) & 255) / 255.
                            blue:(rgb & 255) / 255.
                           alpha:1];
}

UILabel *TGOCLabel(NSString *text, CGFloat size, BOOL strong) {
    UILabel *label = [[UILabel alloc] initWithFrame:CGRectZero];
    UIFont *font = [UIFont systemFontOfSize:size weight:strong ? UIFontWeightSemibold : UIFontWeightRegular];
    label.font = [UIFontMetrics.defaultMetrics scaledFontForFont:font maximumPointSize:size * 1.5];
    label.adjustsFontForContentSizeCategory = YES;
    label.textColor = strong ? UIColor.labelColor : TGOCInk();
    label.numberOfLines = 0;
    label.text = text;
    return label;
}

UILabel *TGOCPlace(UIView *canvas, NSString *text, CGRect frame, NSInteger color) {
    UILabel *label = TGOCLabel(text, 17, YES);
    label.frame = frame;
    label.adjustsFontSizeToFitWidth = YES;
    label.minimumScaleFactor = 0.45;
    label.textAlignment = NSTextAlignmentCenter;
    if (color >= 0) {
        label.backgroundColor = TGOCTone(color);
        label.textColor = UIColor.whiteColor;
        label.layer.cornerRadius = MIN(12, frame.size.height * 0.3);
        label.clipsToBounds = YES;
    }
    [canvas addSubview:label];
    return label;
}

void TGOCResult(UIView *canvas, NSString *input, NSString *output) {
    CGFloat width = canvas.bounds.size.width;
    UILabel *title = TGOCPlace(canvas, input, CGRectMake(14, 10, width - 28, 64), -1);
    title.textColor = TGOCInk();
    title.font = [UIFont monospacedSystemFontOfSize:15 weight:UIFontWeightMedium];
    TGOCPlace(canvas, @"↓", CGRectMake(0, 73, width, 23), -1);
    TGOCPlace(canvas, output, CGRectMake(16, 107, width - 32, 74), 0);
}

void TGOCGrid(UIView *canvas, NSInteger count, NSInteger columns, CGFloat gap) {
    NSInteger rows = (count + columns - 1) / columns;
    CGFloat w = (canvas.bounds.size.width - 32 - (columns - 1) * gap) / columns;
    CGFloat h = (canvas.bounds.size.height - 32 - (rows - 1) * gap) / rows;
    for (NSInteger index = 0; index < count; index++) {
        CGFloat x = 16 + (w + gap) * (index % columns);
        CGFloat y = 16 + (h + gap) * (index / columns);
        TGOCPlace(canvas, @(index + 1).stringValue, CGRectMake(x, y, w, h), index);
    }
}

void TGOCGraph(UIView *canvas, NSArray<NSNumber *> *values) {
    CGFloat peak = MAX(1, [[values valueForKeyPath:@"@max.self"] doubleValue]);
    CGFloat width = (canvas.bounds.size.width - 32) / values.count;
    for (NSInteger i = 0; i < values.count; i++) {
        CGFloat height = values[i].doubleValue / peak * 124;
        CGRect box = CGRectMake(16 + width * i, 173 - height, width - 5, height);
        TGOCPlace(canvas, @"", box, i);
        TGOCPlace(canvas, values[i].stringValue, CGRectMake(box.origin.x, box.origin.y - 30, box.size.width, 26), -1);
    }
}
