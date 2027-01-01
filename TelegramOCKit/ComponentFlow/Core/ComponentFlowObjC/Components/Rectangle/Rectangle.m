//
//  Rectangle.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "Rectangle.h"

@implementation JCFRectangle {
    CGSize _size;
    UIColor *_color;
}

- (instancetype)initWithID:(NSString *)identifier
                      size:(CGSize)size
                     color:(UIColor *)color {
    if (self = [super initWithIdentifier:identifier viewClass:UIView.class children:@[]]) {
        _size = size;
        _color = color;
    };return self;
}

- (CGSize)updateView:(UIView *)view
       availableSize:(CGSize)availableSize
               state:(JCFComponentState *)state
             measure:(JCFMeasureChild)measure
               place:(JCFPlaceChild)place {
    view.backgroundColor = _color;
    return CGSizeMake(MIN(availableSize.width, MAX(0, _size.width)),
                      MIN(availableSize.height, MAX(0, _size.height)));
}

@end
