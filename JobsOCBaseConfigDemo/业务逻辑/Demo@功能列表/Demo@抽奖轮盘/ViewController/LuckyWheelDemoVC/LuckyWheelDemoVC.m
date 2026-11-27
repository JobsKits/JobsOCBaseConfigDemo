//
//  LuckyWheelDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "LuckyWheelDemoVC.h"

@interface LuckyWheelDemoVC ()

Prop_strong()CAGradientLayer *backgroundGradientLayer;
Prop_strong()UIView *stageView;
Prop_strong()UILabel *stageTitleLab;
Prop_strong()UILabel *stageSubTitleLab;
Prop_strong()LuckyWheelView *wheelView;
Prop_strong()UIButton *spinToggleBtn;
Prop_strong()NSMutableArray<LuckyWheelSegment *> *segments;

- (JobsRetImageByVoidBlock _Nonnull)luckyWheelResultToastImage;
-(jobsByLuckyWheelSegmentBlock _Nonnull)showLuckyWheelResultToastBySegment;
-(jobsByBOOLBlock _Nonnull)updateSpinToggleBtnBySpinning;

@end

@implementation LuckyWheelDemoVC

- (void)dealloc{
    JobsNotificationCenter.remove(self);
    JobsLog(@"%@",JobsLocalFunc);
}

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(LuckyWheelDemoVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
                    .byText(@"抽奖转盘".jobsTr())
                    .byFont(UIFontWeightRegularSize(18));
            })
            // 使用原则：底图有 + 底色有 = 优先使用底图数据
            // 以下2个属性的设置，涉及到的UI结论 请参阅父类（BaseViewController）的私有方法：-(void)setBackGround
            // self.viewModel.bgImage = @"内部招聘导航栏背景图".img;/// self.gk_navBackgroundImage 和 self.bgImageView
            .byBgCor(HEXCOLOR(0xFFF7EA))
            .byNavBgCor(HEXCOLOR(0xFFF1E2));/// self.gk_navBackgroundColor 和 self.view.backgroundColor
            //    self.viewModel.navBgImage = @"导航栏左侧底图".img;
    };
}

- (void)viewDidLoad {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(LuckyWheelDemoVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLoad];
        self.view.byBgColor(JobsSystemBackgroundColor);
        self.backgroundGradientLayer.byHidden(NO);
        self.stageView.byVisible(YES);
        self.stageTitleLab.byVisible(YES);
        self.stageSubTitleLab.byVisible(YES);
        self.spinToggleBtn.addOn(self.stageView).byAdd(^(MASConstraintMaker *make) {
            @jobs_strongify(self)
            make.top.equalTo(self.stageSubTitleLab.mas_bottom).offset(JobsWidth(16));
            make.centerX.equalTo(self.stageView);
            make.width.greaterThanOrEqualTo(@(JobsWidth(100)));
            make.height.mas_equalTo(JobsWidth(36));
        });
        self.makeNavByAlpha(1);
        self.wheelView.byVisible(YES);
        self.updateSpinToggleBtnBySpinning(self.wheelView.isSpinning);
        [self applyWheelTheme];
        [NSNotificationCenter.defaultCenter addObserver:self
                                                   selector:@selector(wheelThemeDidChange:)
                                                       name:JobsThemeDidChangeNotification
                                                     object:nil];
    };
}

-(void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
    if (_wheelView) {
        _wheelView.stopSpin();
    }
}

-(void)wheelThemeDidChange:(NSNotification *)notification{
    [self applyWheelTheme];
}

