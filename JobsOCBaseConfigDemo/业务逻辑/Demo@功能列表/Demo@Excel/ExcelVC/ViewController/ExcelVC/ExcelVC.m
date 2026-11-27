//
//  ExcelVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "ExcelVC.h"
#import <objc/runtime.h>

@protocol JobsExcelLegacyBlockDataSource <NSObject>

@optional
-(NSInteger (^ _Nonnull)(SpreadsheetView *))numberOfColumns;
-(NSInteger (^ _Nonnull)(SpreadsheetView *))numberOfRows;
-(NSInteger (^ _Nonnull)(SpreadsheetView *))frozenColumns;
-(NSInteger (^ _Nonnull)(SpreadsheetView *))frozenRows;
-(NSArray<ZMJCellRange *> * (^ _Nonnull)(SpreadsheetView *))mergedCells;

@end

@protocol JobsExcelLegacyPage <NSObject>

-(SpreadsheetView *)spreadsheetView;

@end

@interface JobsExcelLegacyDataSource : NSObject <SpreadsheetViewDataSource>

Prop_weak()id<SpreadsheetViewDataSource, JobsExcelLegacyBlockDataSource> source;

@end

@implementation JobsExcelLegacyDataSource

-(NSInteger)numberOfColumns:(SpreadsheetView *)sheet{
    id<SpreadsheetViewDataSource, JobsExcelLegacyBlockDataSource> source = self.source;
    if ([source respondsToSelector:_cmd]) {
        return [source numberOfColumns:sheet];
    }
    return [source respondsToSelector:@selector(numberOfColumns)] ? source.numberOfColumns(sheet) : 0;
}

-(NSInteger)numberOfRows:(SpreadsheetView *)sheet{
    id<SpreadsheetViewDataSource, JobsExcelLegacyBlockDataSource> source = self.source;
    if ([source respondsToSelector:_cmd]) {
        return [source numberOfRows:sheet];
    }
    return [source respondsToSelector:@selector(numberOfRows)] ? source.numberOfRows(sheet) : 0;
}

-(NSInteger)frozenColumns:(SpreadsheetView *)sheet{
    id<SpreadsheetViewDataSource, JobsExcelLegacyBlockDataSource> source = self.source;
    if ([source respondsToSelector:_cmd]) {
        return [source frozenColumns:sheet];
    }
    return [source respondsToSelector:@selector(frozenColumns)] ? source.frozenColumns(sheet) : 0;
}

-(NSInteger)frozenRows:(SpreadsheetView *)sheet{
    id<SpreadsheetViewDataSource, JobsExcelLegacyBlockDataSource> source = self.source;
    if ([source respondsToSelector:_cmd]) {
        return [source frozenRows:sheet];
    }
    return [source respondsToSelector:@selector(frozenRows)] ? source.frozenRows(sheet) : 0;
}

-(NSArray<ZMJCellRange *> *)mergedCells:(SpreadsheetView *)sheet{
    id<SpreadsheetViewDataSource, JobsExcelLegacyBlockDataSource> source = self.source;
    if ([source respondsToSelector:_cmd]) {
        return [source mergedCells:sheet];
    }
    return [source respondsToSelector:@selector(mergedCells)] ? source.mergedCells(sheet) : @[];
}

-(CGFloat)spreadsheetView:(SpreadsheetView *)sheet widthForColumn:(NSInteger)column{
    return [self.source spreadsheetView:sheet widthForColumn:column];
}

-(CGFloat)spreadsheetView:(SpreadsheetView *)sheet heightForRow:(NSInteger)row{
    return [self.source spreadsheetView:sheet heightForRow:row];
}

