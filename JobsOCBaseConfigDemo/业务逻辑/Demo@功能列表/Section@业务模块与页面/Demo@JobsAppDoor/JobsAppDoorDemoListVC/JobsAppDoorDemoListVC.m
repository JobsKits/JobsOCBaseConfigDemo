//
//  JobsAppDoorDemoListVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月25日，星期六.
//

#import "JobsAppDoorDemoListVC.h"
#import "../../../../Commons/App工具类/JobsOCDemoGroupedListLayout.h"

#import "../../../Section@UI 控件与动效/Demo@双端功能对齐/JobsSwiftParityDemoBaseVC/JobsSwiftParityDemoBaseVC.h"

@interface JobsAuthCardDemoVC : JobsSwiftParityDemoBaseVC <UIGestureRecognizerDelegate>
@property (nonatomic, strong) JobsAuthCardView *authCard;
@property (nonatomic, strong) UIScrollView *formScroll;
@end

@implementation JobsAuthCardDemoVC

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"认证卡片".jobsTr();
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installAuthenticationCard];
    };
}

- (void)installAuthenticationCard {
    self.parityScrollView.byRemove();
    self.formScroll = UIScrollView.alloc.init;
    self.formScroll.scrollEnabled = NO;
    [self.view addSubview:self.formScroll];
    [self.formScroll mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];
    self.authCard = JobsAuthCardView.alloc.init;
    self.authCard.minimumRegistrationPasswordLength = 4;
    NSString *key = @"JobsAuthCardDemo.successfulUsername";
    self.authCard.suggestedUsername = [NSUserDefaults.standardUserDefaults stringForKey:key];
    __weak typeof(self) weakSelf = self;
    self.authCard.onSubmit = ^(JobsAuthCardMode mode, NSString *username, __unused NSString *password, __unused BOOL remember) {
        if (mode == JobsAuthCardModeLogin) {
            [NSUserDefaults.standardUserDefaults setObject:username forKey:key];
            weakSelf.authCard.suggestedUsername = username;
        }
        [weakSelf.authCard showFeedback:@"本地校验通过".jobsTr() isError:NO];
    };
    [self.formScroll addSubview:self.authCard];
    [self.authCard mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.formScroll);
        make.width.equalTo(self.formScroll).offset(-32).priority(999);
        make.width.lessThanOrEqualTo(@420);
        make.top.equalTo(self.formScroll).offset(16);
        make.bottom.equalTo(self.formScroll).offset(-16);
    }];
    UITapGestureRecognizer *dismiss = [UITapGestureRecognizer.alloc initWithTarget:self action:@selector(dismissFormKeyboard)];
    dismiss.delegate = self;
    dismiss.cancelsTouchesInView = NO;
    [self.formScroll addGestureRecognizer:dismiss];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(formKeyboardChanged:)
                                               name:UIKeyboardWillChangeFrameNotification object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(formFieldFocused:)
                                               name:UITextFieldTextDidBeginEditingNotification object:nil];
}

- (void)dismissFormKeyboard {
    [self.view endEditing:YES];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gesture shouldReceiveTouch:(UITouch *)touch {
    return ![touch.view isDescendantOfView:self.authCard];
}

- (void)formKeyboardChanged:(NSNotification *)notification {
    if (!self.view.window) {
        return;
    }
    CGRect frame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGRect keyboard = [self.formScroll convertRect:frame fromView:nil];
    CGFloat overlap = CGRectGetHeight(CGRectIntersection(self.formScroll.bounds, keyboard));
    UIEdgeInsets insets = self.formScroll.contentInset;
    insets.bottom = overlap;
    NSTimeInterval duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];
    [UIView animateWithDuration:duration animations:^{
        self.formScroll.contentInset = insets;
        if (overlap > 0) {
            [self showFocusedField:self.authCard.focusedField];
        } else {
            self.formScroll.contentOffset = CGPointZero;
        }
    }];
}

- (void)formFieldFocused:(NSNotification *)notification {
    UITextField *field = notification.object;
    if (self.formScroll.contentInset.bottom > 0 && [field isDescendantOfView:self.authCard]) {
        [self showFocusedField:field];
    }
}

- (void)showFocusedField:(UITextField *)field {
    if (!field) {
        return;
    }
    CGRect frame = [field convertRect:field.bounds toView:self.formScroll];
    [self.formScroll scrollRectToVisible:CGRectInset(frame, 0, -12) animated:NO];
}

- (void)dealloc {
    [NSNotificationCenter.defaultCenter removeObserver:self];
}

@end


@interface JobsAppDoorDemoListVC ()

Prop_strong()UITableView *demoTableView;
Prop_strong()NSArray <UIViewModel *>*demoArr;

-(UIViewModel *)demoViewModelWithTitle:(NSString *)title
                              subTitle:(NSString *)subTitle
                                   cls:(Class)cls
                         requestParams:(nullable id)requestParams;
-(jobsByViewModelBlock _Nonnull)pushDemoViewModel;

@end

@implementation JobsAppDoorDemoListVC

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsAppDoorDemoListVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
                data.byText(@"返回".jobsTr())
                    .byTextCor(JobsLabelColor);
            })
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"JobsAppDoor".jobsTr())
                    .byFont(UIFontWeightRegularSize(17))
                    .byTextCor(JobsLabelColor);
            })
            .byBgCor(JobsSystemBackgroundColor)
            .byNavBgCor(JobsSystemBackgroundColor);
    };
}

-(void)viewDidLoad{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsAppDoorDemoListVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLoad];
        self.view.byBgColor(JobsSystemGroupedBackgroundColor);
        self.makeNavByAlpha(1);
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
    return JobsWidth(78);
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
                                   cls:(Class)cls
                         requestParams:(nullable id)requestParams{
    return self.makeDatas(jobsMakeDecorationModel(^(__kindof JobsDecorationModel * _Nullable model) {
        model.byTitle(title.jobsTr())
            .bySubTitle(subTitle.jobsTr())
            .byCls(cls)
            .byRequestParams(requestParams);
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
                .bySeparatorColor(JobsSeparatorColor)
                .byRowHeight(JobsWidth(78))
                .byEstimatedRowHeight(0)
                .byBgColor(JobsClearColor);
            JobsLayoutDemoGroupedList(tableView, self.gk_navigationBar, self.view);
        });
    };return _demoTableView;
}

-(NSArray<UIViewModel *> *)demoArr{
    if (!_demoArr) {
        JobsAppDoorConfig *style1Config = JobsAppDoorConfig.fullConfig();
        style1Config.registerConfig.byGraphicCaptchaConfig(JobsAppDoorGraphicCaptchaConfig.numberAndEnglishConfig());
        JobsAppDoorConfig *style2Config = JobsAppDoorConfig.fullConfig();
        style2Config.registerConfig.byGraphicCaptchaConfig(JobsAppDoorGraphicCaptchaConfig.allCharactersConfig());
        _demoArr = @[
            [self demoViewModelWithTitle:@"认证卡片"
                                subTitle:@"登录、注册、找回密码"
                                     cls:JobsAuthCardDemoVC.class
                           requestParams:nil],
            [self demoViewModelWithTitle:@"JobsAppDoor-1"
                                subTitle:@"登录注册的第一种表现形式"
                                     cls:JobsAppDoorVC.class
                           requestParams:style1Config],
            [self demoViewModelWithTitle:@"JobsAppDoor-2"
                                subTitle:@"登录注册的第二种表现形式"
                                     cls:JobsAppDoorVC_Style2.class
                           requestParams:style2Config]
        ];
    };return _demoArr;
}

@end
