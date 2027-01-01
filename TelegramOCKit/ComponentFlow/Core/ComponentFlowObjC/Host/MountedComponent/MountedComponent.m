//
//  MountedComponent.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "MountedComponent.h"

@interface JCFComponentState (Mount)

- (instancetype)initWithHost:(JCFComponentHostView *)host;
- (void)invalidate;

@end

@implementation JCFMountedComponent {
    Class _kind;
    Class _viewKind;
    NSString *_identifier;
    __weak JCFComponentHostView *_host;
}

- (instancetype)initWithComponent:(JCFComponent *)component
                             host:(JCFComponentHostView *)host {
    if (self = [super init]) {
        _host = host;
        _kind = component.class;
        _viewKind = component.viewClass;
        _identifier = component.identifier;
        _view = [component makeView];
        if (![_view isKindOfClass:_viewKind] || _view.superview) {
            [NSException raise:NSInvalidArgumentException
                        format:@"%@ must create an unattached %@", _identifier, _viewKind];
        }
        _state = [[JCFComponentState alloc] initWithHost:host];
        _children = @{};
    };return self;
}

- (BOOL)matches:(JCFComponent *)component {
    return _kind == component.class
        && _viewKind == component.viewClass
        && [_identifier isEqualToString:component.identifier];
}

- (void)detach {
    [_state invalidate];
    for (JCFMountedComponent *child in _children.allValues) {
        [child detach];
    }
    [_view removeFromSuperview];
}

- (CGSize)update:(JCFComponent *)component availableSize:(CGSize)availableSize {
    NSArray<JCFComponent *> *items = component.children;
    NSMutableDictionary *remaining = [_children mutableCopy];
    NSMutableDictionary *next = [NSMutableDictionary dictionaryWithCapacity:items.count];
    for (JCFComponent *item in items) {
        JCFMountedComponent *mounted = remaining[item.identifier];
        if (![mounted matches:item]) {
            [mounted detach];
            mounted = [[JCFMountedComponent alloc] initWithComponent:item host:_host];
        }
        [remaining removeObjectForKey:item.identifier];
        next[item.identifier] = mounted;
    }
    for (JCFMountedComponent *child in remaining.allValues) {
        [child detach];
    }
    _children = [next copy];
    NSUInteger index = 0;
    for (JCFComponent *item in items) {
        UIView *childView = _children[item.identifier].view;
        if (_view.subviews.count <= index || _view.subviews[index] != childView) {
            [_view insertSubview:childView atIndex:index];
        }
        index++;
    }
    JCFMeasureChild measure = ^CGSize(NSUInteger i, CGSize size) {
        JCFComponent *item = items[i];
        JCFMountedComponent *mounted = next[item.identifier];
        return [mounted update:item availableSize:size];
    };
    JCFPlaceChild place = ^(NSUInteger i, CGRect frame) {
        JCFMountedComponent *mounted = next[items[i].identifier];
        mounted.view.frame = frame;
    };
    CGSize result = [component updateView:_view
                            availableSize:availableSize
                                    state:_state
                                  measure:measure
                                    place:place];
    if (!isfinite(result.width) || !isfinite(result.height) ||
        result.width < 0 || result.height < 0) {
        [NSException raise:NSInvalidArgumentException
                    format:@"Invalid size for %@: %@", _identifier, NSStringFromCGSize(result)];
    };return result;
}

@end