-(ZMJCell *)spreadsheetView:(SpreadsheetView *)sheet cellForItemAt:(NSIndexPath *)indexPath{
    ZMJCell *cell = [self.source spreadsheetView:sheet cellForItemAt:indexPath];
    // 这些上游单元格的底色固定，文字按各自底色配对。
    if ([cell isKindOfClass:HeaderCell.class]) {
        HeaderCell *header = (HeaderCell *)cell;
        header.label.textColor = UIColor.blackColor;
        header.sortArrow.textColor = UIColor.whiteColor;
    } else if ([cell isKindOfClass:TextCell.class]) {
        ((TextCell *)cell).label.textColor = UIColor.blackColor;
    } else if ([cell isKindOfClass:SlotCell.class]) {
        for (UIView *view in cell.subviews) {
            if ([view isKindOfClass:UILabel.class]) {
                ((UILabel *)view).textColor = UIColor.blackColor;
            }
        }
    } else if ([cell isKindOfClass:ChannelCell.class]) {
        ((ChannelCell *)cell).label.textColor = UIColor.whiteColor;
    } else if ([cell isKindOfClass:DateCell.class]) {
        ((DateCell *)cell).label.textColor = UIColor.blackColor;
    } else if ([cell isKindOfClass:TimeTitleCell.class]) {
        ((TimeTitleCell *)cell).label.textColor = UIColor.blackColor;
    } else if ([cell isKindOfClass:TimeCell.class]) {
        ((TimeCell *)cell).label.textColor = UIColor.blackColor;
    }
    return cell;
}

@end

static void JobsConfigureLegacyExcelPage(id<JobsExcelLegacyPage> page) {
    if (![page respondsToSelector:@selector(spreadsheetView)]) {
        return;
    }
    SpreadsheetView *sheet = [page spreadsheetView];
    sheet.bounces = NO;
    sheet.alwaysBounceHorizontal = NO;
    sheet.alwaysBounceVertical = NO;
    sheet.accessibilityIdentifier = @"jobs.excel.legacySpreadsheet";

    // 同一适配器读取新旧数据源，并校准固定底色的单元格前景。
    if (sheet.dataSource && ![sheet.dataSource isKindOfClass:JobsExcelLegacyDataSource.class]) {
        JobsExcelLegacyDataSource *bridge = JobsExcelLegacyDataSource.new;
        bridge.source = (id<SpreadsheetViewDataSource, JobsExcelLegacyBlockDataSource>)sheet.dataSource;
        static char dataSourceKey;
        objc_setAssociatedObject(sheet, &dataSourceKey, bridge, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        sheet.dataSource = bridge;
        [sheet reloadData];
    }
}

@interface JobsExcelClassDataPage : ZMJClassDataVC
@end

@implementation JobsExcelClassDataPage

-(void)viewDidLoad{
    [super viewDidLoad];
    JobsConfigureLegacyExcelPage((id<JobsExcelLegacyPage>)self);
}

@end

@interface JobsExcelTimetablePage : ZMJTimeableVC
@end

@implementation JobsExcelTimetablePage

-(void)viewDidLoad{
    [super viewDidLoad];
    JobsConfigureLegacyExcelPage((id<JobsExcelLegacyPage>)self);
}

@end

@interface JobsExcelSchedulePage : ZMJScheduleVC
@end

@implementation JobsExcelSchedulePage

-(void)viewDidLoad{
    [super viewDidLoad];
    JobsConfigureLegacyExcelPage((id<JobsExcelLegacyPage>)self);
}

@end

@interface ExcelVC ()

/// Data
Prop_strong()NSMutableArray <NSMutableArray <__kindof UITableViewCell *>*>*tbvSectionRowCellMutArr;
Prop_strong()NSMutableArray <NSMutableArray <__kindof UIViewModel *>*>*dataMutArr;

@end

@implementation ExcelVC

- (void)dealloc{
    JobsNotificationCenter.remove(self);
    JobsLog(@"%@",JobsLocalFunc);
}

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ExcelVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsLoadView{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super loadView];
        if ([self.requestParams isKindOfClass:UIViewModel.class]) {
            self.byViewModel((UIViewModel *)self.requestParams);
            if(self.viewModel.pushOrPresent != ComingStyle_Unknown){
                self.byPushOrPresent(self.viewModel.pushOrPresent);
            }
        }
        self.viewModel
            .byBackBtnTitleModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"返回".jobsTr());
            })
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data
                    .byTextCor(JobsLabelColor)
                    .byText(@"Excel".jobsTr())
                    .byFont(UIFontWeightSemiboldSize(18));
            })
            // 使用原则：底图有 + 底色有 = 优先使用底图数据
            // 以下2个属性的设置，涉及到的UI结论 请参阅父类（BaseViewController）的私有方法：-(void)setBackGround
            // self.viewModel.bgImage = @"内部招聘导航栏背景图".img;/// self.gk_navBackgroundImage 和 self.bgImageView
            .byBgCor(JobsSystemBackgroundColor)
            .byNavBgCor(JobsSystemBackgroundColor);/// self.gk_navBackgroundColor 和 self.view.backgroundColor
            //    self.viewModel.navBgImage = @"导航栏左侧底图".img;
    };
}

