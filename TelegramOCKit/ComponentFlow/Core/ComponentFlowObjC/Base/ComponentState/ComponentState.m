//
//  ComponentState.m
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "ComponentState.h"
#import "../../Host/ComponentHostView/ComponentHostView.h"

@implementation JCFComponentState {
    __weak JCFComponentHostView *_host;
}

- (instancetype)initWithHost:(JCFComponentHostView *)host {
    if (self = [super init]) {
        _host = host;
    };return self;
}

- (void)invalidate {
    _host = nil;
}

- (void)updated:(JCFComponentTransition)transition {
    [_host refresh:transition];
}

@end