-(void)applyWheelTheme{
    BOOL dark = JobsThemeCenter.shared.isDarkMode;
    UIColor *gradientStart = dark ? HEXCOLOR(0x191821) : HEXCOLOR(0xFFF4E5);
    UIColor *gradientEnd = dark ? HEXCOLOR(0x28212E) : HEXCOLOR(0xF9E7C8);
    self.backgroundGradientLayer.colors = @[
        (__bridge id)gradientStart.CGColor,
        (__bridge id)gradientEnd.CGColor
    ];
    self.stageView.byBgColor(dark ? HEXCOLOR(0x24222D) : HEXCOLOR(0xFFFCF7));
    self.stageView.layer.byBorderColor((dark ? HEXCOLOR(0x575160) : HEXCOLOR(0xE2CCAA)).CGColor);
    self.stageView.layer.byShadowColor((dark ? JobsBlackColor : HEXCOLOR(0xB47722)).CGColor);
    self.stageTitleLab.byTextCor(dark ? HEXCOLOR(0xFFD091) : HEXCOLOR(0x8F5012));
    self.stageSubTitleLab.byTextCor(dark ? HEXCOLOR(0xC5C2CC) : HEXCOLOR(0x5F5660));
    UIColor *buttonText = dark ? HEXCOLOR(0xFFE4BA) : HEXCOLOR(0x5F3B12);
    self.spinToggleBtn
        .jobsResetBtnBgCor(dark ? HEXCOLOR(0x47334D) : HEXCOLOR(0xF6E5C8))
        .jobsResetBtnTitleCor(buttonText)
        .selectedStateTitleColorBy(buttonText);

    NSArray<UIColor *> *sliceColors = dark
        ? @[HEXCOLOR(0x284957), HEXCOLOR(0x574323), HEXCOLOR(0x2A4B42), HEXCOLOR(0x583447)]
        : @[HEXCOLOR(0xBFE5F2), HEXCOLOR(0xFFE2A9), HEXCOLOR(0xCDEBDC), HEXCOLOR(0xF7C5D6)];
    [self.segments enumerateObjectsUsingBlock:^(LuckyWheelSegment *segment, NSUInteger index, BOOL *stop) {
        segment.backgroundColor = sliceColors[index % sliceColors.count];
        segment.textColor = dark ? HEXCOLOR(0xFAF4EF) : HEXCOLOR(0x314255);
    }];
    [self.wheelView setNeedsLayout];
}

-(void)viewDidLayoutSubviews{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(LuckyWheelDemoVC.class, @selector(jobsViewDidLayoutSubviews)))(self, @selector(jobsViewDidLayoutSubviews));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLayoutSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLayoutSubviews];
        self.backgroundGradientLayer.byFrame(self.view.bounds);
        self.stageView.layer.byShadowPath(UIBezierPath.byBezierPathWithRoundedRect(self.stageView.bounds,
                                                                                   JobsWidth(24)).CGPath);
    };
}

-(jobsByBOOLBlock _Nonnull)updateSpinToggleBtnBySpinning{
    @jobs_weakify(self)
    return ^(BOOL spinning){
        @jobs_strongify(self)
        if (!self) return;
        self.spinToggleBtn.bySelected(spinning);
        self.spinToggleBtn.jobsResetBtnTitle(spinning ? @"停止".jobsTr() : @"开始抽奖".jobsTr());
    };
}

-(jobsByLuckyWheelSegmentBlock _Nonnull)showLuckyWheelResultToastBySegment{
    @jobs_weakify(self)
    return ^(LuckyWheelSegment * segment){
        @jobs_strongify(self)
        if (!self) return;
        NSString *result = segment.text ?: @"未知奖项".jobsTr();
        [WHToast showImage:self.luckyWheelResultToastImage()
                   message:[@"抽奖结果：".jobsTr() stringByAppendingString:result]
                  duration:1.5
             finishHandler:nil];
    };
}

