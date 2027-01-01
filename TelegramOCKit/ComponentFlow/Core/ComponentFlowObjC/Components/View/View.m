//
//  View.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "View.h"

@implementation JCFView {
    JCFMakeView _factory;
    JCFUpdateView _update;
}

- (instancetype)initWithID:(NSString *)identifier
                 viewClass:(Class)viewClass
                   factory:(nullable JCFMakeView)factory
                    update:(JCFUpdateView)update {
    if (self = [super initWithIdentifier:identifier viewClass:viewClass children:@[]]) {
        if (!update) {
            [NSException raise:NSInvalidArgumentException format:@"View needs an update block"];
        }
        _factory = [factory copy];
        _update = [update copy];
    };return self;
}

- (UIView *)makeView {
    return _factory ? _factory() : [super makeView];
}

- (CGSize)updateView:(UIView *)view
       availableSize:(CGSize)availableSize
               state:(JCFComponentState *)state
             measure:(JCFMeasureChild)measure
               place:(JCFPlaceChild)place {
    return _update(view, availableSize, state);
}

@end
