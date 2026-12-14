//
//  JobsOCAvatarHistoryView.h
//  JobsOCAvatarHistory
//
//  Created by Jobs on 2026年11月26日，星期四.
//

#import <UIKit/UIKit.h>

#if __has_include(<JobsOCMediaSourceSheet/JobsOCMediaSourceSheet.h>)
#import <JobsOCMediaSourceSheet/JobsOCMediaSourceSheet.h>
#else
#import "JobsOCMediaSourceSheetViewController.h"
#endif

NS_ASSUME_NONNULL_BEGIN

/// Report a 0–1 fraction, or -1 for an unknown size, then supply a local video URL.
typedef dispatch_block_t _Nullable (^JobsOCAvatarVideoPreparation)(
    NSURL *source, void (^progress)(double), void (^completion)(NSURL * _Nullable));

@interface JobsOCAvatarHistoryItem : NSObject

@property (nonatomic, copy, readonly) NSString *identifier;
@property (nonatomic, strong, readonly) UIImage *image;
@property (nonatomic, copy, readonly, nullable) NSURL *videoURL;

- (instancetype)initWithIdentifier:(NSString *)identifier image:(UIImage *)image;
- (instancetype)initWithIdentifier:(NSString *)identifier
                             image:(UIImage *)image
                          videoURL:(nullable NSURL *)videoURL NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;

@end

@interface JobsOCAvatarHistoryView : UIView

@property (nonatomic, copy, nullable) dispatch_block_t onAvatarTap;
@property (nonatomic, copy, nullable) void (^onLongPressItem)(JobsOCAvatarHistoryItem *item);
@property (nonatomic, copy, nullable) void (^onUserCollapse)(JobsOCAvatarHistoryItem *item);
@property (nonatomic, readonly, getter=isExpanded) BOOL expanded;
@property (nonatomic, readonly) NSInteger selectedPage;
@property (nonatomic, getter=isPlaybackActive) BOOL playbackActive;
@property (nonatomic, getter=isInteractionSuspended) BOOL interactionSuspended;
@property (nonatomic, getter=isAutomaticPagingEnabled) BOOL automaticPagingEnabled;
@property (nonatomic, readonly) BOOL containsVideo;
@property (nonatomic, copy, nullable) NSURL *expansionSoundURL;
@property (nonatomic, copy, nullable) JobsOCAvatarVideoPreparation prepareVideo;
@property (nonatomic, copy, nullable) NSString *videoLoadingTitle;

- (instancetype)initWithPlaceholder:(UIImage *)placeholder NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithFrame:(CGRect)frame NS_UNAVAILABLE;
- (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;

- (void)attachToTableView:(UITableView *)tableView;
- (void)applyItems:(NSArray<JobsOCAvatarHistoryItem *> *)items;
- (void)applyCurrentItem:(nullable JobsOCAvatarHistoryItem *)current
            historyItems:(NSArray<JobsOCAvatarHistoryItem *> *)items;
- (void)tableViewDidScroll;
- (void)tableViewWillEndDraggingWithTargetOffset:(CGPoint *)targetContentOffset;
- (void)collapse;
- (void)showMediaSourceSheetFrom:(UIViewController *)presenter
                   libraryTitle:(NSString *)libraryTitle
                    cameraTitle:(NSString *)cameraTitle
                    cancelTitle:(NSString *)cancelTitle
                      selection:(void (^)(JobsOCMediaSource source))selection;

@end

NS_ASSUME_NONNULL_END
