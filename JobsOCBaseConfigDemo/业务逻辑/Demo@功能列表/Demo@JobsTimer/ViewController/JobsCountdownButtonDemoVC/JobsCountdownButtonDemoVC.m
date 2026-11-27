//
//  JobsCountdownButtonDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月6日，星期一.
//

#import "JobsCountdownButtonDemoVC.h"

@interface JobsCountdownButtonDemoVC ()

Prop_strong()UIScrollView *settingsScrollView;
Prop_strong()UIStackView *settingsStack;
Prop_strong()UITextField *prefixField;
Prop_strong()UITextField *suffixField;
Prop_strong()JobsOCNumberStepper *startStepper;
Prop_strong()JobsOCNumberStepper *endStepper;
Prop_strong()UIButton *countdownBtn;
Prop_strong()UILabel *stateLab;
Prop_copy()NSString *activePrefix;
Prop_copy()NSString *activeSuffix;
Prop_assign()NSInteger activeEnd;
Prop_assign()BOOL counting;

@end

@implementation JobsCountdownButtonDemoVC

-(void)viewDidLoad{
    [super viewDidLoad];
    self.view.byBgColor(JobsSystemBackgroundColor);
    self.viewModel.textModel.byText(@"倒计时按钮".jobsTr());
    self.makeNavByAlpha(1);

    self.settingsScrollView = jobsMakeScrollView(^(__kindof UIScrollView *scrollView) {
        scrollView.byKeyboardDismissMode(UIScrollViewKeyboardDismissModeInteractive)
            .addOn(self.view)
            .byAdd(^(MASConstraintMaker *make) {
                make.top.equalTo(self.gk_navigationBar.mas_bottom);
                make.left.right.equalTo(self.view);
                make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
            });
    });
    self.settingsStack = jobsMakeStackView(^(__kindof UIStackView *stack) {
        stack.byAxis(UILayoutConstraintAxisVertical)
            .bySpacing(JobsWidth(12))
            .addOn(self.settingsScrollView)
            .byAdd(^(MASConstraintMaker *make) {
                make.edges.equalTo(self.settingsScrollView).insets(UIEdgeInsetsMake(JobsWidth(14), JobsWidth(20), JobsWidth(24), JobsWidth(20)));
                make.width.equalTo(self.settingsScrollView).offset(-JobsWidth(40));
            });
    });

    UILabel *intro = jobsMakeLabel(^(__kindof UILabel *label) {
        label.byText(@"设置只在当前页面有效。倒计时期间无法重复点击。".jobsTr())
            .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
            .byAdjustsFontForContentSizeCategory(YES)
            .byTextCor(JobsLabelColor)
            .byNumberOfLines(0)
            .byAccessibilityIdentifier(@"jobs.countdown.intro");
    });
    self.settingsStack.byAddArrangedSubview(intro);

    self.prefixField = [self makeSettingsFieldWithTitle:@"前缀".jobsTr()
                                                 text:@"倒计时".jobsTr()
                                           identifier:@"jobs.countdown.prefix"];
    self.suffixField = [self makeSettingsFieldWithTitle:@"后缀".jobsTr()
                                                 text:@"秒后再次发送验证码".jobsTr()
                                           identifier:@"jobs.countdown.suffix"];
    self.startStepper = [self addSecondsSettingWithTitle:@"起始秒数".jobsTr()
                                                   value:7
                                              identifier:@"jobs.countdown.start-value"];
    self.endStepper = [self addSecondsSettingWithTitle:@"结束秒数".jobsTr()
                                                 value:0
                                            identifier:@"jobs.countdown.end-value"];

    self.stateLab = jobsMakeLabel(^(__kindof UILabel *label) {
        label.byTextCor(JobsSecondaryLabelColor)
            .byNumberOfLines(0)
            .byHidden(YES)
            .byAccessibilityIdentifier(@"jobs.countdown.status");
    });

    @jobs_weakify(self)
    self.countdownBtn = UIButton.jobsInit()
        .jobsResetBtnBgCor(HEXCOLOR(0x1856A8))
        .jobsResetBtnTitle(@"获取验证码".jobsTr())
        .jobsResetBtnTitleCor(JobsWhiteColor)
        .jobsResetBtnTitleFont(UIFontWeightSemiboldSize(16))
        .jobsResetBtnCornerRadiusValue(JobsWidth(12))
        .byTimerStyle(TimerStyle_anticlockwise)
        .byTimeInterval(1)
        .byClickWhenTimerCycle(NO)
        .byOnTick(^(CGFloat time) {
            @jobs_strongify(self)
            if (!self || !self.counting) return;
            NSInteger seconds = MAX(0, (NSInteger)ceil(time)) + self.activeEnd;
            [self showCountdownValue:seconds];
        })
        .byOnFinish(^(JobsTimer *_Nullable timer) {
            @jobs_strongify(self)
            if (!self || !self.counting) return;
            self.finishCountdown();
        })
        .onClickBy(^(UIButton *button) {
            @jobs_strongify(self)
            if (!self || self.counting) return;
            self.startCountdown();
        });
    self.countdownBtn.titleLabel.byNumberOfLines(0).byTextAlignment(NSTextAlignmentCenter);
    self.countdownBtn.byAccessibilityIdentifier(@"jobs.countdown.button");
    self.settingsStack.byAddArrangedSubview(self.countdownBtn);
    [self.countdownBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_greaterThanOrEqualTo(JobsWidth(54));
    }];
    self.settingsStack.byAddArrangedSubview(self.stateLab);
}