- (void)viewDidLoad {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ExcelVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
            [super viewDidLoad];
            self.view.byBgColor(JobsSystemBackgroundColor);
            self.makeNavByAlpha(1);
        //    [self.bgImageView removeFromSuperview];
            self.tableView.byShow(self);
    };
}

-(void)viewWillAppear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ExcelVC.class, @selector(jobsViewWillAppear)))(self, @selector(jobsViewWillAppear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewWillAppear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
            [super viewWillAppear:animated];
        //    self.updateStatusBarCor(JobsOrangeColor);/// 在具体子类实现，不要写在父类
    };
}

-(void)viewWillLayoutSubviews{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ExcelVC.class, @selector(jobsViewWillLayoutSubviews)))(self, @selector(jobsViewWillLayoutSubviews));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewWillLayoutSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewWillLayoutSubviews];
        JobsLog(@"");
    };
}

-(void)viewDidLayoutSubviews{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ExcelVC.class, @selector(jobsViewDidLayoutSubviews)))(self, @selector(jobsViewDidLayoutSubviews));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLayoutSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLayoutSubviews];
        JobsLog(@"");
    };
}

-(void)viewDidAppear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ExcelVC.class, @selector(jobsViewDidAppear)))(self, @selector(jobsViewDidAppear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewDidAppear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidAppear:animated];
    };
}

-(void)viewWillDisappear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ExcelVC.class, @selector(jobsViewWillDisappear)))(self, @selector(jobsViewWillDisappear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewWillDisappear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
            [super viewWillDisappear:animated];
        //    self.restoreStatusBarCor(nil);
    };
}

-(void)viewDidDisappear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ExcelVC.class, @selector(jobsViewDidDisappear)))(self, @selector(jobsViewDidDisappear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewDidDisappear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidDisappear:animated];
    };
}

-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
}
#pragma mark —— UITableViewDelegate,UITableViewDataSource
- (void)tableView:(UITableView *)tableView
commitEditingStyle:(UITableViewCellEditingStyle)editingStyle
forRowAtIndexPath:(NSIndexPath *)indexPath{
}

- (void)tableView:(UITableView *)tableView
didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    UIViewModel *model = self.dataMutArr[indexPath.section][indexPath.row];
    Class pageClass = model.cls;
    if (!pageClass) {
        @"尚未接入此功能".jobsTr().toast();
        return;
    }

    if (pageClass == ZMJClassDataVC.class) {
        pageClass = JobsExcelClassDataPage.class;
    } else if (pageClass == ZMJTimeableVC.class) {
        pageClass = JobsExcelTimetablePage.class;
    } else if (pageClass == ZMJScheduleVC.class) {
        pageClass = JobsExcelSchedulePage.class;
    }
    self.comingToPushVCByRequestParams(pageClass.new, model);
}
/// 编辑模式下，点击取消左边已选中的cell的按钮
- (void)tableView:(UITableView *)tableView
didDeselectRowAtIndexPath:(NSIndexPath *)indexPath{
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    JobsRetNSIntegerByUITableViewBlock action = ((JobsRetNSIntegerByUITableViewBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ExcelVC.class, @selector(jobsNumberOfSectionsInTableView)))(self, @selector(jobsNumberOfSectionsInTableView));
    return action ? action(tableView) : (NSInteger){0};
}

