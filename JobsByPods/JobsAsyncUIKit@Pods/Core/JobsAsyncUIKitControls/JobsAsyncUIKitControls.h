//
//  JobsAsyncUIKitControls.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Creates native UIKit hosting controls on the main thread.
@interface JobsAsyncUIKitControls : NSObject

+ (UIView *)view;
+ (UILabel *)label;
+ (UIImageView *)imageView;
+ (UIButton *)button;
+ (UIStackView *)stackView;
+ (UIScrollView *)scrollView;
+ (UITableView *)tableViewWithStyle:(UITableViewStyle)style;
+ (UITableViewCell *)tableCellWithStyle:(UITableViewCellStyle)style reuseIdentifier:(nullable NSString *)reuseIdentifier;
+ (UICollectionView *)collectionViewWithLayout:(UICollectionViewLayout *)layout;
+ (UIViewController *)viewController;
+ (UINavigationController *)navigationControllerWithRoot:(UIViewController *)root;

@end

NS_ASSUME_NONNULL_END
