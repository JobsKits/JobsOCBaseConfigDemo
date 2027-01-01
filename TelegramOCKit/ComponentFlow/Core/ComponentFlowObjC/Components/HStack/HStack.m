//
//  HStack.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "HStack.h"

@implementation JCFHStack {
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
            // 剩余不足一个间距时，优先保留已经测量的内容。
            total.width += MIN(_spacing, MAX(0, availableSize.width - total.width));
        }
        CGFloat remaining = MAX(0, availableSize.width - total.width);
        CGSize child = measure(i, CGSizeMake(remaining, availableSize.height));
        [sizes addObject:[NSValue valueWithCGSize:child]];
        total.width += child.width;
        total.height = MAX(total.height, child.height);
    }
    CGFloat offset = 0;
    for (NSUInteger i = 0; i < count; i++) {
        CGSize child = sizes[i].CGSizeValue;
        CGFloat x = offset;
        CGFloat y = floor((total.height - child.height) / 2);
        place(i, CGRectMake(x, y, child.width, child.height));
        offset += child.width;
        offset += MIN(_spacing, MAX(0, availableSize.width - offset));
    };return total;
}

@end
