//
//  Rectangle.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "../../Base/Component/Component.h"

NS_ASSUME_NONNULL_BEGIN

@interface JCFRectangle : JCFComponent

- (instancetype)initWithID:(NSString *)identifier
                      size:(CGSize)size
                     color:(UIColor *)color;

@end

NS_ASSUME_NONNULL_END