- (JobsRetImageByVoidBlock _Nonnull)luckyWheelResultToastImage {
    @jobs_weakify(self)
    return ^UIImage *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        CGSize size = CGSizeMake(JobsWidth(44), JobsWidth(44));
        UIGraphicsImageRendererFormat *format = UIGraphicsImageRendererFormat.defaultFormat;
        format.byOpaque(NO);
        UIGraphicsImageRenderer *renderer = [UIGraphicsImageRenderer.alloc initWithSize:size
                                                                                 format:format];
        return [renderer imageWithActions:^(__unused UIGraphicsImageRendererContext * _Nonnull rendererContext) {
            NSString *emoji = @"🎉";
            UIFont *font = UIFontSystemFontOfSize(size.width * 0.78);
            NSMutableParagraphStyle *paragraphStyle = NSMutableParagraphStyle.new;
            paragraphStyle.byAlignment(NSTextAlignmentCenter);
            NSDictionary<NSAttributedStringKey, id> *attributes = @{
                NSFontAttributeName: font,
                NSParagraphStyleAttributeName: paragraphStyle
            };
            CGSize emojiSize = [emoji sizeWithAttributes:attributes];
            CGRect rect = CGRectMake((size.width - emojiSize.width) / 2.0,
                                     (size.height - emojiSize.height) / 2.0,
                                     emojiSize.width,
                                     emojiSize.height);
            [emoji drawInRect:rect
               withAttributes:attributes];
        }];
    };
}
#pragma mark —— Lazyload
-(NSMutableArray<LuckyWheelSegment *> *)segments{
    if(!_segments){
        _segments = jobsMakeMutArr(^(__kindof NSMutableArray<NSObject *> * _Nullable arr) {
            arr.add([LuckyWheelSegment.alloc initWithText:@"一等奖".jobsTr()
                                                 textFont:UIFontWeightSemiboldSize(JobsWidth(13))
                                                textColor:HEXCOLOR(0x314255)
                                           attributedText:nil
                                          backgroundColor:HEXCOLOR(0xBFE5F2)
                                         placeholderImage:@"gift.fill".sys_img
                                           imageURLString:@"https://picsum.photos/30"])
            .add([LuckyWheelSegment.alloc initWithText:@"二等奖".jobsTr()
                                              textFont:UIFontWeightSemiboldSize(JobsWidth(13))
                                             textColor:HEXCOLOR(0x314255)
                                        attributedText:nil
                                       backgroundColor:HEXCOLOR(0xFFE2A9)
                                      placeholderImage:@"sparkles".sys_img
                                        imageURLString:@"https://picsum.photos/30"])
            .add([LuckyWheelSegment.alloc initWithText:@"三等奖".jobsTr()
                                              textFont:UIFontWeightSemiboldSize(JobsWidth(13))
                                             textColor:HEXCOLOR(0x314255)
                                        attributedText:nil
                                       backgroundColor:HEXCOLOR(0xCDEBDC)
                                      placeholderImage:@"seal.fill".sys_img
                                        imageURLString:@"https://picsum.photos/30"])
            .add([LuckyWheelSegment.alloc initWithText:@"谢谢参与".jobsTr()
                                              textFont:UIFontWeightSemiboldSize(JobsWidth(13))
                                             textColor:HEXCOLOR(0x314255)
                                        attributedText:nil
                                       backgroundColor:HEXCOLOR(0xF7C5D6)
                                      placeholderImage:@"hand.thumbsup.fill".sys_img
                                        imageURLString:@"https://picsum.photos/30"]);
        });
    };return _segments;
}

-(CAGradientLayer *)backgroundGradientLayer{
    if(!_backgroundGradientLayer){
        _backgroundGradientLayer = CAGradientLayer.layer;
        _backgroundGradientLayer.byStartPoint(CGPointMake(0.2, 0));
        _backgroundGradientLayer.byEndPoint(CGPointMake(0.9, 1));
        [self.view.layer insertSublayer:_backgroundGradientLayer atIndex:0];
    };return _backgroundGradientLayer;
}

-(UIView *)stageView{
    if(!_stageView){
        @jobs_weakify(self)
        _stageView = jobsMakeView(^(__kindof UIView * _Nullable view) {
            view
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    @jobs_strongify(self)
                    make.left.equalTo(self.view).offset(JobsWidth(22));
                    make.right.equalTo(self.view).offset(-JobsWidth(22));
                    [self make:make topOffset:JobsWidth(22)];
                    make.bottom.equalTo(self.view).offset(-(JobsBottomSafeAreaHeight() + JobsWidth(28)));
                });
            view.layer
                .byCornerRadius(JobsWidth(24))
                .byBorderWidth(JobsWidth(1))
                .byShadowOpacity(0.16)
                .byShadowOffset(CGSizeMake(0, JobsWidth(12)))
                .byShadowRadius(JobsWidth(24));
        });
    };return _stageView;
}

