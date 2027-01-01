//
//  JobsFrameNode.h
//  JobsFrameKitObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "JobsFrameLayout.h"

NS_ASSUME_NONNULL_BEGIN

#if __has_include(<UIKit/UIKit.h>)
typedef NSDirectionalEdgeInsets JobsFrameInsets;
#else
/// 使测量和布局可脱离 UIKit 独立运行。
typedef struct {
    CGFloat top;
    CGFloat leading;
    CGFloat bottom;
    CGFloat trailing;
} JobsFrameInsets;
#endif

typedef NS_ENUM(NSInteger, JobsFrameJustify) {
    JobsFrameJustifyStart,
    JobsFrameJustifyCenter,
    JobsFrameJustifyEnd,
    JobsFrameJustifySpaceBetween,
};

typedef NS_ENUM(NSInteger, JobsFrameAlign) {
    JobsFrameAlignStart,
    JobsFrameAlignCenter,
    JobsFrameAlignEnd,
    JobsFrameAlignStretch,
};

/// 返回约束内的自然尺寸。布局可能以不同宽度重复测量，回调应无副作用。
typedef CGSize (^JobsFrameMeasure)(CGSize available);
@class JobsFrameNode;
typedef JobsFrameNode * _Nonnull (^JobsFrameScalarBlock)(CGFloat value);
typedef JobsFrameNode * _Nonnull (^JobsFramePaddingBlock)(JobsFrameInsets insets);
typedef JobsFrameNode * _Nonnull (^JobsFrameJustifyBlock)(JobsFrameJustify value);
typedef JobsFrameNode * _Nonnull (^JobsFrameAlignBlock)(JobsFrameAlign value);

/// 可复用的虚拟布局树。构造后不改变父子关系，复制时共享子节点。
@interface JobsFrameNode : NSObject <NSCopying>

+ (instancetype)row:(NSArray<JobsFrameNode *> *)children NS_SWIFT_NAME(row(_:));
+ (instancetype)column:(NSArray<JobsFrameNode *> *)children NS_SWIFT_NAME(column(_:));
/// 叠层以水平方向为主轴。视图的前后顺序由宿主决定。
+ (instancetype)overlay:(NSArray<JobsFrameNode *> *)children NS_SWIFT_NAME(overlay(_:));
+ (instancetype)spacer:(CGFloat)weight NS_SWIFT_NAME(spacer(_:));
+ (instancetype)measured:(JobsFrameMeasure)measure NS_SWIFT_NAME(measured(_:));

#if __has_include(<UIKit/UIKit.h>)
/// 叶子以 sizeThatFits: 测量。使用前将各视图加入同一个宿主。
+ (instancetype)leaf:(UIView *)view NS_SWIFT_NAME(leaf(_:));
+ (instancetype)leaf:(UIView *)view measure:(JobsFrameMeasure)measure NS_SWIFT_NAME(leaf(_:measure:));
#endif

@property (nonatomic, copy, readonly) NSArray<JobsFrameNode *> *children;
@property (nonatomic) JobsFrameInsets padding;
@property (nonatomic) CGFloat spacing;
/// 默认 -1 表示自适应，0 是有效的固定尺寸。显式尺寸包含内边距。
@property (nonatomic) CGFloat width;
@property (nonatomic) CGFloat height;
/// 行、列优先分配固定和自然尺寸，再按权重分配剩余空间。主轴固定值优先。
@property (nonatomic) CGFloat weight;
@property (nonatomic) JobsFrameJustify justify;
@property (nonatomic) JobsFrameAlign align;

- (JobsFramePaddingBlock _Nonnull)byPadding;
- (JobsFrameScalarBlock _Nonnull)bySpacing;
- (JobsFrameScalarBlock _Nonnull)byWidth;
- (JobsFrameScalarBlock _Nonnull)byHeight;
- (JobsFrameScalarBlock _Nonnull)byWeight;
- (JobsFrameJustifyBlock _Nonnull)byJustify;
- (JobsFrameAlignBlock _Nonnull)byAlign;

/// 返回自然尺寸，不修改视图。可使用 CGFLOAT_MAX 表示某个方向不受限。
- (CGSize)measureIn:(CGSize)available NS_SWIFT_NAME(measure(in:));

/// 排版填满给定矩形，显式根尺寸可缩小它。scale 为 0 时保留亚像素精度。
- (JobsFrameLayout *)layoutInBounds:(CGRect)bounds
                             scale:(CGFloat)scale
                       rightToLeft:(BOOL)rightToLeft NS_SWIFT_NAME(layout(in:scale:rightToLeft:));

#if __has_include(<UIKit/UIKit.h>)
/// 读取宿主的 bounds、可选安全区、显示比例和书写方向，排版后一次性提交。
- (JobsFrameLayout *)updateInView:(UIView *)host
                         safeArea:(BOOL)safeArea
                         duration:(NSTimeInterval)duration NS_SWIFT_NAME(update(in:safeArea:duration:));
#endif

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
