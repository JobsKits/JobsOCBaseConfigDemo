//
//  JobsOCListDeleteConfirmation.h
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCListDeleteConfirmation : UIViewController

- (instancetype)initWithTitle:(NSString *)title
                  deleteTitle:(NSString *)deleteTitle
                  cancelTitle:(NSString *)cancelTitle
                      confirm:(dispatch_block_t)confirm;

@end

NS_ASSUME_NONNULL_END
