//
//  JobsFrameLayout.m
//  JobsFrameKitObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "JobsFrameLayout.h"

@implementation JobsFrameLayout

- (instancetype)initWithFrame:(CGRect)frame
                     children:(NSArray<JobsFrameLayout *> *)children
                       target:(id)target {
    if (self = [super init]) {
        _frame = frame;
        _children = children.copy;
#if __has_include(<UIKit/UIKit.h>)
        _view = target;
#endif
    };return self;
}

#if __has_include(<UIKit/UIKit.h>)

- (void)commitFrames {
    UIView *view = self.view;
    if (view) {
        if (CGAffineTransformIsIdentity(view.transform)) {
            if (!CGRectEqualToRect(view.frame, self.frame)) {
                view.frame = self.frame;
            }
        } else {
            // 有变换时 frame 未定义，保留锚点、滚动偏移及原有变换。
            CGPoint anchor = view.layer.anchorPoint;
            view.bounds = (CGRect){view.bounds.origin, self.frame.size};
            view.center = CGPointMake(self.frame.origin.x + anchor.x * self.frame.size.width,
                                      self.frame.origin.y + anchor.y * self.frame.size.height);
        }
    }
    for (JobsFrameLayout *child in self.children) {
        [child commitFrames];
    }
}

- (void)applyWithDuration:(NSTimeInterval)duration {
    NSAssert(NSThread.isMainThread, @"请在主线程更新视图");
    void (^changes)(void) = ^{
        [self commitFrames];
    };
    if (!isfinite(duration) || duration <= 0 || UIAccessibilityIsReduceMotionEnabled()) {
        [UIView performWithoutAnimation:changes];
        return;
    }
    [UIView animateWithDuration:duration
                          delay:0
                        options:UIViewAnimationOptionBeginFromCurrentState |
                                UIViewAnimationOptionAllowUserInteraction |
                                UIViewAnimationOptionCurveEaseInOut
                     animations:changes
                     completion:nil];
}

#endif

@end
