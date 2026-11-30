//
//  JobsOCEditableListModel.h
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import <UIKit/UIKit.h>
#import "JobsOCListItem.h"
#import "JobsOCListAction.h"

NS_ASSUME_NONNULL_BEGIN

typedef UIView *_Nonnull (^JobsOCListRowBuilder)(JobsOCListItem *item);
typedef UIView *_Nonnull (^JobsOCListCheckboxBuilder)(JobsOCListItem *item, BOOL checked);
typedef NSArray<JobsOCListAction *> *_Nullable (^JobsOCListSwipeProvider)(JobsOCListItem *item);
typedef void (^JobsOCListSelection)(JobsOCListItem *item);
typedef BOOL (^JobsOCListDeletion)(NSArray<JobsOCListItem *> *items);
typedef NSString *_Nonnull (^JobsOCListLocalizer)(NSString *text);
typedef NSString *_Nullable (^JobsOCListSectionTitle)(JobsOCListItem *item);

@interface JobsOCEditableListModel : NSObject

@property (nonatomic, copy, readonly) NSArray<JobsOCListItem *> *items;
@property (nonatomic, readonly) BOOL longPressEnabled;
@property (nonatomic, readonly) BOOL swipeEnabled;
@property (nonatomic, readonly) BOOL hidesToolbarWhenEmpty;
@property (nonatomic, copy, readonly, nullable) JobsOCListSectionTitle sectionTitle;
@property (nonatomic, copy, readonly, nullable) JobsOCListRowBuilder rowBuilder;
@property (nonatomic, copy, readonly, nullable) JobsOCListCheckboxBuilder checkboxBuilder;
@property (nonatomic, copy, readonly, nullable) JobsOCListSwipeProvider swipeProvider;
@property (nonatomic, copy, readonly, nullable) JobsOCListSelection selection;
@property (nonatomic, copy, readonly, nullable) JobsOCListDeletion deletion;
@property (nonatomic, copy, readonly) JobsOCListLocalizer localize;

- (JobsOCEditableListModel *(^)(NSArray<JobsOCListItem *> *items))byItems;
- (JobsOCEditableListModel *(^)(BOOL enabled))byLongPressEnabled;
- (JobsOCEditableListModel *(^)(BOOL enabled))bySwipeEnabled;
- (JobsOCEditableListModel *(^)(BOOL enabled))byHidesToolbarWhenEmpty;
- (JobsOCEditableListModel *(^)(JobsOCListSectionTitle _Nullable title))bySectionTitle;
- (JobsOCEditableListModel *(^)(JobsOCListRowBuilder _Nullable builder))byRow;
- (JobsOCEditableListModel *(^)(JobsOCListCheckboxBuilder _Nullable builder))byCheckbox;
- (JobsOCEditableListModel *(^)(JobsOCListSwipeProvider _Nullable provider))bySwipeActions;
- (JobsOCEditableListModel *(^)(JobsOCListSelection _Nullable selection))bySelection;
- (JobsOCEditableListModel *(^)(JobsOCListDeletion _Nullable deletion))byDeletion;
- (JobsOCEditableListModel *(^)(JobsOCListLocalizer localize))byLocalize;

@end

NS_ASSUME_NONNULL_END
