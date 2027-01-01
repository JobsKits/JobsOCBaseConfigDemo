//
//  VStack.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "VStack.h"

@implementation JCFVStack {
    CGFloat _spacing;
}

- (instancetype)initWithID:(NSString *)identifier
                  children:(NSArray<JCFComponent *> *)children
                   spacing:(CGFloat)spacing {
    if (self = [super initWithIdentifier:identifier viewClass:UIView.class children:children]) {
        _spacing = isfinite(spacing) ? MAX(0, spacing) : 0;
    };return self;
}

- (CGSize)updateView:(UIView *)view
       availableSize:(CGSize)availableSize
               state:(JCFComponentState *)state
             measure:(JCFMeasureChild)measure
               place:(JCFPlaceChild)place {
    NSUInteger count = self.children.count;
    NSMutableArray<NSValue *> *sizes = [NSMutableArray arrayWithCapacity:count];
    CGSize total = CGSizeZero;
    for (NSUInteger i = 0; i < count; i++) {
        if (i > 0) {
            total.height += _spacing;
        }
        CGSize child = measure(i, availableSize);
        [sizes addObject:[NSValue valueWithCGSize:child]];
        total.width = MAX(total.width, child.width);
        total.height += child.height;
    }
    CGFloat offset = 0;
    for (NSUInteger i = 0; i < count; i++) {
        CGSize child = sizes[i].CGSizeValue;
        CGFloat x = floor((total.width - child.width) / 2);
        CGFloat y = offset;
        place(i, CGRectMake(x, y, child.width, child.height));
        offset += child.height + _spacing;
    };return total;
}

@end
