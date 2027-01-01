//
//  MountedComponent.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "../ComponentHostView/ComponentHostView.h"

NS_ASSUME_NONNULL_BEGIN

/// 宿主私有的已挂载树。当前描述只在本次更新中使用。
@interface JCFMountedComponent : NSObject

@property(nonatomic, strong, readonly) UIView *view;
@property(nonatomic, strong, readonly) JCFComponentState *state;
@property(nonatomic, copy, readonly) NSDictionary<NSString *, JCFMountedComponent *> *children;

- (instancetype)initWithComponent:(JCFComponent *)component
                             host:(JCFComponentHostView *)host;

- (BOOL)matches:(JCFComponent *)component;
- (void)detach;

- (CGSize)update:(JCFComponent *)component availableSize:(CGSize)availableSize;

@end

NS_ASSUME_NONNULL_END
