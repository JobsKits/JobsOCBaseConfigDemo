//
//  ComponentTransition.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import <UIKit/UIKit.h>

/// 非正时长同步生效，正时长使用 UIKit 的当前状态衔接动画。
typedef struct {
    NSTimeInterval duration;
    UIViewAnimationOptions options;
} JCFComponentTransition;

NS_INLINE JCFComponentTransition JCFImmediate(void) {
    return (JCFComponentTransition){0, 0};
}

NS_INLINE JCFComponentTransition JCFAnimated(NSTimeInterval seconds) {
    return (JCFComponentTransition){seconds,
                                    UIViewAnimationOptionCurveEaseInOut |
                                    UIViewAnimationOptionBeginFromCurrentState |
                                    UIViewAnimationOptionAllowUserInteraction};
}
