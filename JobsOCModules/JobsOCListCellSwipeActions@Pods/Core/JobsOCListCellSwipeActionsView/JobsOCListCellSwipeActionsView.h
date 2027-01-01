//
//  JobsOCListCellSwipeActionsView.h
//  JobsOCListCellSwipeActions
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCListCellSwipeActionsView : UIView

@property (nonatomic, strong, readonly) UIView *contentView;
@property (nonatomic, readonly) BOOL actionsVisible;
@property (nonatomic, copy, nullable) NSString *actionListIdentifier;
@property (nonatomic, copy, nullable) dispatch_block_t didBeginReveal;
@property (nonatomic, copy, nullable) void (^actionVisibilityDidChange)(BOOL visible);

+ (UIButton *)buttonWithTitle:(NSString *)title
                        image:(nullable UIImage *)image
                        color:(UIColor *)color
                   showsTitle:(BOOL)showsTitle
                      handler:(dispatch_block_t)handler;
- (void)configureActionButtons:(NSArray<UIButton *> *)buttons;
- (void)closeActionsAnimated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END
