//
//  Text.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "Text.h"

@implementation JCFText {
    NSString *_text;
    UIFont *_font;
    UIColor *_color;
}

- (instancetype)initWithID:(NSString *)identifier
                      text:(NSString *)text
                      font:(UIFont *)font
                     color:(UIColor *)color {
    if (self = [super initWithIdentifier:identifier viewClass:UILabel.class children:@[]]) {
        _text = [text copy];
        _font = font;
        _color = color;
    };return self;
}

- (CGSize)updateView:(UIView *)view
       availableSize:(CGSize)availableSize
               state:(JCFComponentState *)state
             measure:(JCFMeasureChild)measure
               place:(JCFPlaceChild)place {
    UILabel *label = (UILabel *)view;
    label.numberOfLines = 0;
    label.text = _text;
    label.font = _font;
    label.textColor = _color;
    CGSize fit = [label sizeThatFits:availableSize];
    return CGSizeMake(MIN(availableSize.width, ceil(fit.width)),
                      MIN(availableSize.height, ceil(fit.height)));
}

@end
