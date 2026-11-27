//
//  IrregularBtn.m
//  JobsBaseUI
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "IrregularBtn.h"

@interface IrregularBtn ()

Prop_strong()CAShapeLayer *polygonMask;

@end

@implementation IrregularBtn

- (void)layoutSubviews {
    [super layoutSubviews];
    if (!_polygonMask) {
        _polygonMask = jobsMakeCAShapeLayer(^(__kindof CAShapeLayer * _Nullable layer) {
            layer.byFillRule(kCAFillRuleNonZero);
        });
        self.layer.byMask(_polygonMask);
    }
    UIBezierPath *path = UIBezierPath.bezierPath;
    if (self.pointMutArr.count >= 3) {
        [path moveToPoint:self.pointMutArr.firstObject.CGPointValue];
        for (NSUInteger index = 1; index < self.pointMutArr.count; index++) {
            [path addLineToPoint:self.pointMutArr[index].CGPointValue];
        }
        [path closePath];
    }
    _polygonMask
        .byPath(path.CGPath)
        .byFrame(self.bounds);
}

- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    if (![super pointInside:point withEvent:event]) return NO;
    CGPathRef path = _polygonMask.path;
    return path && CGPathContainsPoint(path, NULL, point, false);
}

- (NSMutableArray<NSValue *> *)pointMutArr {
    if (!_pointMutArr) {
        _pointMutArr = NSMutableArray.array;
    }
    return _pointMutArr;
}

@end
