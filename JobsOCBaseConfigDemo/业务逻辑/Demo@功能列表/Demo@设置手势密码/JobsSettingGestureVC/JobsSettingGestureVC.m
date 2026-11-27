//
//  JobsSettingGestureVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "JobsSettingGestureVC.h"

typedef NS_ENUM(NSUInteger, JobsSettingGestureFlowState) {
    JobsSettingGestureFlowStateCreateFirst,
    JobsSettingGestureFlowStateConfirmFirst,
    JobsSettingGestureFlowStateValidate
};

static NSString *const JobsSettingGestureStorageKey = @"JobsGestureLockDefaultKey";

@interface JobsSettingGestureVC ()

Prop_strong()UILabel *topLineLab;
Prop_strong()UISegmentedControl *modeControl;
Prop_strong()UILabel *hintLabel;
Prop_strong()JobsGestureLockView *demoLockView;
Prop_strong()UIButton *clearButton;
Prop_copy()NSString *demoFirstPattern;
Prop_assign()JobsSettingGestureFlowState flowState;
-(void)jobs_recordCoveragePatternResult:(NSString *)result;
#if DEBUG
-(void)jobs_installCoveragePatternControls;
-(void)jobs_coveragePatternButtonTapped:(UIButton *)sender;
#endif

@end

// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_BEGIN JobsSettingGestureVC
@interface JobsSettingGestureVC (JobsPropertyDSLSetterAutogen_58e85fb682)
-(void)setDemoFirstPattern:(NSString * _Nullable)data;
-(void)setFlowState:(JobsSettingGestureFlowState)data;
@end
// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_END JobsSettingGestureVC

@implementation JobsSettingGestureVC

- (instancetype)init{
    NSString *storageKey = JobsSettingGestureStorageKey;
#if DEBUG
    if ([NSProcessInfo.processInfo.arguments containsObject:@"--jobs-coverage-route"]) {
        storageKey = [@"jobs.coverage.gesture." stringByAppendingString:NSUUID.UUID.UUIDString];
    }
#endif
    return [self initWithMode:JobsGestureLockModeCreate
                   storageKey:storageKey];
}

- (void)dealloc{
#if DEBUG
    if ([self.storageKey hasPrefix:@"jobs.coverage.gesture."]) {
        JobsGestureLockVC.deleteGesturePasswordForKey(self.storageKey);
    }
#endif
    JobsLog(@"%@",JobsLocalFunc);
//    JobsRemoveNotification(self);
}

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsSettingGestureVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
                    .byText(@"手势解锁".jobsTr())
                    .byTextCor(JobsLabelColor)
                    .byFont(UIFontWeightRegularSize(16));
            })
            .byBgCor(RGBA_COLOR(255, 238, 221, 1))
            .byNavBgCor(RGBA_COLOR(255, 238, 221, 1))
            .byNavBgImage(@"导航栏左侧底图".img);
    };
}

- (void)viewDidLoad {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsSettingGestureVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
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
        self.topLineLab.byAlpha(1);
        self.hideLegacyGestureSubviews();
        self.modeControl.byAlpha(1);
        self.hintLabel.byAlpha(1);
        self.demoLockView.byAlpha(1);
        self.clearButton.byAlpha(1);
        self.refreshStateFromStorage();
#if DEBUG
        [self jobs_installCoveragePatternControls];
#endif
    };
}
#if DEBUG
-(void)jobs_installCoveragePatternControls{
    if (![NSProcessInfo.processInfo.arguments containsObject:@"--jobs-coverage-route"]) {
        return;
    }
    NSArray<NSString *> *titles = @[@"组件 A", @"组件 B", @"短路径", @"清除测试密码"];
    NSArray<NSString *> *keys = @[@"A", @"B", @"short", @"clear"];
    NSMutableArray<UIButton *> *buttons = NSMutableArray.array;
    for (NSUInteger index = 0; index < titles.count; index++) {
        UIButton *button = jobsMakeButton(^(__kindof UIButton * _Nullable button) {
            button.byTag(index);
            button.jobsResetBtnTitle(titles[index])
                .jobsResetBtnTitleCor(JobsSystemBlueColor)
                .jobsResetBtnTitleFont(UIFontWeightRegularSize(11));
        });
        button.accessibilityIdentifier = [@"jobs.coverage.component.pattern." stringByAppendingString:keys[index]];
        [button addTarget:self action:@selector(jobs_coveragePatternButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
        [buttons addObject:button];
    }
    UIStackView *stack = [UIStackView.alloc initWithArrangedSubviews:buttons];
    stack.axis = UILayoutConstraintAxisHorizontal;
    stack.distribution = UIStackViewDistributionFillEqually;
    [self.view addSubview:stack];
    [stack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view.mas_safeAreaLayoutGuideLeft).offset(8);
        make.right.equalTo(self.view.mas_safeAreaLayoutGuideRight).offset(-8);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-2);
        make.height.mas_equalTo(28);
    }];
}

