//
//  JobsAsyncUIKitControls+System.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

#import "JobsAsyncUIKitControls.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitControls (System)
+ (UINavigationBar *)navigationBar;
+ (UITabBar *)tabBar;
+ (UIToolbar *)toolbar;
+ (UINavigationItem *)navigationItem;
+ (UITabBarItem *)tabBarItem;
+ (UIBarButtonItem *)barButtonItemWithTitle:(NSString *)title style:(UIBarButtonItemStyle)style target:(id)target action:(SEL)action;
+ (UIBarButtonItem *)barButtonItemWithSystemItem:(UIBarButtonSystemItem)item target:(nullable id)target action:(nullable SEL)action;
+ (UISearchController *)searchControllerWithResults:(nullable UIViewController *)results;
+ (UIAlertController *)alertWithTitle:(NSString *)title message:(NSString *)message;
+ (UIActivityViewController *)activityControllerWithItems:(NSArray *)items;
+ (UIColorPickerViewController *)colorPicker;
+ (UIFontPickerViewController *)fontPickerWithConfiguration:(UIFontPickerViewControllerConfiguration *)configuration;
+ (UIImagePickerController *)imagePicker;
+ (UIDocumentPickerViewController *)documentPickerForTypes:(NSArray<UTType *> *)types asCopy:(BOOL)asCopy;
@end

NS_ASSUME_NONNULL_END