-(void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
    if (self.counting) {
        self.counting = NO;
        self.countdownBtn.timerDestroy();
        self.resetCountdownControls();
    }
}

-(void)dealloc{
    if (_countdownBtn && _counting) {
        _countdownBtn.timerDestroy();
    }
}

-(UITextField *)makeSettingsFieldWithTitle:(NSString *)title
                                      text:(NSString *)text
                                identifier:(NSString *)identifier{
    self.settingsStack.byAddArrangedSubview([self settingsLabelWithText:title]);
    UITextField *field = jobsMakeTextField(^(__kindof UITextField *textField) {
        textField.byText(text)
            .byPlaceholder(title)
            .byTextCor(JobsLabelColor)
            .byBorderStyle(UITextBorderStyleRoundedRect)
            .byAccessibilityIdentifier(identifier);
    });
    field.accessibilityLabel = title;
    self.settingsStack.byAddArrangedSubview(field);
    [field mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_greaterThanOrEqualTo(JobsWidth(44));
    }];
    return field;
}

-(JobsOCNumberStepper *)addSecondsSettingWithTitle:(NSString *)title
                                              value:(NSInteger)value
                                         identifier:(NSString *)identifier{
    JobsOCNumberStepper *stepper = JobsOCNumberStepper.new;
    [stepper configureWithValue:value minimumValue:@0 maximumValue:@3600 stepValue:1];
    stepper.byAccessibilityIdentifier(identifier);
    stepper.textField.accessibilityLabel = title;
    UIStackView *row = jobsMakeStackView(^(__kindof UIStackView *stack) {
        stack.byAxis(UILayoutConstraintAxisHorizontal)
            .byAlignment(UIStackViewAlignmentCenter)
            .bySpacing(JobsWidth(8))
            .byAddArrangedSubview([self settingsLabelWithText:title])
            .byAddArrangedSubview(stepper);
    });
    self.settingsStack.byAddArrangedSubview(row);
    return stepper;
}

-(UILabel *)settingsLabelWithText:(NSString *)title{
    return jobsMakeLabel(^(__kindof UILabel *label) {
        label.byText(title)
            .byTextCor(JobsLabelColor)
            .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleSubheadline])
            .byAdjustsFontForContentSizeCategory(YES)
            .byNumberOfLines(0);
    });
}

-(jobsByVoidBlock _Nonnull)startCountdown{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || self.counting) return;
        [self.view endEditing:YES];
        NSInteger start = self.startStepper.value;
        NSInteger end = self.endStepper.value;
        if (start <= end) {
            self.stateLab.byText(@"起始秒数必须大于结束秒数".jobsTr()).byHidden(NO);
            return;
        }
        self.counting = YES;
        self.activePrefix = self.prefixField.text ?: @"";
        self.activeSuffix = self.suffixField.text ?: @"";
        self.activeEnd = end;
        self.stateLab.byHidden(YES);
        self.prefixField.enabled = NO;
        self.suffixField.enabled = NO;
        self.startStepper.enabled = NO;
        self.endStepper.enabled = NO;
        [self showCountdownValue:start];
        self.countdownBtn.startTimerBy(start - end);
    };
}

-(jobsByVoidBlock _Nonnull)finishCountdown{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.counting = NO;
        self.resetCountdownControls();
        self.stateLab.byText(@"倒计时结束，可以重新获取验证码".jobsTr()).byHidden(NO);
    };
}

-(jobsByVoidBlock _Nonnull)resetCountdownControls{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.prefixField.enabled = YES;
        self.suffixField.enabled = YES;
        self.startStepper.enabled = YES;
        self.endStepper.enabled = YES;
        self.countdownBtn.jobsResetBtnTitle(@"获取验证码".jobsTr()).byEnabled(YES);
    };
}

-(void)showCountdownValue:(NSInteger)seconds{
    NSString *separator = self.activePrefix.length ? @" " : @"";
    NSString *title = [NSString stringWithFormat:@"%@%@%ld%@",
                       self.activePrefix, separator, (long)seconds, self.activeSuffix];
    self.countdownBtn.jobsResetBtnTitle(title);
}

@end
