//
//  JobsAsyncUIKitSystemComponentSamples.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitSystemComponentSamples : NSObject
<UITabBarDelegate, UISearchResultsUpdating, UIColorPickerViewControllerDelegate, UIFontPickerViewControllerDelegate,
 UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIDocumentPickerDelegate>

@property (nonatomic, weak) UIViewController *controller;
@property (nonatomic, weak) UIStackView *stack;
@property (nonatomic, strong) UISearchController *search;
@property (nonatomic, strong) UITabBarItem *inbox;

- (void)mount:(UIView *)view height:(CGFloat)height;
- (void)mountButton:(NSString *)title action:(SEL)selector;
- (void)showOutput:(NSString *)text;

+ (BOOL)installDemoNamed:(NSString *)name
            inController:(UIViewController *)controller
             contentStack:(UIStackView *)stack;

@end

NS_ASSUME_NONNULL_END
