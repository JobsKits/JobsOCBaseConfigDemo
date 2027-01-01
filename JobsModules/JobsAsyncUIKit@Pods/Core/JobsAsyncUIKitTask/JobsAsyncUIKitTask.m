//
//  JobsAsyncUIKitTask.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitTask.h"

@implementation JobsAsyncUIKitTask {
    NSLock *_lock;
    BOOL _cancelled;
    dispatch_block_t _cancellationAction;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _lock = [[NSLock alloc] init];
    }
    return self;
}

- (BOOL)isCancelled {
    [_lock lock];
    BOOL cancelled = _cancelled;
    [_lock unlock];
    return cancelled;
}

- (void)cancel {
    [_lock lock];
    _cancelled = YES;
    dispatch_block_t action = _cancellationAction;
    _cancellationAction = nil;
    [_lock unlock];

    if (action) {
        action();
    }
}

- (void)jobs_setCancellationAction:(nullable dispatch_block_t)action {
    [_lock lock];
    BOOL cancelled = _cancelled;
    if (!cancelled) {
        _cancellationAction = [action copy];
    }
    [_lock unlock];

    if (cancelled && action) {
        action();
    }
}

@end
