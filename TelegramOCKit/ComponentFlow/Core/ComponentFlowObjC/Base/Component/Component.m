//
//  Component.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "Component.h"

@implementation JCFComponent

- (instancetype)initWithIdentifier:(NSString *)identifier
                         viewClass:(Class)viewClass
                          children:(NSArray<JCFComponent *> *)children {
    if (self = [super init]) {
        if (!identifier.length || ![viewClass isSubclassOfClass:UIView.class]) {
            [NSException raise:NSInvalidArgumentException format:@"Invalid component %@", identifier];
        }
        NSMutableSet *seen = [NSMutableSet setWithCapacity:children.count];
        for (JCFComponent *item in children) {
            if ([seen containsObject:item.identifier]) {
                [NSException raise:NSInvalidArgumentException
                            format:@"Duplicate id %@ in %@", item.identifier, identifier];
            }
            [seen addObject:item.identifier];
        }
        _identifier = [identifier copy];
        _viewClass = viewClass;
        _children = [children copy];
    };return self;
}

- (UIView *)makeView {
    return [[self.viewClass alloc] initWithFrame:CGRectZero];
}

- (CGSize)updateView:(UIView *)view
       availableSize:(CGSize)availableSize
               state:(JCFComponentState *)state
             measure:(JCFMeasureChild)measure
               place:(JCFPlaceChild)place {
    return [view sizeThatFits:availableSize];
}

@end
