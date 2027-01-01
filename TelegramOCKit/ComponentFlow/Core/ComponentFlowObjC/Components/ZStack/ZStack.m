//
//  ZStack.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "ZStack.h"

@implementation JCFZStack

- (instancetype)initWithID:(NSString *)identifier
                  children:(NSArray<JCFComponent *> *)children {
    return [super initWithIdentifier:identifier viewClass:UIView.class children:children];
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
        CGSize child = measure(i, availableSize);
        [sizes addObject:[NSValue valueWithCGSize:child]];
        total.width = MAX(total.width, child.width);
        total.height = MAX(total.height, child.height);
    }
    for (NSUInteger i = 0; i < count; i++) {
        CGSize child = sizes[i].CGSizeValue;
        CGFloat x = floor((total.width - child.width) / 2);
        CGFloat y = floor((total.height - child.height) / 2);
        place(i, CGRectMake(x, y, child.width, child.height));
    };return total;
}

@end
