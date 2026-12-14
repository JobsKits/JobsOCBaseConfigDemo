//
//  JobsTimerDemoListVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月6日，星期一.
//

#import "JobsTimerDemoListVC.h"
#import "../../../../../Commons/App工具类/JobsOCDemoGroupedListLayout.h"

static NSString *const JobsTimerDemoListCellReuseIdentifier = @"JobsTimerDemoListCell";

typedef NS_ENUM(NSInteger, JobsTimerDemoListSection) {
    JobsTimerDemoListSectionTimer = 0
};

@interface JobsTimerDemoListVC (){

    UITableView *_jobsTimerTableView;
}

Prop_strong()NSArray <NSArray <UIViewModel *>*>*demoGroupArr;

-(UIViewModel *)demoViewModelWithTitle:(NSString *)title
                              subTitle:(NSString *)subTitle
                                   cls:(Class)cls;
-(jobsByViewModelBlock _Nonnull)pushDemoViewModel;

@end

@implementation JobsTimerDemoListVC

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsTimerDemoListVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
        UIColor *navigationBackgroundColor = [UIColor xy_createWithLightColor:RGBA_COLOR(255, 238, 221, 1)
                                                                     darkColor:JobsSecondarySystemBackgroundColor];
        self.viewModel
            .byBackBtnTitleModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"返回".jobsTr())
                    .byTextCor(JobsLabelColor);
            })
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"Timer".jobsTr())
                    .byFont(UIFontWeightRegularSize(16))
                    .byTextCor(JobsLabelColor);
            })
            .byBgCor(navigationBackgroundColor)
            .byNavBgCor(navigationBackgroundColor)
            .byNavBgImage(nil);
    };
}

-(void)viewDidLoad{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsTimerDemoListVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLoad];
        self.view.byBgColor([UIColor xy_createWithLightColor:HEXCOLOR(0xF4F5F8)
                                                   darkColor:JobsSystemGroupedBackgroundColor]);
        self.makeNavByAlpha(1);
        self.tableView.byVisible(YES);
    };
}
#pragma mark —— UITableViewDelegate,UITableViewDataSource
-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    JobsRetNSIntegerByUITableViewBlock action = ((JobsRetNSIntegerByUITableViewBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsTimerDemoListVC.class, @selector(jobsNumberOfSectionsInTableView)))(self, @selector(jobsNumberOfSectionsInTableView));
    return action ? action(tableView) : (NSInteger){0};
}

-(JobsRetNSIntegerByUITableViewBlock _Nonnull)jobsNumberOfSectionsInTableView{
    @jobs_weakify(self)
    return ^NSInteger(UITableView * tableView){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        return self.demoGroupArr.count;
    };
}

-(NSInteger)tableView:(UITableView *)tableView
numberOfRowsInSection:(NSInteger)section{
    return self.demoGroupArr[section].count;
}

-(CGFloat)tableView:(UITableView *)tableView
heightForHeaderInSection:(NSInteger)section{
    return CGFLOAT_MIN;
}

-(CGFloat)tableView:(UITableView *)tableView
heightForFooterInSection:(NSInteger)section{
    return CGFLOAT_MIN;
}

-(CGFloat)tableView:(UITableView *)tableView
heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return JobsWidth(64);
}

-(NSString *)tableView:(UITableView *)tableView
titleForHeaderInSection:(NSInteger)section{
    return nil;
}

-(__kindof UITableViewCell *)tableView:(UITableView *)tableView
                 cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:JobsTimerDemoListCellReuseIdentifier];
    if (!cell) {
        cell = [UITableViewCell.alloc initWithStyle:UITableViewCellStyleSubtitle
                                    reuseIdentifier:JobsTimerDemoListCellReuseIdentifier];
    }
    UIViewModel *viewModel = self.demoGroupArr[indexPath.section][indexPath.row];
#if DEBUG
    cell.accessibilityIdentifier = [@"jobs.coverage.open." stringByAppendingString:NSStringFromClass(viewModel.cls)];
#endif
    cell
        .byTextLabel(^(__kindof UILabel * _Nullable label) {
            label.byText(viewModel.textModel.attributedTitle.string ?: viewModel.textModel.text)
                .byFont(UIFontWeightMediumSize(16))
                .byTextCor(JobsLabelColor);
        })
        .byDetailTextLabel(^(__kindof UILabel * _Nullable label) {
            label.byText(viewModel.subTextModel.attributedTitle.string ?: viewModel.subTextModel.text)
                .byFont(UIFontWeightRegularSize(12));
        })
        .byAccessoryType(UITableViewCellAccessoryDisclosureIndicator)
        .bySelectionStyle(UITableViewCellSelectionStyleDefault);
    [JobsThemeCenter.shared bindObject:cell
                                 slot:@"JobsTimerDemoList.cardColors"
                                apply:^(__kindof NSObject *object, JobsThemeCenter *center) {
        UITableViewCell *row = (UITableViewCell *)object;
        BOOL dark = center.isDarkMode;
        row.byBgColor(dark ? center.resolvedColorForKey(JobsThemeColorKeyBackgroundSecondary)
                           : HEXCOLOR(0xF0F0F4));
        row.detailTextLabel.byTextCor(dark ? HEXCOLOR(0xA5A5AD) : HEXCOLOR(0x606068));
    }];
    return cell;
}

-(void)tableView:(UITableView *)tableView
didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath
                             animated:YES];
    self.pushDemoViewModel(self.demoGroupArr[indexPath.section][indexPath.row]);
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
#pragma mark —— lazyLoad
-(UITableView *)tableView{
    if (!_jobsTimerTableView) {
        @jobs_weakify(self)
        _jobsTimerTableView = jobsMakeTableViewByInsetGrouped(^(__kindof UITableView * _Nullable tableView) {
            @jobs_strongify(self)
            tableView.byDelegate(self)
                .byDataSource(self)
                .bySeparatorStyle(UITableViewCellSeparatorStyleSingleLine)
                .bySeparatorColor(JobsSeparatorColor)
                .byRowHeight(JobsWidth(64))
                .byEstimatedRowHeight(0)
                .byBgColor(JobsClearColor);
            JobsLayoutDemoGroupedList(tableView, self.gk_navigationBar, self.view);
        });
    };return _jobsTimerTableView;
}

-(NSArray<NSArray<UIViewModel *> *> *)demoGroupArr{
    if (!_demoGroupArr) {
        _demoGroupArr = @[
            @[
                [self demoViewModelWithTitle:@"正计时"
                                    subTitle:@"JobsTimer 正计时控制：每一秒 tick 都显示 toast"
                                         cls:JobsTimerVC.class],
                [self demoViewModelWithTitle:@"倒计时按钮"
                                    subTitle:@"UIButton+JobsTimer：验证码按钮自己进入倒计时"
                                         cls:JobsCountdownButtonDemoVC.class],
                [self demoViewModelWithTitle:@"CoreText UILabel 文字滚动"
                                    subTitle:@"连续跑马灯、左右往返、富文本与动态切换文案"
                                         cls:UILabelScrollingDemoVC.class]
            ]
        ];
    };return _demoGroupArr;
}

@end
