//
//  Component.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "../ComponentState/ComponentState.h"

NS_ASSUME_NONNULL_BEGIN

typedef CGSize (^JCFMeasureChild)(NSUInteger index, CGSize availableSize);
typedef void (^JCFPlaceChild)(NSUInteger index, CGRect frame);

/// 不可变描述。标识仅要求在当前父容器下唯一。
@interface JCFComponent : NSObject

@property(nonatomic, copy, readonly) NSString *identifier;
@property(nonatomic, copy, readonly) NSArray<JCFComponent *> *children;
@property(nonatomic, readonly) Class viewClass;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

- (instancetype)initWithIdentifier:(NSString *)identifier
                         viewClass:(Class)viewClass
                          children:(NSArray<JCFComponent *> *)children;

- (UIView *)makeView;

- (CGSize)updateView:(UIView *)view
       availableSize:(CGSize)availableSize
               state:(JCFComponentState *)state
             measure:(JCFMeasureChild)measure
               place:(JCFPlaceChild)place;

@end

NS_ASSUME_NONNULL_END