-(JobsRetNSIntegerByUITableViewBlock _Nonnull)jobsNumberOfSectionsInTableView{
    @jobs_weakify(self)
    return ^NSInteger(UITableView * tableView){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        return self.dataMutArr.count;
    };
}

- (CGFloat)tableView:(UITableView *)tableView
heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return JobsWidth(60);
}

- (NSInteger)tableView:(UITableView *)tableView
 numberOfRowsInSection:(NSInteger)section{
    return self.dataMutArr[section].count;
}

- (__kindof UITableViewCell *)tableView:(UITableView *)tableView
                  cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    JobsBaseTableViewCell *cell = (JobsBaseTableViewCell *)self.tbvSectionRowCellMutArr[indexPath.section][indexPath.row];
    cell.byBgColor(JobsSecondarySystemBackgroundColor);
    return cell
        .byAccessoryType(UITableViewCellAccessoryDisclosureIndicator)
        .byIndexPath(indexPath)
        .byContentViewBgCor(JobsSystemBackgroundColor)
        .bySeparatorInset(UIEdgeInsetsMake(0, JobsWidth(16), 0, JobsWidth(16)))
        .jobsRichElementsTableViewCellBy(self.dataMutArr[indexPath.section][indexPath.row])
        .byTextLabel(^(__kindof UILabel * _Nullable label) {
            NSString *text = label.attributedText.string.length ? label.attributedText.string : label.text;
            label.byText(text ? : @"")
                 .byTextCor(JobsLabelColor)
                 .byFont(UIFontWeightMediumSize(16));
        })
        .byDetailTextLabel(^(__kindof UILabel * _Nullable label) {
            NSString *text = label.attributedText.string.length ? label.attributedText.string : label.text;
            label.byText(text ? : @"")
                 .byTextCor(JobsSecondaryLabelColor)
                 .byFont(UIFontWeightMediumSize(14));
        })
        .JobsBlock1(^(id _Nullable data) {;
        });
}

- (CGFloat)tableView:(UITableView *)tableView
heightForHeaderInSection:(NSInteger)section{
    return section == 0 ? JobsWidth(16) : JobsWidth(18);
}