-(void)jobs_coveragePatternButtonTapped:(UIButton *)sender{
    if (![NSProcessInfo.processInfo.arguments containsObject:@"--jobs-coverage-route"] ||
        ![self.storageKey hasPrefix:@"jobs.coverage.gesture."]) {
        return;
    }
    if (sender.tag == 3) {
        JobsGestureLockVC.deleteGesturePasswordForKey(self.storageKey);
        self.refreshStateFromStorage();
        return;
    }
    NSArray<NSArray<NSNumber *> *> *patterns = @[@[@0, @1, @2, @5], @[@0, @3, @6, @7], @[@0, @1]];
    if (sender.tag >= 0 && (NSUInteger)sender.tag < patterns.count) {
        [self.demoLockView jobs_coverageReplayNodeIndices:patterns[sender.tag]];
    }
}
#endif

#pragma mark —— 一些公有方法
-(JobsRetCGSizeByVoidBlock _Nonnull)getTopLineLabSize{
    @jobs_weakify(self)
    return ^CGSize{
        @jobs_strongify(self)
        if (!self) return (CGSize){0};
        return CGSizeMake(CGRectGetWidth(self.view.bounds), JobsWidth(2));
    };
}
#pragma mark —— 手势流程
-(jobsBySegmentedControlBlock _Nonnull)modeChanged{
    @jobs_weakify(self)
    return ^(UISegmentedControl * sender){
        @jobs_strongify(self)
        if (!self) return;
        self.demoLockView.reset();
        self.byDemoFirstPattern(nil);
        if (sender.jobs_selectedSegmentIndex() == 0) {
            self.byFlowState(JobsSettingGestureFlowStateCreateFirst);
            self.hintLabel.byText(@"绘制新手势（至少 4 个点）".jobsTr());
            self.demoLockView.byHidden(NO);
            return;
        }
        self.byFlowState(JobsSettingGestureFlowStateValidate);
        if ([self hasStoredPattern]()) {
            self.hintLabel.byText(@"请输入手势解锁".jobsTr());
            self.demoLockView.byHidden(NO);
        } else {
            self.hintLabel.byText(@"还没设置手势，先去“设置/重置”".jobsTr());
            self.demoLockView.byHidden(YES);
        }
    };
}

