//
//  JobsOCMediaPage.h
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaItem.h"

@class AVPlayer;

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCMediaPage : UIView

@property (nonatomic, readonly) CGFloat zoomScale;
@property (nonatomic, copy, nullable) void (^imageDidLoad)(CGSize sourceSize);

- (instancetype)initWithItem:(JobsOCMediaItem *)item;
- (void)loadImageIfNeeded;
- (void)unloadImage;
- (void)showPlayer:(nullable AVPlayer *)player;

@end

NS_ASSUME_NONNULL_END
