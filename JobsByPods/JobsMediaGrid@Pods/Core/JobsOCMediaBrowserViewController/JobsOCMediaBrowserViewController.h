//
//  JobsOCMediaBrowserViewController.h
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaItem.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCMediaBrowserViewController : UIViewController

@property (nonatomic, copy) NSString *previewAccessibilityIdentifier;
@property (nonatomic, readonly) NSUInteger currentIndex;

- (instancetype)initWithItems:(NSArray<JobsOCMediaItem *> *)items initialIndex:(NSUInteger)initialIndex;
- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)bundle NS_UNAVAILABLE;
- (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
