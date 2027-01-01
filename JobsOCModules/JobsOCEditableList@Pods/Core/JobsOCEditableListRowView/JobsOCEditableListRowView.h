//
//  JobsOCEditableListRowView.h
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import <UIKit/UIKit.h>
#import "JobsOCListAction.h"

#if __has_include(<JobsOCListCellSwipeActions/JobsOCListCellSwipeActionsView.h>)
#import <JobsOCListCellSwipeActions/JobsOCListCellSwipeActionsView.h>
#else
#import "JobsOCListCellSwipeActionsView.h"
#endif

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCEditableListRowView : JobsOCListCellSwipeActionsView

@property (nonatomic, copy, nullable) void (^didBeginSwipe)(JobsOCEditableListRowView *row);
@property (nonatomic, copy, nullable) dispatch_block_t activate;
@property (nonatomic) BOOL absorbsLongPress;

- (void)configureWithItem:(JobsOCListItem *)item
                 content:(UIView *)content
                checkbox:(nullable UIView *)checkbox
                 checked:(BOOL)checked
                 actions:(NSArray<JobsOCListAction *> *)actions;

@end

NS_ASSUME_NONNULL_END
