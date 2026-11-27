//
//  JobsOCSearcherView.h
//  JobsOCSearcher
//
//  Created by Jobs on 2026年7月5日，星期日.
//

#ifndef JOBS_HEADER_GUARD_JOBSOCSEARCHVIEW_D42C6F7846
#define JOBS_HEADER_GUARD_JOBSOCSEARCHVIEW_D42C6F7846

#import <UIKit/UIKit.h>

#if __has_include(<Masonry/Masonry.h>)
#import <Masonry/Masonry.h>
#else
#import "Masonry.h"
#endif

#if __has_include(<JobsBlock/JobsBlock.h>)
#import <JobsBlock/JobsBlock.h>
#else
#import "JobsBlock.h"
#endif
#if __has_include(<JobsOCSearcher/JobsOCSearcherConfig.h>)
#import <JobsOCSearcher/JobsOCSearcherConfig.h>
#else
#import "JobsOCSearcherConfig.h"
#endif

#if __has_include(<JobsMakes/JobsMakes.h>)
#import <JobsMakes/JobsMakes.h>
#else
#import "JobsMakes.h"
#endif

#if __has_include(<JobsOCDSL/JobsOCDSL.h>)
#import <JobsOCDSL/JobsOCDSL.h>
#else
#import "JobsOCDSL.h"
#endif

#if __has_include(<JobsBaseUI/JobsBaseUI.h>)
#import <JobsBaseUI/JobsBaseUI.h>
#import <JobsBaseUI/UITableView+Extra.h>
#import <JobsBaseUI/UIButton+SimplyMake.h>
#else
#import "JobsBaseUI.h"
#import "UITableView+Extra.h"
#import "UIButton+SimplyMake.h"
#endif

#if __has_include(<JobsOCDefs/JobsDefines.h>)
#import <JobsOCDefs/JobsDefines.h>
#else
#import "JobsDefines.h"
#endif

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCSearcherView : UIView
<
UITableViewDelegate,
UITableViewDataSource,
UITextFieldDelegate
>

Prop_copy(readonly)NSString *normalizedQuery;
Prop_strong(readonly, nullable)UIView *resultContentView;
Prop_strong(readonly)UITextField *textField;
Prop_strong(readonly)JobsOCSearcherConfig *config;
Prop_copy(readonly)NSArray <NSString *>*historySearches;

/// Style matching ranges while preserving the result's other text attributes.
+(NSAttributedString *)highlightedResultText:(NSAttributedString *)text
                                      query:(NSString *)query
                                    options:(NSStringCompareOptions)options
                                     locale:(NSLocale *_Nullable)locale;

/// Inject the host result view; the host still owns its data source and navigation.
-(JobsRetJobsOCSearcherViewByUIViewBlock _Nonnull)byResultContentView;
/// Real normalized query changes emit exactly one text-change callback.
-(JobsRetJobsOCSearcherViewByNSStringBOOLBlock _Nonnull)byQuery;
-(JobsRetJobsOCSearcherViewByNSUIntegerBlock _Nonnull)byResultCount;
-(JobsRetJobsOCSearcherViewByVoidBlock _Nonnull)focus;
-(JobsRetJobsOCSearcherViewByVoidBlock _Nonnull)dismissKeyboard;
-(JobsRetJobsOCSearcherViewByConfigBlock _Nonnull)byConfig;
-(instancetype)initWithConfig:(JobsOCSearcherConfig *_Nullable)config;
/// Optional real UITextField subclass for legacy input-only adapters; the component owns editing/delegate events.
-(instancetype)initWithConfig:(JobsOCSearcherConfig *_Nullable)config
                    textField:(UITextField *_Nullable)textField;
/// 链式配置搜索推荐词元；传 nil / 空数组时隐藏搜索推荐模块。
-(JobsRetJobsOCSearcherViewByNSArrayNSStringBlock _Nonnull)byRecommendSearches;
-(jobsByJobsOCSearcherConfigBlock _Nonnull)reloadWithConfig;
-(jobsByVoidBlock _Nonnull)reloadHistorySearches;
-(jobsByStrBlock _Nonnull)saveHistoryByText;
-(jobsByStrBlock _Nonnull)deleteHistoryByText;
-(jobsByVoidBlock _Nonnull)clearHistory;

// JOBS_PROPERTY_DSL_DECLARATION_AUTOGEN_BEGIN JobsOCSearcherView
-(JobsRetJobsOCSearcherViewByMASConstraintBlock _Nonnull)byRecommendSectionHeightConstraint;
-(JobsRetJobsOCSearcherViewByMASConstraintBlock _Nonnull)bySearchButtonLeftConstraint;
-(JobsRetJobsOCSearcherViewByMASConstraintBlock _Nonnull)bySearchButtonWidthConstraint;
-(JobsRetJobsOCSearcherViewByNSArrayNSStringBlock _Nonnull)byHistorySearches;
-(JobsRetJobsOCSearcherViewByNSArrayUIButtonBlock _Nonnull)byRecommendButtonArr;
// JOBS_PROPERTY_DSL_DECLARATION_AUTOGEN_END JobsOCSearcherView
@end

NS_ASSUME_NONNULL_END
#endif /* JOBS_HEADER_GUARD_JOBSOCSEARCHVIEW_D42C6F7846 */
