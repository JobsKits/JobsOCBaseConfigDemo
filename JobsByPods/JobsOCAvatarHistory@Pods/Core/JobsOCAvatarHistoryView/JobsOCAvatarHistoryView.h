//
//  JobsOCAvatarHistoryView.h
//  JobsOCAvatarHistory
//
//  Created by Jobs on 2026年11月26日，星期四.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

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

@end

NS_ASSUME_NONNULL_END
