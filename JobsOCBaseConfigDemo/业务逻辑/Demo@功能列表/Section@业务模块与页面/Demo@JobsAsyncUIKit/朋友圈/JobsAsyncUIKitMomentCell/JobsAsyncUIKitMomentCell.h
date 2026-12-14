//
//  JobsAsyncUIKitMomentCell.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import <UIKit/UIKit.h>

@class JobsAsyncUIKitMomentPost;
@class JobsOCMediaItem;

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitMomentCell : UITableViewCell

@property (nonatomic, copy, nullable) void (^onExpand)(NSString *postID);
@property (nonatomic, copy, nullable) void (^onLike)(NSString *postID);
@property (nonatomic, copy, nullable) void (^onComment)(NSString *postID);
@property (nonatomic, copy, nullable) void (^onMore)(JobsAsyncUIKitMomentCell *cell);
@property (nonatomic, readonly, nullable) NSString *representedPostID;
@property (nonatomic, getter=areActionsVisible) BOOL actionsVisible;

- (void)configureWithPost:(JobsAsyncUIKitMomentPost *)post
               mediaItems:(NSArray<JobsOCMediaItem *> *)mediaItems;
- (void)cancelIfRepresentingPost:(NSString *)postID;
- (void)resumeVisibleTextRendering;
- (BOOL)containsActionsTouch:(UITouch *)touch;

@end

NS_ASSUME_NONNULL_END
