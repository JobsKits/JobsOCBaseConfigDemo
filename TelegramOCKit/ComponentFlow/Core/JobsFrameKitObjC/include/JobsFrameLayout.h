//
//  JobsFrameLayout.h
//  JobsFrameKitObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import <CoreGraphics/CoreGraphics.h>
#import <Foundation/Foundation.h>
#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#endif

NS_ASSUME_NONNULL_BEGIN

/// 单次布局的不可变快照。所有 frame 都使用同一个宿主的坐标系。
@interface JobsFrameLayout : NSObject

@property (nonatomic, readonly) CGRect frame;
@property (nonatomic, copy, readonly) NSArray<JobsFrameLayout *> *children;

#if __has_include(<UIKit/UIKit.h>)
/// 仅叶子关联视图。宿主负责持有视图，快照不会阻止复用或释放。
@property (nonatomic, weak, readonly, nullable) UIView *view;

/// 在主线程提交。非正时长或系统开启减弱动态效果时立即生效。
- (void)applyWithDuration:(NSTimeInterval)duration NS_SWIFT_NAME(apply(duration:));
#endif

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