- (CGFloat)tableView:(UITableView *)tableView
heightForFooterInSection:(NSInteger)section{
    return section == self.dataMutArr.count - 1 ? JobsBottomSafeAreaHeight() + JobsWidth(12) : JobsWidth(6);
}
/// 这里涉及到复用机制，return出去的是UITableViewHeaderFooterView的派生类
/// tableView.registerHeaderFooterViewClass(BaseTableViewHeaderFooterView.class,@"");
- (UIView *)tableView:(UITableView *)tableView
viewForHeaderInSection:(NSInteger)section{
    if (self.viewModel.usesTableViewHeaderView) {
        @jobs_weakify(self)
        /// 什么不配置就是悬浮
        /// JobsHeaderFooterViewStyleNone 还是悬浮
        /// JobsHeaderViewStyle 不是悬浮
        return BaseTableViewHeaderFooterView.initByReuseIdentifier(tableView,@"")
            .byStyle(JobsHeaderViewStyle)/// 悬浮开关
            .bySection(section)/// 悬浮配置
            .JobsRichViewByModel2(nil)
            .JobsBlock1(^(id _Nullable data) {;
            });
    };return nil;
}
/// 这里涉及到复用机制，return出去的是UITableViewHeaderFooterView的派生类
/// tableView.registerHeaderFooterViewClass(BaseTableViewHeaderFooterView.class,@"");
- (nullable __kindof UIView *)tableView:(UITableView *)tableView
                 viewForFooterInSection:(NSInteger)section{
    if(self.viewModel.usesTableViewFooterView){
        @jobs_weakify(self)
        /// 什么不配置就是悬浮
        /// JobsHeaderFooterViewStyleNone 还是悬浮
        /// JobsHeaderViewStyle 不是悬浮
        BaseTableViewHeaderFooterView *tbvFooterView = BaseTableViewHeaderFooterView.initByReuseIdentifier(tableView,@"")
            .byStyle(JobsHeaderViewStyle)/// 悬浮开关
            .bySection(section)/// 悬浮配置
            .JobsRichViewByModel2(nil)
            .JobsBlock1(^(id _Nullable data) {;
            });
        tbvFooterView.byBgColor(JobsSecondarySystemBackgroundColor);
        tbvFooterView.backgroundView.byBgColor(JobsSecondarySystemBackgroundColor);
        /// tbvFooterView.backgroundColor 和  tbvFooterView.contentView.backgroundColor 均是无效操作❌
        /// 只有 tbvFooterView.backgroundView.backgroundColor 是有效操作✅
        tbvFooterView.contentView.byBgColor(JobsSecondarySystemBackgroundColor);
        return tbvFooterView;
    };return nil;
}

- (void)tableView:(UITableView *)tableView
  willDisplayCell:(UITableViewCell *)cell
forRowAtIndexPath:(NSIndexPath *)indexPath{
    /// 隐藏最后一个单元格的分界线
    [tableView hideSeparatorLineAtLast:indexPath cell:cell];
    /// 自定义 UITableViewCell 的箭头
    ((JobsBaseTableViewCell *)cell).byImg(@"向右的箭头（小）".img);
//    @jobs_weakify(self)
    cell.customAccessoryView(^(id data) {
//        @jobs_strongify(self)
        JobsBaseTableViewCell *cell = (JobsBaseTableViewCell *)data;
        JobsLog(@"MMM - %ld",cell.index);
    });
    cell.accessoryView.resetWidth(8);
}

#pragma mark —— lazyLoad
/// BaseViewProtocol
@synthesize tableView = _tableView;
-(UITableView *)tableView{
    if (!_tableView) {
        @jobs_weakify(self)
        _tableView = jobsMakeTableViewByInsetGrouped(^(__kindof UITableView * _Nullable tableView) {
            @jobs_strongify(self)
            tableView
                .byRegisterTableViewClass(@"")
                .byMJRefreshHeader([MJRefreshNormalHeader headerWithRefreshingBlock:^{
                    @jobs_strongify(self)
                    NSObject.feedbackGenerator(nil);// 震动反馈
                    self->_tableView.endRefreshing(YES);
                }].byMJRefreshHeaderConfigModel(self.jobsMjHeaderDefaultConfig()))
                .byMJRefreshFooter([MJRefreshAutoNormalFooter footerWithRefreshingBlock:^{
                    @jobs_strongify(self)
                    NSObject.feedbackGenerator(nil);// 震动反馈
                    self->_tableView.endRefreshing(YES);
                }].byMJRefreshFooterConfigModel(self.jobsMjFooterDefaultConfig()))
                .bySectionHeaderTopPadding(0)
                .bySeparatorColor(JobsSeparatorColor)
                .bySeparatorStyle(UITableViewCellSeparatorStyleSingleLine)
                .byShowsVerticalScrollIndicator(NO)
                .byContentInset(UIEdgeInsetsMake(JobsWidth(4), 0, JobsBottomSafeAreaHeight(), 0))
                .byScrollEnabled(YES)
                .byBgColor(JobsSecondarySystemBackgroundColor)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    @jobs_strongify(self)
                    make.left.right.bottom.equalTo(self.view);
                    [self make:make topOffset:0];
                });
            if(@available(iOS 11.0, *)) {
                tableView.byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever);
            }else{
                SuppressWdeprecatedDeclarationsWarning(self.automaticallyAdjustsScrollViewInsets = NO);
            }
        });
    };return _tableView;
}

