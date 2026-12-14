//
//  JobsAsyncUIKitShapeView.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitShapeView.h"

@implementation JobsAsyncUIKitShapeView {
    UIBezierPath *_path;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        _fillColor = UIColor.clearColor;
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        _fillColor = UIColor.clearColor;
    }
    return self;
}

- (void)setFillColor:(UIColor *)fillColor {
    _fillColor = fillColor;
    [self setNeedsAsyncRender];
}

- (void)setEndColor:(UIColor *)endColor {
    _endColor = endColor;
    [self setNeedsAsyncRender];
}

- (void)setStrokeColor:(UIColor *)strokeColor {
    _strokeColor = strokeColor;
    [self setNeedsAsyncRender];
}

- (void)setLineWidth:(CGFloat)lineWidth {
    _lineWidth = lineWidth;
    [self setNeedsAsyncRender];
}

- (void)setCornerRadius:(CGFloat)cornerRadius {
    _cornerRadius = cornerRadius;
    [self setNeedsAsyncRender];
}

- (void)setPath:(UIBezierPath *)path {
    _path = [path copy];
    [self setNeedsAsyncRender];
}

- (UIBezierPath *)path {
    return [_path copy];
}

- (JobsAsyncUIKitRenderWork)newRenderWorkForSize:(CGSize)size scale:(CGFloat)scale {
    UITraitCollection *traits = self.traitCollection;
    id fill = (__bridge id)[self.fillColor resolvedColorWithTraitCollection:traits].CGColor;
    id end = (__bridge id)[self.endColor resolvedColorWithTraitCollection:traits].CGColor;
    id stroke = (__bridge id)[self.strokeColor resolvedColorWithTraitCollection:traits].CGColor;
    id customPath = _path ? CFBridgingRelease(CGPathCreateCopy(_path.CGPath)) : nil;
    CGFloat requestedLineWidth = self.lineWidth;
    CGFloat requestedCornerRadius = self.cornerRadius;

    return ^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        if (isCancelled()) {
            return nil;
        }

        CGContextRef context = JobsAsyncUIKitCreateBitmapContext(size, scale);
        if (!context) {
            return nil;
        }
        CGContextTranslateCTM(context, 0, size.height);
        CGContextScaleCTM(context, 1, -1);

        CGFloat shortSide = MIN(size.width, size.height);
        CGFloat lineWidth = isfinite(requestedLineWidth) ? MAX(0, MIN(shortSide, requestedLineWidth)) : 0;
        CGRect rect = CGRectInset((CGRect){CGPointZero, size}, lineWidth / 2, lineWidth / 2);
        CGFloat radius = isfinite(requestedCornerRadius)
            ? MAX(0, MIN(MIN(rect.size.width, rect.size.height) / 2, requestedCornerRadius)) : 0;

        CGPathRef path = customPath ? (__bridge CGPathRef)customPath
            : CGPathCreateWithRoundedRect(rect, radius, radius, NULL);
        CGContextAddPath(context, path);
        if (fill && end) {
            CGColorSpaceRef colors = CGColorSpaceCreateWithName(kCGColorSpaceSRGB);
            NSArray *gradientColors = @[fill, end];
            CGGradientRef gradient = CGGradientCreateWithColors(colors, (__bridge CFArrayRef)gradientColors, NULL);
            if (gradient) {
                CGContextSaveGState(context);
                CGContextClip(context);
                CGContextDrawLinearGradient(context, gradient, CGPointZero,
                                            CGPointMake(size.width, size.height), 0);
                CGContextRestoreGState(context);
                CGGradientRelease(gradient);
            }
            CGColorSpaceRelease(colors);
        } else if (fill) {
            CGContextSetFillColorWithColor(context, (__bridge CGColorRef)fill);
            CGContextFillPath(context);
        }
        if (stroke && lineWidth > 0) {
            CGContextBeginPath(context);
            CGContextAddPath(context, path);
            CGContextSetLineWidth(context, lineWidth);
            CGContextSetStrokeColorWithColor(context, (__bridge CGColorRef)stroke);
            CGContextStrokePath(context);
        }
        if (!customPath) {
            CGPathRelease(path);
        }

        CGImageRef image = isCancelled() ? NULL : CGBitmapContextCreateImage(context);
        CGContextRelease(context);
        JobsAsyncUIKitRenderOutput *output = image ? [[JobsAsyncUIKitRenderOutput alloc] initWithImage:image metadata:nil] : nil;
        if (image) {
            CGImageRelease(image);
        }
        return output;
    };
}

@end
