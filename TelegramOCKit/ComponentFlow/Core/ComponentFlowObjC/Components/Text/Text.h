//
//  Text.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "../../Base/Component/Component.h"

NS_ASSUME_NONNULL_BEGIN

@interface JCFText : JCFComponent

- (instancetype)initWithID:(NSString *)identifier
                      text:(NSString *)text
                      font:(UIFont *)font
                     color:(UIColor *)color;

@end

NS_ASSUME_NONNULL_END
