//
//  JobsButtonCoverCellDemoListVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月24日，星期五.
//

#import "JobsButtonCoverCellDemoListVC.h"
#import "../../../../Commons/App工具类/JobsOCDemoGroupedListLayout.h"

@interface JobsButtonCoverCellDemoListVC ()

Prop_strong()UITableView *demoTableView;
Prop_strong()NSArray<UIViewModel *> *demoArr;

-(UIViewModel *)demoViewModelWithTitle:(NSString *)title
                              subTitle:(NSString *)subTitle
                                   cls:(Class)cls;
-(jobsByViewModelBlock _Nonnull)pushDemoViewModel;

@end

@implementation JobsButtonCoverCellDemoListVC

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsButtonCoverCellDemoListVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
            if (self.viewModel.pushOrPresent != ComingStyle_Unknown) {
                self.byPushOrPresent(self.viewModel.pushOrPresent);
            }
        }
        self.viewModel
            .byBackBtnTitleModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"返回".jobsTr());
            })
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"按钮完全覆盖".jobsTr())
                    .byFont(UIFontWeightRegularSize(17))
                    .byTextCor(JobsLabelColor);
            })
            .bySubTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"UITableViewCell / UICollectionViewCell")
                    .byFont(UIFontWeightRegularSize(11))
                    .byTextCor(JobsSecondaryLabelColor);
            })
            .byBgCor(JobsSystemBackgroundColor)
            .byNavBgCor(JobsSystemBackgroundColor);
    };
}

-(void)viewDidLoad{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsButtonCoverCellDemoListVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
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
        self.gk_navTitleViewBy(self.viewModel);
        self.demoTableView.byVisible(YES);
    };
}
#pragma mark —— UITableViewDelegate,UITableViewDataSource
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return CGFLOAT_MIN;
}

-(NSInteger)tableView:(UITableView *)tableView
numberOfRowsInSection:(NSInteger)section{
    return self.demoArr.count;
}

-(CGFloat)tableView:(UITableView *)tableView
heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return JobsWidth(56);
}

-(__kindof UITableViewCell *)tableView:(UITableView *)tableView
                 cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    UITableViewCell *cell = JobsRegisterDequeueTableViewSubtitleCell(UITableViewCell);
    UIViewModel *viewModel = self.demoArr[indexPath.row];
#if DEBUG
    cell.accessibilityIdentifier = [@"jobs.coverage.open." stringByAppendingString:NSStringFromClass(viewModel.cls)];
#endif
    return cell
        .byTextLabel(^(__kindof UILabel * _Nullable label) {
            label.byText(viewModel.textModel.attributedTitle.string ?: viewModel.textModel.text)
                .byFont(UIFontWeightMediumSize(16))
                .byTextCor(JobsLabelColor);
        })
        .byDetailTextLabel(^(__kindof UILabel * _Nullable label) {
            label.byText(viewModel.subTextModel.attributedTitle.string ?: viewModel.subTextModel.text)
                .byFont(UIFontWeightRegularSize(12))
                .byTextCor(JobsSecondaryLabelColor);
        })
        .byAccessoryType(UITableViewCellAccessoryDisclosureIndicator)
        .bySelectionStyle(UITableViewCellSelectionStyleDefault)
        .byBgColor(JobsSecondarySystemGroupedBackgroundColor);
}

-(void)tableView:(UITableView *)tableView
didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath
                             animated:YES];
    self.pushDemoViewModel(self.demoArr[indexPath.row]);
}
#pragma mark —— 一些私有方法
-(UIViewModel *)demoViewModelWithTitle:(NSString *)title
                              subTitle:(NSString *)subTitle
                                   cls:(Class)cls{
    return self.makeDatas(jobsMakeDecorationModel(^(__kindof JobsDecorationModel * _Nullable model) {
        model.byTitle(title.jobsTr())
            .bySubTitle(subTitle.jobsTr())
            .byCls(cls);
    }));
}

-(jobsByViewModelBlock _Nonnull)pushDemoViewModel{
    @jobs_weakify(self)
    return ^(UIViewModel * viewModel){
        @jobs_strongify(self)
        if (!self) return;
        if (viewModel.cls) {
            self.comingToPushVCByRequestParams(viewModel.cls.new,
                                               viewModel);
        }else @"尚未接入此功能".jobsTr().toast();
    };
}
#pragma mark —— LazyLoad
-(UITableView *)demoTableView{
    if (!_demoTableView) {
        @jobs_weakify(self)
        _demoTableView = jobsMakeTableViewByInsetGrouped(^(__kindof UITableView * _Nullable tableView) {
            @jobs_strongify(self)
            tableView.byDelegate(self)
                .byDataSource(self)
                .bySeparatorStyle(UITableViewCellSeparatorStyleSingleLine)
                .byRowHeight(JobsWidth(56))
                .byEstimatedRowHeight(0)
                .byBgColor(JobsClearColor);
            JobsLayoutDemoGroupedList(tableView, self.gk_navigationBar, self.view);
            UIEdgeInsets insets = tableView.contentInset;
            insets.top /= 2;
            tableView.byContentInset(insets);
        });
    };return _demoTableView;
}

-(NSArray<UIViewModel *> *)demoArr{
    if (!_demoArr) {
        _demoArr = @[
            [self demoViewModelWithTitle:@"UITableViewCell 形式"
                                subTitle:@"按钮完整覆盖 UITableViewCell，Cell 负责纵向列表排布"
                                     cls:JobsButtonCoverTableCellDemoVC.class],
            [self demoViewModelWithTitle:@"UICollectionViewCell 形式"
                                subTitle:@"按钮完整覆盖 UICollectionViewCell，Cell 负责网格排布"
                                     cls:JobsButtonCoverCollectionCellDemoVC.class]
        ];
    };return _demoArr;
}

@end
