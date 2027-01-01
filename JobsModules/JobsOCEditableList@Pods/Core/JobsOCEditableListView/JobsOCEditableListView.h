//
//  JobsOCEditableListView.h
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import <UIKit/UIKit.h>
#import "JobsOCEditableListModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCEditableListView : UIView

- (instancetype)initWithModel:(JobsOCEditableListModel *)model presenter:(UIViewController *)presenter;
- (void)reloadItems:(NSArray<JobsOCListItem *> *)items;
- (void)useCollectionView:(BOOL)useCollectionView;

@end

NS_ASSUME_NONNULL_END