-(NSMutableArray<NSMutableArray<__kindof UITableViewCell *> *> *)tbvSectionRowCellMutArr{
    if(!_tbvSectionRowCellMutArr){
        @jobs_weakify(self)
        _tbvSectionRowCellMutArr = jobsMakeMutArr(^(__kindof NSMutableArray <NSMutableArray<__kindof UITableViewCell *> *>* _Nullable data) {
            data.add(jobsMakeMutArr(^(__kindof NSMutableArray <__kindof UITableViewCell *>* _Nullable rowCellMutArr) {
                @jobs_strongify(self)
                rowCellMutArr.add(JobsBaseTableViewCell.cellStyleValue1ByTableView(self.tableView))
                .add(JobsBaseTableViewCell.cellStyleValue1ByTableView(self.tableView))
                .add(JobsBaseTableViewCell.cellStyleValue1ByTableView(self.tableView))
                .add(JobsBaseTableViewCell.cellStyleValue1ByTableView(self.tableView));
            }))
            .add(jobsMakeMutArr(^(__kindof NSMutableArray * _Nullable rowCellMutArr) {
                @jobs_strongify(self)
                rowCellMutArr.add(JobsBaseTableViewCell.cellStyleValue1ByTableView(self.tableView));
            }));
        });
    };return _tbvSectionRowCellMutArr;
}

-(NSMutableArray<NSMutableArray<__kindof UIViewModel *>*>*)dataMutArr{
    if (!_dataMutArr) {
        @jobs_weakify(self)
        _dataMutArr = jobsMakeMutArr(^(__kindof NSMutableArray <NSMutableArray<__kindof UIViewModel *> *>*_Nullable data) {
            @jobs_strongify(self)
            data.add(jobsMakeMutArr(^(__kindof NSMutableArray <__kindof UIViewModel *>* _Nullable data1) {
                @jobs_strongify(self)
                data1.add(self.makeDatas(jobsMakeDecorationModel(^(__kindof JobsDecorationModel * _Nullable model) {
                    model.byTitle(@"ZMJClassData".jobsTr())
                         .bySubTitle(@"正常".jobsTr())
                         .byCls(ZMJClassDataVC.class);
                })))
                .add(self.makeDatas(jobsMakeDecorationModel(^(__kindof JobsDecorationModel * _Nullable model) {
                    model.byTitle(@"ZMJTimeable".jobsTr())
                         .bySubTitle(@"正常".jobsTr())
                         .byCls(ZMJTimeableVC.class);
                })))
                .add(self.makeDatas(jobsMakeDecorationModel(^(__kindof JobsDecorationModel * _Nullable model) {
                    model.byTitle(@"ZMJSchedule".jobsTr())
                         .bySubTitle(@"正常".jobsTr())
                         .byCls(ZMJScheduleVC.class);
                })))
                .add(self.makeDatas(jobsMakeDecorationModel(^(__kindof JobsDecorationModel * _Nullable model) {
                    model.byTitle(@"ZMJGanttList".jobsTr())
                         .bySubTitle(@"正常".jobsTr())
                         .byCls(ZMJGanttListVC.class);
                })));
            }))
            .add(jobsMakeMutArr(^(__kindof NSMutableArray <__kindof UIViewModel *>* _Nullable data1) {
                @jobs_strongify(self)
                data1.add(self.makeDatas(jobsMakeDecorationModel(^(__kindof JobsDecorationModel * _Nullable model) {
                    model.byTitle(@"JobsExcel".jobsTr())
                         .bySubTitle(@"JobsExcel".jobsTr())
                         .byCls(JobsExcelVC.class);
                })));
            }));
        });
    };return _dataMutArr;
}

@end
