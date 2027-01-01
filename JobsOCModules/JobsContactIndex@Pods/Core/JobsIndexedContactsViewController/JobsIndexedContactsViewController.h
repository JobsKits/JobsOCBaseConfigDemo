//
//  JobsIndexedContactsViewController.h
//  JobsContactIndex
//
//  Created by Jobs on 2026年11月28日，星期六.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsIndexedContactsViewController : UIViewController

@property (nonatomic, copy, nullable) void (^contactSelectionHandler)(NSString *name);

- (instancetype)initWithContacts:(NSArray<NSString *> *)contacts NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithNibName:(nullable NSString *)nibName bundle:(nullable NSBundle *)bundle NS_UNAVAILABLE;
- (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
