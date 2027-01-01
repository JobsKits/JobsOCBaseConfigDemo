//
//  ComponentHostView.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "../../Base/Component/Component.h"

NS_ASSUME_NONNULL_BEGIN

/// 宿主自身尺寸由调用方设置，内容从宿主坐标原点开始排布。
@interface JCFComponentHostView : UIView

@property(nonatomic, strong, readonly, nullable) UIView *contentView;
@property(nonatomic, strong, readonly, nullable) JCFComponent *component;
@property(nonatomic, readonly) CGSize contentSize;
@property(nonatomic, copy, nullable) void (^sizeChanged)(CGSize size);

- (CGSize)update:(nullable JCFComponent *)component
   availableSize:(CGSize)availableSize
      transition:(JCFComponentTransition)transition;

- (CGSize)refresh:(JCFComponentTransition)transition;

/// 路径相对于根组件，空数组表示根组件本身。
- (nullable UIView *)viewForPath:(NSArray<NSString *> *)path;
- (nullable JCFComponentState *)stateForPath:(NSArray<NSString *> *)path;

@end

NS_ASSUME_NONNULL_END