-(void)gestureLockView:(JobsGestureLockView *)lockView didCompletePattern:(NSString *)pattern{
    if (pattern.length < lockView.configuration.minimumPatternLength) {
        self.showErrorAndClear([NSString stringWithFormat:@"至少连接 %lu 个点".jobsTr(),
                                 (unsigned long)lockView.configuration.minimumPatternLength]);
        [self jobs_recordCoveragePatternResult:@"tooShort"];
        return;
    }
    switch (self.flowState) {
        /// 处理首次设置手势
        case JobsSettingGestureFlowStateCreateFirst:
            self.byDemoFirstPattern(pattern);
            self.byFlowState(JobsSettingGestureFlowStateConfirmFirst);
            lockView.showValidationResult(JobsGestureLockValidationResultSuccess);
            self.hintLabel.byText(@"请再绘制一次进行确认".jobsTr());
            [self jobs_recordCoveragePatternResult:@"createFirstAccepted"];
            self.clearGestureTraceAfterDelay();
            break;
        /// 处理二次确认手势
        case JobsSettingGestureFlowStateConfirmFirst:
            if ([self.demoFirstPattern isEqualToString:pattern]) {
                [JobsGestureLockVC saveGesturePassword:pattern forKey:self.storageKey];
                lockView.showValidationResult(JobsGestureLockValidationResultSuccess);
                self.hintLabel.byText(@"设置成功 ✅ 现在可以用它解锁了".jobsTr());
                self.byFlowState(JobsSettingGestureFlowStateValidate);
                self.modeControl.bySelectedSegmentIndex(1);
                [self jobs_recordCoveragePatternResult:@"created"];
                self.clearGestureTraceAfterDelay();
            } else {
                self.byDemoFirstPattern(nil);
                self.byFlowState(JobsSettingGestureFlowStateCreateFirst);
                self.showErrorAndClear(@"两次不一致，请重新设置".jobsTr());
                [self jobs_recordCoveragePatternResult:@"confirmMismatch"];
            }
            break;
        /// 处理验证手势
        case JobsSettingGestureFlowStateValidate:
            if (![self hasStoredPattern]()) {
                self.hintLabel.byText(@"还没设置手势，先去“设置/重置”".jobsTr());
                lockView.reset();
                [self jobs_recordCoveragePatternResult:@"noStoredPattern"];
                return;
            }
            if ([JobsGestureLockVC.gesturePasswordForKey(self.storageKey) isEqualToString:pattern]) {
                lockView.showValidationResult(JobsGestureLockValidationResultSuccess);
                self.hintLabel.byText(@"解锁成功 ✅".jobsTr());
                [self jobs_recordCoveragePatternResult:@"verifySuccess"];
                self.clearGestureTraceAfterDelay();
            } else {
                self.showErrorAndClear(@"手势错误".jobsTr());
                [self jobs_recordCoveragePatternResult:@"verifyWrong"];
            }
            break;
    }
}

// 只观察原状态机已发生的结果，延时清轨迹不覆盖最后一次结果。
-(void)jobs_recordCoveragePatternResult:(NSString *)result {
#if DEBUG
    if (![NSProcessInfo.processInfo.arguments containsObject:@"--jobs-coverage-route"] ||
        ![self.storageKey hasPrefix:@"jobs.coverage.gesture."] || !_hintLabel || !_demoLockView) {
        return;
    }
    NSString *phase;
    switch (self.flowState) {
        case JobsSettingGestureFlowStateCreateFirst:
            phase = @"create";
            break;
        case JobsSettingGestureFlowStateConfirmFirst:
            phase = @"confirm";
            break;
        case JobsSettingGestureFlowStateValidate:
            phase = @"verify";
            break;
        default:
            return;
    }
    _hintLabel.accessibilityIdentifier = @"jobs.coverage.pattern.result";
    _hintLabel.accessibilityValue = result;
    _demoLockView.accessibilityValue = [@"phase:" stringByAppendingString:phase];
#endif
}

-(jobsByBtnBlock _Nonnull)didTapClearButton{
    @jobs_weakify(self)
    return ^(UIButton * sender){
        @jobs_strongify(self)
        if (!self) return;
        self.demoLockView.reset();
        if (self.flowState == JobsSettingGestureFlowStateConfirmFirst) {
            self.byDemoFirstPattern(nil);
            self.byFlowState(JobsSettingGestureFlowStateCreateFirst);
            self.hintLabel.byText(@"请重新设置手势（至少 4 个点）".jobsTr());
            return;
        }
        if ([self hasStoredPattern]()) {
            self.byFlowState(JobsSettingGestureFlowStateValidate);
            self.hintLabel.byText(@"请输入手势解锁".jobsTr());
        } else {
            self.byFlowState(JobsSettingGestureFlowStateCreateFirst);
            self.modeControl.bySelectedSegmentIndex(0);
            self.hintLabel.byText(@"请先设置手势（至少 4 个点）".jobsTr());
        }
        self.demoLockView.byHidden(NO);
    };
}

-(jobsByVoidBlock _Nonnull)refreshStateFromStorage{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.byDemoFirstPattern(nil);
        self.demoLockView.byHidden(NO);
        self.demoLockView.reset();
        if ([self hasStoredPattern]()) {
            self.byFlowState(JobsSettingGestureFlowStateValidate);
            self.modeControl.bySelectedSegmentIndex(1);
            self.hintLabel.byText(@"请输入手势解锁".jobsTr());
            [self jobs_recordCoveragePatternResult:@"readyToVerify"];
        } else {
            self.byFlowState(JobsSettingGestureFlowStateCreateFirst);
            self.modeControl.bySelectedSegmentIndex(0);
            self.hintLabel.byText(@"请先设置手势（至少 4 个点）".jobsTr());
            [self jobs_recordCoveragePatternResult:@"empty"];
        }
    };
}

