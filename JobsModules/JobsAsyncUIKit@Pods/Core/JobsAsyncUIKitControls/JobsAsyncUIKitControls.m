//
//  JobsAsyncUIKitControls.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitControls.h"

static void JobsAsyncUIKitCheckControlThread(void) {
    NSCAssert(NSThread.isMainThread, @"Create UIKit controls on the main thread.");
}

@implementation JobsAsyncUIKitControls

+ (UIView *)view {
    JobsAsyncUIKitCheckControlThread();
    return [UIView new];
}

+ (UILabel *)label {
    JobsAsyncUIKitCheckControlThread();
    return [UILabel new];
}

+ (UIImageView *)imageView {
    JobsAsyncUIKitCheckControlThread();
    return [UIImageView new];
}

+ (UIButton *)button {
    JobsAsyncUIKitCheckControlThread();
    return [UIButton buttonWithType:UIButtonTypeSystem];
}

+ (UIStackView *)stackView {
    JobsAsyncUIKitCheckControlThread();
    return [UIStackView new];
}

+ (UIScrollView *)scrollView {
    JobsAsyncUIKitCheckControlThread();
    return [UIScrollView new];
}

+ (UITableView *)tableViewWithStyle:(UITableViewStyle)style {
    JobsAsyncUIKitCheckControlThread();
    return [[UITableView alloc] initWithFrame:CGRectZero style:style];
}

+ (UITableViewCell *)tableCellWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    JobsAsyncUIKitCheckControlThread();
    return [[UITableViewCell alloc] initWithStyle:style reuseIdentifier:reuseIdentifier];
}

+ (UICollectionView *)collectionViewWithLayout:(UICollectionViewLayout *)layout {
    JobsAsyncUIKitCheckControlThread();
    return [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
}

+ (UIViewController *)viewController {
    JobsAsyncUIKitCheckControlThread();
    return [UIViewController new];
}

+ (UINavigationController *)navigationControllerWithRoot:(UIViewController *)root {
    JobsAsyncUIKitCheckControlThread();
    return [[UINavigationController alloc] initWithRootViewController:root];
}

@end
