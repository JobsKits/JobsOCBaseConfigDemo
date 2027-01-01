//
//  ZStack.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "../../Base/Component/Component.h"

NS_ASSUME_NONNULL_BEGIN

@interface JCFZStack : JCFComponent

- (instancetype)initWithID:(NSString *)identifier
                  children:(NSArray<JCFComponent *> *)children;

@end

NS_ASSUME_NONNULL_END