-(JobsRetBOOLByVoidBlock _Nonnull)hasStoredPattern{
    @jobs_weakify(self)
    return ^BOOL{
        @jobs_strongify(self)
        if (!self) return (BOOL){0};
        return JobsGestureLockVC.gesturePasswordForKey(self.storageKey).length > 0;
    };
}

-(jobsByStrBlock _Nonnull)showErrorAndClear{
    @jobs_weakify(self)
    return ^(NSString * text){
        @jobs_strongify(self)
        if (!self) return;
        self.demoLockView.showValidationResult(JobsGestureLockValidationResultFailure);
        self.hintLabel.byText(text);
        toastBy(text);
        self.clearGestureTraceAfterDelay();
    };
}

-(jobsByVoidBlock _Nonnull)clearGestureTraceAfterDelay{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        @jobs_weakify(self)
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.65 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            @jobs_strongify(self)
            self.demoLockView.reset();
        });
    };
}
#pragma mark —— 私有方法
-(jobsByVoidBlock _Nonnull)hideLegacyGestureSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        NSArray<NSString *> *legacyViewKeys = @[
            @"avatarView",
            @"nameLabel",
            @"indicatorView",
            @"statusLabel",
            @"lockView",
            @"otherAccountButton",
            @"resetButton",
            @"forgotButton"
        ];
        for (NSString *key in legacyViewKeys) {
            UIView *legacyView = [self valueForKey:key];
            legacyView.byHidden(YES);
        }
    };
}

-(jobsByCGFloatBlock _Nonnull)makeNavByAlpha{
    @jobs_weakify(self)
    return ^(CGFloat data){
        @jobs_strongify(self)
        id<AppToolsProtocol> appToolsSelf = (id<AppToolsProtocol>)self;
        appToolsSelf.setGKNav(nil);
        appToolsSelf.setGKNavBackBtn(nil);
        if(self.leftBarButtonItems.count) self.byGKNavLeftBarButtonItems(self.leftBarButtonItems);
        if(self.rightBarButtonItems.count) self.byGKNavRightBarButtonItems(self.rightBarButtonItems);
        self.byGKNavigationBarBlock(^(__kindof GKCustomNavigationBar * _Nullable navigationBar) {
            navigationBar
                .byHidden(!data)
                .byAlpha(data);
        });
    };
}
#pragma mark —— lazyLoad
-(UILabel *)topLineLab{
    if (!_topLineLab) {
        @jobs_weakify(self)
        _topLineLab = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            @jobs_strongify(self)
            label
                .byBgColor(HEXCOLOR(0xF8DA87))
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.left.right.equalTo(self.view);
                    make.top.equalTo(self.gk_navigationBar.mas_bottom);
                    make.height.mas_equalTo(JobsWidth(2));
                });
        });
    };return _topLineLab;
}

