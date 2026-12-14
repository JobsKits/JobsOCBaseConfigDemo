//
//  JobsAsyncUIKitRenderOutput.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderOutput.h"

@implementation JobsAsyncUIKitRenderOutput

- (instancetype)initWithImage:(CGImageRef)image metadata:(id)metadata {
    self = [super init];
    if (self) {
        _image = image ? CGImageRetain(image) : NULL;
        _metadata = metadata;
    }
    return self;
}

- (void)dealloc {
    if (_image) {
        CGImageRelease(_image);
    }
}

@end
