//
//  VStack.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "../../Base/Component/Component.h"

NS_ASSUME_NONNULL_BEGIN

@interface JCFVStack : JCFComponent

- (instancetype)initWithID:(NSString *)identifier
                  children:(NSArray<JCFComponent *> *)children
                   spacing:(CGFloat)spacing;

@end

NS_ASSUME_NONNULL_END
