//
//  ComponentState.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "../ComponentTransition/ComponentTransition.h"

NS_ASSUME_NONNULL_BEGIN

/// 生命周期与挂载实例一致。状态变化后在主线程请求宿主重新测量。
@interface JCFComponentState : NSObject

@property(nonatomic, strong, nullable) id value;

- (void)updated:(JCFComponentTransition)transition;

@end

NS_ASSUME_NONNULL_END
