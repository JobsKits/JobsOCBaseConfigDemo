//
//  JobsAsyncUIKitShapeView.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderView.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitShapeView : JobsAsyncUIKitRenderView

@property (nonatomic, strong) UIColor *fillColor;
@property (nonatomic, strong, nullable) UIColor *endColor;
@property (nonatomic, strong, nullable) UIColor *strokeColor;
@property (nonatomic) CGFloat lineWidth;
@property (nonatomic) CGFloat cornerRadius;
@property (nonatomic, copy, nullable) UIBezierPath *path;

@end

NS_ASSUME_NONNULL_END
