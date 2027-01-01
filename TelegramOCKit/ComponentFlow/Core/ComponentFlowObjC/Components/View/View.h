//
//  View.h
//  ComponentFlowObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "../../Base/Component/Component.h"

NS_ASSUME_NONNULL_BEGIN

typedef UIView * _Nonnull (^JCFMakeView)(void);
typedef CGSize (^JCFUpdateView)(UIView *view, CGSize availableSize, JCFComponentState *state);

@interface JCFView : JCFComponent

- (instancetype)initWithID:(NSString *)identifier
                 viewClass:(Class)viewClass
                   factory:(nullable JCFMakeView)factory
                    update:(JCFUpdateView)update;

@end

NS_ASSUME_NONNULL_END
