//
//  ComponentHostView.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "ComponentHostView.h"
#import "../MountedComponent/MountedComponent.h"

@implementation JCFComponentHostView {
    JCFMountedComponent *_root;
    CGSize _available;
    BOOL _updating;
}

- (UIView *)contentView {
    return _root.view;
}

- (JCFMountedComponent *)nodeForPath:(NSArray<NSString *> *)path {
    JCFMountedComponent *node = _root;
    for (NSString *identifier in path) {
        node = node.children[identifier];
    };return node;
}

- (UIView *)viewForPath:(NSArray<NSString *> *)path {
    return [self nodeForPath:path].view;
}

- (JCFComponentState *)stateForPath:(NSArray<NSString *> *)path {
    return [self nodeForPath:path].state;
}

- (CGSize)refresh:(JCFComponentTransition)transition {
    return [self update:_component availableSize:_available transition:transition];
}

- (CGSize)update:(JCFComponent *)component
   availableSize:(CGSize)availableSize
      transition:(JCFComponentTransition)transition {
    if (!NSThread.isMainThread || _updating) {
        [NSException raise:NSInternalInconsistencyException
                    format:@"Component updates require a non-reentrant main thread call"];
    }
    if (!isfinite(availableSize.width) || !isfinite(availableSize.height)
        || availableSize.width < 0 || availableSize.height < 0) {
        [NSException raise:NSInvalidArgumentException format:@"Invalid available size"];
    }
    CGSize oldSize = _contentSize;
    _updating = YES;
    @try {
        _available = availableSize;
        _component = component;
        if (!component || ![_root matches:component]) {
            [_root detach];
            _root = nil;
            if (component) {
                _root = [[JCFMountedComponent alloc] initWithComponent:component host:self];
                [self addSubview:_root.view];
            }
        }
        void (^apply)(void) = ^{
            self->_contentSize = component
                ? [self->_root update:component availableSize:availableSize]
                : CGSizeZero;
            self->_root.view.frame = (CGRect){CGPointZero, self->_contentSize};
        };
        if (transition.duration > 0 && isfinite(transition.duration)) {
            [UIView animateWithDuration:transition.duration
                                  delay:0
                                options:transition.options
                             animations:apply
                             completion:nil];
        } else {
            [UIView performWithoutAnimation:apply];
        }
    } @finally {
        _updating = NO;
    }
    if (_sizeChanged && !CGSizeEqualToSize(oldSize, _contentSize)) {
        _sizeChanged(_contentSize);
    };return _contentSize;
}

@end
