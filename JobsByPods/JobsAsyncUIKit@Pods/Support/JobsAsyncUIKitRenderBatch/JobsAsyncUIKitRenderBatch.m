//
//  JobsAsyncUIKitRenderBatch.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderBatch.h"

@implementation JobsAsyncUIKitRenderBatch

- (instancetype)init {
    self = [super init];
    if (self) {
        _tasks = [[NSMutableDictionary alloc] init];
        _completions = [[NSMutableDictionary alloc] init];
    }
    return self;
}

@end
