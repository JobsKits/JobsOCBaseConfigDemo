//
//  JobsAsyncUIKitControls+System.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitControls+System.h"

@implementation JobsAsyncUIKitControls (System)

+ (UINavigationBar *)navigationBar {
    return [UINavigationBar new];
}

+ (UITabBar *)tabBar {
    return [UITabBar new];
}

+ (UIToolbar *)toolbar {
    return [UIToolbar new];
}

+ (UINavigationItem *)navigationItem {
    return [UINavigationItem new];
}

+ (UITabBarItem *)tabBarItem {
    return [UITabBarItem new];
}

+ (UIBarButtonItem *)barButtonItemWithTitle:(NSString *)title style:(UIBarButtonItemStyle)style target:(id)target action:(SEL)action {
    return [[UIBarButtonItem alloc] initWithTitle:title style:style target:target action:action];
}

+ (UIBarButtonItem *)barButtonItemWithSystemItem:(UIBarButtonSystemItem)item target:(nullable id)target action:(nullable SEL)action {
    return [[UIBarButtonItem alloc] initWithBarButtonSystemItem:item target:target action:action];
}

+ (UISearchController *)searchControllerWithResults:(nullable UIViewController *)results {
    return [[UISearchController alloc] initWithSearchResultsController:results];
}

+ (UIAlertController *)alertWithTitle:(NSString *)title message:(NSString *)message {
    return [UIAlertController alertControllerWithTitle:title message:message preferredStyle:UIAlertControllerStyleAlert];
}

+ (UIActivityViewController *)activityControllerWithItems:(NSArray *)items {
    return [[UIActivityViewController alloc] initWithActivityItems:items applicationActivities:nil];
}

+ (UIColorPickerViewController *)colorPicker {
    return [UIColorPickerViewController new];
}

+ (UIFontPickerViewController *)fontPickerWithConfiguration:(UIFontPickerViewControllerConfiguration *)configuration {
    return [[UIFontPickerViewController alloc] initWithConfiguration:configuration];
}

+ (UIImagePickerController *)imagePicker {
    return [UIImagePickerController new];
}

+ (UIDocumentPickerViewController *)documentPickerForTypes:(NSArray<UTType *> *)types asCopy:(BOOL)asCopy {
    return [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:types asCopy:asCopy];
}

@end