-(UISegmentedControl *)modeControl{
    if (!_modeControl) {
        @jobs_weakify(self)
        _modeControl = jobsMakeSegmentedControl(@[@"设置/重置".jobsTr(), @"验证".jobsTr()], ^(__kindof UISegmentedControl * _Nullable segmentedControl) {
            segmentedControl
                .bySelectedSegmentIndex(1)
                .onJobsChange(^(__kindof UIControl * _Nullable control) {
                    weak_self.modeChanged((UISegmentedControl *)control);
                })
                .byAccessibilityIdentifier(@"jobs.gestureLock.modeControl")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.topLineLab.mas_bottom).offset(JobsWidth(10));
                    make.left.right.equalTo(self.view).inset(JobsWidth(20));
                    make.height.mas_equalTo(JobsWidth(34));
                });
        });
        [JobsThemeCenter.shared bindObject:_modeControl
                                     slot:@"JobsSettingGesture.modeControl"
                                    apply:^(__kindof UISegmentedControl *control, JobsThemeCenter *center) {
            UIColor *trackColor = center.resolvedColorForKey(JobsThemeColorKeyBackgroundSecondary);
            UIColor *thumbColor = center.resolvedColorForKey(JobsThemeColorKeyTextPrimary);
            UIColor *selectedTextColor = center.resolvedColorForKey(JobsThemeColorKeyBackgroundPrimary);
            control.bySelectedSegmentTintColor(thumbColor)
                .byBgColor(trackColor);
            NSDictionary *normalAttributes = @{NSForegroundColorAttributeName: thumbColor};
            NSDictionary *selectedAttributes = @{NSForegroundColorAttributeName: selectedTextColor};
            [control setTitleTextAttributes:normalAttributes forState:UIControlStateNormal];
            [control setTitleTextAttributes:normalAttributes forState:UIControlStateHighlighted];
            [control setTitleTextAttributes:selectedAttributes forState:UIControlStateSelected];
            [control setTitleTextAttributes:selectedAttributes forState:UIControlStateSelected | UIControlStateHighlighted];
        }];
    }
    return _modeControl;
}

-(UILabel *)hintLabel{
    if (!_hintLabel) {
        _hintLabel = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label
                .byTextCor(JobsLabelColor)
                .byFont(UIFontWeightMediumSize(15))
                .byTextAlignment(NSTextAlignmentCenter)
                .byNumberOfLines(0)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.modeControl.mas_bottom).offset(JobsWidth(14));
                    make.left.right.equalTo(self.view).inset(JobsWidth(20));
                });
        });
    };return _hintLabel;
}

-(JobsGestureLockView *)demoLockView{
    if (!_demoLockView) {
        JobsGestureLockView *lockView = [JobsGestureLockView.alloc initWithConfiguration:JobsGestureLockConfiguration.defaultConfiguration()];
        _demoLockView = lockView;
        lockView.byDelegate(self)
            .byBgColor(JobsClearColor)
            .addOn(self.view)
            .byAdd(^(MASConstraintMaker *make) {
                make.top.equalTo(self.hintLabel.mas_bottom).offset(JobsWidth(16));
                make.left.right.equalTo(self.view).inset(JobsWidth(25));
                make.height.equalTo(lockView.mas_width);
            });
    }
#if DEBUG
    _demoLockView.accessibilityIdentifier = @"jobs.coverage.surface.JobsSettingGestureVC.demoLockView";
#endif
    return _demoLockView;
}

-(UIButton *)clearButton{
    if (!_clearButton) {
        @jobs_weakify(self)
        _clearButton = jobsMakeButton(^(__kindof UIButton * _Nullable button) {
            button
                .jobsResetBtnTitle(@"清除/重来".jobsTr())
                .jobsResetBtnTitleCor(JobsSystemBlueColor)
                .jobsResetBtnTitleFont(UIFontWeightMediumSize(16))
                .jobsResetBtnBgCor(JobsSystemGreenColor)
                .jobsResetBtnCornerRadiusValue(JobsWidth(10))
                .onClickBy(^(__kindof UIButton * _Nullable sender) {
                    weak_self.didTapClearButton(sender);
                })
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.demoLockView.mas_bottom).offset(JobsWidth(16));
                    make.centerX.equalTo(self.view);
                    make.size.mas_equalTo(CGSizeMake(JobsWidth(136), JobsWidth(44)));
                    make.bottom.lessThanOrEqualTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-JobsWidth(12));
                });
        });
    };return _clearButton;
}

// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_BEGIN JobsSettingGestureVC
-(JobsRetJobsSettingGestureVCByJobsSettingGestureFlowStateBlock _Nonnull)byFlowState{
    @jobs_weakify(self)
    return ^__kindof JobsSettingGestureVC * _Nullable(JobsSettingGestureFlowState data){
        @jobs_strongify(self)
        [self setFlowState:data];
        return self;
    };
}

-(JobsRetJobsSettingGestureVCByNSStringBlock _Nonnull)byDemoFirstPattern{
    @jobs_weakify(self)
    return ^__kindof JobsSettingGestureVC * _Nullable(NSString * _Nullable data){
        @jobs_strongify(self)
        [self setDemoFirstPattern:data];
        return self;
    };
}
// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_END JobsSettingGestureVC

@end