-(UILabel *)stageTitleLab{
    if(!_stageTitleLab){
        @jobs_weakify(self)
        _stageTitleLab = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label
                .byText(@"LUCKY WHEEL".jobsTr())
                .byFont(UIFontWeightSemiboldSize(JobsWidth(15)))
                .byTextAlignment(NSTextAlignmentCenter)
                .addOn(self.stageView)
                .byAdd(^(MASConstraintMaker *make) {
                    @jobs_strongify(self)
                    make.top.equalTo(self.stageView).offset(JobsWidth(24));
                    make.left.equalTo(self.stageView).offset(JobsWidth(24));
                    make.right.equalTo(self.stageView).offset(-JobsWidth(24));
                    make.height.mas_equalTo(JobsWidth(22));
                });
        });
    };return _stageTitleLab;
}

-(UILabel *)stageSubTitleLab{
    if(!_stageSubTitleLab){
        @jobs_weakify(self)
        _stageSubTitleLab = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label
                .byText(@"转动今日手气".jobsTr())
                .byFont(UIFontWeightRegularSize(JobsWidth(13)))
                .byTextAlignment(NSTextAlignmentCenter)
                .addOn(self.stageView)
                .byAdd(^(MASConstraintMaker *make) {
                    @jobs_strongify(self)
                    make.top.equalTo(self.stageTitleLab.mas_bottom).offset(JobsWidth(4));
                    make.left.equalTo(self.stageView).offset(JobsWidth(24));
                    make.right.equalTo(self.stageView).offset(-JobsWidth(24));
                    make.height.mas_equalTo(JobsWidth(20));
                });
        });
    };return _stageSubTitleLab;
}

-(LuckyWheelView *)wheelView{
    if(!_wheelView){
        @jobs_weakify(self)
        _wheelView = jobsMakeLuckyWheelView(^(__kindof LuckyWheelView * _Nullable wheel) {
            @jobs_strongify(self)
            wheel.bySegments(self.segments)
                .byPointerDirection(JobsDirectionUp)
                .bySpinDuration(3.0)
                .byCustomInitialVelocity(@25)
                .byPanRotationEnabled(YES)
                .bySegmentTap(^(LuckyWheelSegment * _Nonnull segment) {
                    @jobs_strongify(self)
                    if (!self || !self.viewIfLoaded.window) return;
                    self.showLuckyWheelResultToastBySegment(segment);
                })
                .bySegmentLongPress(^(LuckyWheelSegment * _Nonnull segment,
                                      UILongPressGestureRecognizer * _Nonnull gr) {
                 if (gr.state == UIGestureRecognizerStateBegan) {
                     [NSString stringWithFormat:@"长按奖项：%@", segment.text ?: @""].toast();
                 }
             })
            .onSpinningStateChanged(^(BOOL spinning) {
                @jobs_strongify(self)
                if (!self) return;
                self.updateSpinToggleBtnBySpinning(spinning);
            });
            wheel.byTranslatesAutoresizingMaskIntoConstraints(NO)
                .byBgColor(JobsClearColor);
        })
        .addOn(self.stageView)
        .byAdd(^(MASConstraintMaker *make) {
            @jobs_strongify(self)
            make.centerX.equalTo(self.stageView);
            make.centerY.equalTo(self.stageView).offset(JobsWidth(28));
            make.size.mas_equalTo(CGSizeMake(JobsWidth(320), JobsWidth(320)));
        });
    };return _wheelView;
}

-(UIButton *)spinToggleBtn{
    if(!_spinToggleBtn){
        @jobs_weakify(self)
        _spinToggleBtn = BaseButton.jobsInit()
            .jobsResetBtnTitle(@"开始抽奖".jobsTr())
            .selectedStateTitleBy(@"停止".jobsTr())
            .jobsResetBtnTitleFont(UIFontWeightMediumSize(JobsWidth(15)))
            .jobsResetBtnCornerRadiusValue(JobsWidth(18))
            .onClickBy(^(UIButton *x){
                @jobs_strongify(self)
                self.wheelView.toggleSpin();
                self.updateSpinToggleBtnBySpinning(self.wheelView.isSpinning);
            }).onLongPressGestureBy(^(id data){
                JobsOCCoverageLongPressDelivered(data);
                JobsLog(@"");
            })
            .bySize(CGSizeMake(JobsWidth(78), JobsWidth(36)));
    }
    JobsOCCoveragePrepareLongPressButton(_spinToggleBtn, @"jobs.coverage.longPress.LuckyWheelDemoVC.spinToggleBtn");
    return _spinToggleBtn;
}

@end
