//
//  JobsOCMediaGridView.h
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaItem.h"

NS_ASSUME_NONNULL_BEGIN

/// UI and mutation APIs are used on the main thread.
@interface JobsOCMediaGridView : UIView

@property (nonatomic, copy) NSArray<JobsOCMediaItem *> *items;
@property (nonatomic, getter=isEditing) BOOL editing;
@property (nonatomic) CGFloat spacing;
@property (nonatomic, weak, nullable) UIViewController *presenter;
@property (nonatomic, copy) NSString *accessibilityIdentifierPrefix;
@property (nonatomic, copy) NSString *previewAccessibilityIdentifier;
@property (nonatomic, copy, nullable) void (^onItemsChanged)(NSArray<JobsOCMediaItem *> *items);
@property (nonatomic, copy, nullable) void (^onSelectionError)(NSError *error);
@property (nonatomic, readonly) NSUInteger visibleSlotCount;

/// Appends accepted items in selection order and returns their count.
- (NSUInteger)insertItems:(NSArray<JobsOCMediaItem *> *)items;
- (BOOL)moveItemAtIndex:(NSUInteger)source toIndex:(NSUInteger)destination;
- (BOOL)removeItemAtIndex:(NSUInteger)index;

/// Subclass hooks for the static-image rendering layer.
- (UIView *)makeStaticThumbnailView;
- (void)configureStaticThumbnail:(UIView *)view withItem:(nullable JobsOCMediaItem *)item;

@end

NS_ASSUME_NONNULL_END
