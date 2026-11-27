//
//  JobsOCExcelView.h
//  JobsOCExcel
//
//  Created by Jobs on 2026年7月21日，星期二.
//

#import <UIKit/UIKit.h>

#if __has_include(<JobsBlock/JobsBlock.h>)
#import <JobsBlock/JobsBlock.h>
#else
#import "JobsBlock.h"
#endif
#import "JobsOCExcelStyle.h"
#import "JobsOCExcelColumn.h"
#import "JobsOCExcelRow.h"
#import "JobsOCExcelCellContext.h"

#if __has_include(<Masonry/Masonry.h>)
#import <Masonry/Masonry.h>
#else
#import "Masonry.h"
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

#if __has_include(<JobsOCDefs/JobsDefines.h>)
#import <JobsOCDefs/JobsDefines.h>
#else
#import "JobsDefines.h"
#endif

#if __has_include(<JobsBaseUI/JobsBaseUI.h>)
#import <JobsBaseUI/JobsBaseUI.h>
#else
#import "JobsBaseUI.h"
#endif

NS_ASSUME_NONNULL_BEGIN

@class JobsOCExcelView;

@protocol JobsOCExcelViewDelegate <NSObject>
@optional
-(void)excelView:(JobsOCExcelView *)excelView
   didSelectCell:(JobsOCExcelCellContext *)context;
-(void)excelView:(JobsOCExcelView *)excelView
didScrollHorizontallyToOffset:(CGFloat)offset;

@end

@interface JobsOCExcelView : UIView

Prop_weak(nullable)id<JobsOCExcelViewDelegate> delegate;
Prop_copy(readonly)NSArray<JobsOCExcelColumn *> *columns;
Prop_copy(readonly)NSArray<JobsOCExcelRow *> *rows;
/// NSNotFound 表示不冻结；N 表示冻结第 0...N 列。
Prop_assign(readonly)NSInteger freezeThroughColumn;
/// NSNotFound 表示不冻结行；N 表示冻结表头和第 0...N 条数据行。
Prop_assign(readonly)NSInteger freezeThroughRow;
Prop_strong(readonly)JobsOCExcelStyle *style;
Prop_assign(readonly)CGFloat requiredHeight;
Prop_assign(readonly)CGFloat horizontalContentOffset;
/// 空表重新加载按钮交给宿主执行数据请求；未设置时只重绘当前模型。
Prop_copy(nullable)jobsByVoidBlock onReloadRequested;
-(JobsRetIDByIDBlock _Nonnull)byOnReloadRequested;

-(JobsRetJobsOCExcelViewByIDBlock _Nonnull)byDelegate;
-(void)configureWithColumns:(NSArray<JobsOCExcelColumn *> *)columns
                       rows:(NSArray<JobsOCExcelRow *> *)rows
        freezeThroughColumn:(NSInteger)freezeThroughColumn
                      style:(nullable JobsOCExcelStyle *)style;
-(void)configureWithColumns:(NSArray<JobsOCExcelColumn *> *)columns
                       rows:(NSArray<JobsOCExcelRow *> *)rows
        freezeThroughColumn:(NSInteger)freezeThroughColumn
           freezeThroughRow:(NSInteger)freezeThroughRow
                      style:(nullable JobsOCExcelStyle *)style;
-(void)reloadData;
-(jobsByVoidBlock _Nonnull)jobsReloadData;
-(void)setHorizontalContentOffset:(CGFloat)offset
                         animated:(BOOL)animated;

-(void)setVerticalContentOffset:(CGFloat)offset
                       animated:(BOOL)animated;

// JOBS_PROPERTY_DSL_DECLARATION_AUTOGEN_BEGIN JobsOCExcelView
-(JobsRetJobsOCExcelViewByNSArrayJobsOCExcelColumnBlock _Nonnull)byColumns;
-(JobsRetJobsOCExcelViewByNSArrayJobsOCExcelRowBlock _Nonnull)byRows;
-(JobsRetJobsOCExcelViewByNSIntegerBlock _Nonnull)byFreezeThroughColumn;
-(JobsRetJobsOCExcelViewByNSMutableArrayUILabelBlock _Nonnull)byGeneratedLabels;
// JOBS_PROPERTY_DSL_DECLARATION_AUTOGEN_END JobsOCExcelView

@end

NS_ASSUME_NONNULL_END
