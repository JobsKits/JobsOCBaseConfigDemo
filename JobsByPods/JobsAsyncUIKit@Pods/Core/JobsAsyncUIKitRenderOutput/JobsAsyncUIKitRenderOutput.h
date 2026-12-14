//
//  JobsAsyncUIKitRenderOutput.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import <CoreGraphics/CoreGraphics.h>
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitRenderOutput : NSObject

@property (nonatomic, readonly, nullable) CGImageRef image;
@property (nonatomic, readonly, nullable) id metadata;

/// Only immutable, worker-safe metadata may be passed.
- (instancetype)initWithImage:(nullable CGImageRef)image
                     metadata:(nullable id)metadata NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
