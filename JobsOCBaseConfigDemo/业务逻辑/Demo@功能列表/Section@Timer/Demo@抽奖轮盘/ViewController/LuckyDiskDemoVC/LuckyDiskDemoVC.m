//
//  LuckyDiskDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "LuckyDiskDemoVC.h"

@interface LuckyDiskDemoVC ()

Prop_strong() NSURL *videoURL;
Prop_strong() NSString *result;
Prop_strong() __kindof NSArray *itemTitleArray;      //< 奖品标题数组（懒加载）
Prop_strong() UIImageView *rotaryTable;
              //< 顶部灯光背景图（懒加载）
Prop_strong() UIView *itemBorderView;
                //< 高亮边框（懒加载）
Prop_strong() NSTimer *itemBorderTimer;
Prop_strong() NSTimer *fastTimer;
Prop_strong() NSTimer *slowTimer;
Prop_strong() NSTimer *resultTimer;
Prop_assign() NSInteger fastIndex;
Prop_assign() NSInteger slowIndex;
Prop_assign() NSInteger selectedIndex;
Prop_strong() UIButton *startButton;
                 //< 开始抽奖按钮（懒加载）
Prop_strong() UILabel *startLabel;
                   //< 按钮内部文字（懒加载）
Prop_strong() UIView *lotteryResultView;
             //< 抽奖结果弹窗（懒加载）
Prop_strong() UIView *lotteryResultBgView;
           //< 弹窗背景遮罩（懒加载）
Prop_strong() UILabel *resultLabel;
                  //< 弹窗中奖结果文案（懒加载）
Prop_strong() UIScrollView *contentScrollView;
Prop_strong() UIImageView *backgroundImageView;
Prop_strong() UIView *itemContainerView;
Prop_strong() NSMutableArray <UIImageView *>*prizeImageViewMutArr;
Prop_strong() NSMutableArray <UILabel *>*prizeTitleLabelMutArr;
Prop_strong() UIButton *resultCloseButton;
Prop_strong() UIImageView *resultBackgroundImageView;

-(JobsRetLuckyDiskDemoVCByStrBlock _Nonnull)byResult;

@end

// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_BEGIN LuckyDiskDemoVC
@interface LuckyDiskDemoVC (JobsPropertyDSLSetterAutogen_4f851ab77b)
-(void)setFastIndex:(NSInteger)data;
-(void)setFastTimer:(NSTimer * _Nullable)data;
-(void)setSelectedIndex:(NSInteger)data;
-(void)setSlowIndex:(NSInteger)data;
-(void)setSlowTimer:(NSTimer * _Nullable)data;
@end
// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_END LuckyDiskDemoVC

@implementation LuckyDiskDemoVC

-(JobsRetLuckyDiskDemoVCByStrBlock _Nonnull)byResult{
    @jobs_weakify(self)
    return ^__kindof LuckyDiskDemoVC *_Nullable(NSString *_Nullable string){
        @jobs_strongify(self)
        if (!self) return nil;
        [self setResult:string];
        return self;
    };
}

- (void)viewDidLoad {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(LuckyDiskDemoVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLoad];
        @jobs_weakify(self)
        self.contentScrollView.addOn(self.view);
        self.backgroundImageView.addOn(self.contentScrollView);
        self.rotaryTable.byAlpha(1.0f).addOn(self.contentScrollView);
        self.itemContainerView.addOn(self.contentScrollView);
        NSArray *itemImgArray =
        @[@"LuckDraw_1",@"LuckDraw_2",@"LuckDraw_3",@"LuckDraw_4",
          @"LuckDraw_10",@"LuckDraw_5",@"LuckDraw_9",@"LuckDraw_8",
          @"LuckDraw_7",@"LuckDraw_6"];
        // 上排 4 个
        for (int i = 0; i < 4; i++) {
            UIImageView *img = jobsMakeImageView(^(__kindof UIImageView * _Nullable imageView) {
                imageView
                    .byImage(((NSString *)itemImgArray[i]).img)
                    .byFrame(CGRectMake(i * ScaleW(82), 0, ScaleW(78), ScaleW(80)))
                    .addOn(self.itemContainerView);
            });
            [self.prizeImageViewMutArr addObject:img];
            UILabel *label = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
                label
                    .byText(self.itemTitleArray[i])
                    .byTextCor(UIColor.whiteColor)
                    .byFont(UIFontSystemFontOfSize(ScaleW(13)))
                    .byTextAlignment(NSTextAlignmentCenter)
                    .byFrame(CGRectMake(0, ScaleW(63), ScaleW(78), ScaleW(13)))
                    .addOn(img);
            });
            [self.prizeTitleLabelMutArr addObject:label];
        }
        // 中间 2 个
        for (int i = 0; i < 2; i++) {
            UIImageView *img = jobsMakeImageView(^(__kindof UIImageView * _Nullable imageView) {
                imageView
                    .byImage(((NSString *)itemImgArray[i + 4]).img)
                    .byFrame(CGRectMake(i * (ScaleW(78) + ScaleW(169)),
                                        ScaleW(84),
                                        ScaleW(78),
                                        ScaleW(80)))
                    .addOn(self.itemContainerView);
            });
            [self.prizeImageViewMutArr addObject:img];
            UILabel *label = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
                label
                    .byText(self.itemTitleArray[i + 4])
                    .byTextCor(UIColor.whiteColor)
                    .byFont(UIFontSystemFontOfSize(ScaleW(13)))
                    .byTextAlignment(NSTextAlignmentCenter)
                    .byFrame(CGRectMake(0, ScaleW(63), ScaleW(78), ScaleW(13)))
                    .addOn(img);
            });
            [self.prizeTitleLabelMutArr addObject:label];
        }
        // 下排 4 个
        for (int i = 0; i < 4; i++) {
            UIImageView *img = jobsMakeImageView(^(__kindof UIImageView * _Nullable imageView) {
                imageView
                    .byImage(((NSString *)itemImgArray[i + 6]).img)
                    .byFrame(CGRectMake(i * ScaleW(82), ScaleW(168), ScaleW(78), ScaleW(80)))
                    .addOn(self.itemContainerView);
            });
            [self.prizeImageViewMutArr addObject:img];
            UILabel *label = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
                label
                    .byText(self.itemTitleArray[i + 6])
                    .byTextCor(UIColor.whiteColor)
                    .byFont(UIFontSystemFontOfSize(ScaleW(13)))
                    .byTextAlignment(NSTextAlignmentCenter)
                    .byFrame(CGRectMake(0, ScaleW(63), ScaleW(78), ScaleW(13)))
                    .addOn(img);
            });
            [self.prizeTitleLabelMutArr addObject:label];
        }
        // 高亮边框（懒加载：初始 alpha = 0）
        self.itemBorderView
            .byFrame(CGRectMake(ScaleW(-1), ScaleW(-1), ScaleW(80), ScaleW(82)))
            .addOn(self.itemContainerView);
        // 开始抽奖按钮（懒加载）
        self.startButton
            .jobsResetBtnBgImage(@"LuckDraw_button".img)
            .onClickBy(^(__kindof UIButton * _Nullable button) {
                weak_self.startButtonEvent(button);
            })
            .byFrame(CGRectMake(ScaleW(82.5), ScaleW(93.5), ScaleW(160), ScaleW(60.5)))
            .byAlpha(1.0f)
            .addOn(self.itemContainerView);
        // 按钮内标题（懒加载）
        self.startLabel
            .byText(@"开始抽奖".jobsTr())
            .byTextCor(RGB_COLOR(65, 155, 9))
            .byFont(UIFontSystemFontOfSize(ScaleW(15)))
            .byFrame(CGRectMake(ScaleW(56), ScaleW(22), ScaleW(82), ScaleW(15)))
            .addOn(self.startButton);
        self.startLabel.byAlpha(1.0f);
    };
}

-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    self.itemBorderTimer = [NSTimer timerWithTimeInterval:0.5
                                                 target:self
                                               selector:@selector(itemBorderTimerEvent)
                                               userInfo:nil
                                                repeats:YES];
    [NSRunLoop.mainRunLoop addTimer:self.itemBorderTimer forMode:NSRunLoopCommonModes];
}

-(void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
    [self.itemBorderTimer invalidate];
    [self.fastTimer invalidate];
    [self.slowTimer invalidate];
    [self.resultTimer invalidate];
    self.itemBorderTimer = nil;
    self.fastTimer = nil;
    self.slowTimer = nil;
    self.resultTimer = nil;
    self.startButton.byUserInteractionEnabled(YES);
    self.itemBorderView.byAlpha(0);
    if (_lotteryResultBgView) {
        _lotteryResultBgView.byAlpha(0);
        _lotteryResultView.byAlpha(0);
    }
}

-(void)viewDidLayoutSubviews{
    [super viewDidLayoutSubviews];
    CGRect bounds = self.view.bounds;
    CGRect safeFrame = UIEdgeInsetsInsetRect(bounds, self.view.safeAreaInsets);
    CGFloat top = CGRectGetMinY(safeFrame);
    UIView *navigationBar = self.gk_navigationBar;
    if (navigationBar.superview && !navigationBar.hidden) {
        CGRect navigationFrame = [self.view convertRect:navigationBar.bounds fromView:navigationBar];
        top = MAX(top, CGRectGetMaxY(navigationFrame));
    }
    self.contentScrollView.byFrame(CGRectMake(0, top, CGRectGetWidth(bounds),
                                              MAX(0, CGRectGetMaxY(safeFrame) - top)));
    CGFloat artworkWidth = CGRectGetWidth(bounds);
    CGSize imageSize = self.backgroundImageView.image.size;
    CGFloat artworkHeight = imageSize.width > 0 ? artworkWidth * imageSize.height / imageSize.width : ScaleW(835);
    self.contentScrollView.byContentSize(CGSizeMake(artworkWidth, artworkHeight));
    self.backgroundImageView.byFrame(CGRectMake(0, 0, artworkWidth, artworkHeight));
    self.rotaryTable.byFrame(CGRectMake((artworkWidth - ScaleW(366)) / 2.0, ScaleW(218),
                                       ScaleW(366), ScaleW(318)));
    self.itemContainerView.byFrame(CGRectMake((artworkWidth - ScaleW(325)) / 2.0, ScaleW(248),
                                             ScaleW(325), ScaleW(248)));
    if (_lotteryResultBgView) {
        _lotteryResultBgView.byFrame(bounds);
        _lotteryResultView.byFrame([self resultFrameInSafeArea]);
    }
}

-(CGRect)resultFrameInSafeArea{
    CGRect safeFrame = UIEdgeInsetsInsetRect(self.view.bounds, self.view.safeAreaInsets);
    CGFloat width = ScaleW(325);
    CGFloat height = ScaleW(386);
    return CGRectMake(CGRectGetMidX(safeFrame) - width / 2.0,
                      CGRectGetMidY(safeFrame) - height / 2.0,
                      width,
                      height);
}

#pragma mark —— 抽奖逻辑

- (jobsByVoidBlock _Nonnull)getLotteryInfo {
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.byFastIndex(0);
        self.bySlowIndex(-1);
        self.bySelectedIndex(arc4random() % 10);
        if (self.selectedIndex < 4) {
            self.byResult(self.itemTitleArray[self.selectedIndex]);
        } else if (self.selectedIndex == 4) {
            self.byResult(@"2018跳币");
        } else if (self.selectedIndex == 5) {
            self.byResult(@"88跳币");
        } else if (self.selectedIndex == 6) {
            self.byResult(@"28朵花");
        } else if (self.selectedIndex == 7) {
            self.byResult(@"128跳币");
        } else if (self.selectedIndex == 8) {
            self.byResult(@"528跳币");
        } else if (self.selectedIndex == 9) {
            self.byResult(@"128朵花");
        }
        // 显示高亮边框（alpha 唤起）
        self.itemBorderView.byAlpha(1.0f);
        self.fastTimer =
        [NSTimer scheduledTimerWithTimeInterval:0.1
                                         target:self
                                       selector:@selector(fastTimerEvent)
                                       userInfo:nil
                                        repeats:YES];
        [[NSRunLoop currentRunLoop] addTimer:self.fastTimer
                                     forMode:NSRunLoopCommonModes];
    };
}

-(jobsByBtnBlock _Nonnull)startButtonEvent{
    @jobs_weakify(self)
    return ^(UIButton * sender){
        @jobs_strongify(self)
        if (!self) return;
        self.startButton.byUserInteractionEnabled(NO);
        self.getLotteryInfo();
    };
}
#pragma mark —— 边框灯光动画
- (void)itemBorderTimerEvent {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(LuckyDiskDemoVC.class, @selector(jobsItemBorderTimerEvent)))(self, @selector(jobsItemBorderTimerEvent));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsItemBorderTimerEvent{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        if (self.rotaryTable.tag == 100) {
            self.rotaryTable
                .byImage(@"bg_lamp_2".img)
                .byTag(101);
        } else if (self.rotaryTable.tag == 101) {
            self.rotaryTable
                .byImage(@"bg_lamp_1".img)
                .byTag(100);
        }
    };
}
#pragma mark —— 快速移动动画
- (void)fastTimerEvent {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(LuckyDiskDemoVC.class, @selector(jobsFastTimerEvent)))(self, @selector(jobsFastTimerEvent));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsFastTimerEvent{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.byFastIndex(self.fastIndex + 1);
        NSInteger idx = self.fastIndex % 10;
        if (idx == 0) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(-1), ScaleW(-1), ScaleW(80), ScaleW(82)));
        } else if (idx == 1) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(82) - ScaleW(1), ScaleW(-1), ScaleW(80), ScaleW(82)));
        } else if (idx == 2) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(2 * 82) - ScaleW(1), ScaleW(-1), ScaleW(80), ScaleW(82)));
        } else if (idx == 3) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(3 * 82) - ScaleW(1), ScaleW(-1), ScaleW(80), ScaleW(82)));
        } else if (idx == 4) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(3 * 82) - ScaleW(1), ScaleW(84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 5) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(3 * 82) - ScaleW(1), ScaleW(2 * 84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 6) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(2 * 82) - ScaleW(1), ScaleW(2 * 84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 7) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(82) - ScaleW(1), ScaleW(2 * 84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 8) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(-1), ScaleW(2 * 84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 9) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(-1), ScaleW(84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        }
        if (self.fastIndex >= 29) {
            self.fastTimer.invalidate;
            self.byFastTimer(nil);
            self.slowTimer =
            [NSTimer scheduledTimerWithTimeInterval:0.45
                                             target:self
                                           selector:@selector(slowTimerEvent)
                                           userInfo:nil
                                            repeats:YES];
            [[NSRunLoop currentRunLoop] addTimer:self.slowTimer
                                         forMode:NSRunLoopCommonModes];
        }
    };
}
#pragma mark —— 慢速移动动画
- (void)slowTimerEvent {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(LuckyDiskDemoVC.class, @selector(jobsSlowTimerEvent)))(self, @selector(jobsSlowTimerEvent));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsSlowTimerEvent{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.bySlowIndex(self.slowIndex + 1);
        NSInteger idx = self.slowIndex % 10;
        if (idx == 0) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(-1), ScaleW(-1), ScaleW(80), ScaleW(82)));
        } else if (idx == 1) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(82) - ScaleW(1), ScaleW(-1), ScaleW(80), ScaleW(82)));
        } else if (idx == 2) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(2 * 82) - ScaleW(1), ScaleW(-1), ScaleW(80), ScaleW(82)));
        } else if (idx == 3) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(3 * 82) - ScaleW(1), ScaleW(-1), ScaleW(80), ScaleW(82)));
        } else if (idx == 4) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(3 * 82) - ScaleW(1), ScaleW(84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 5) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(3 * 82) - ScaleW(1), ScaleW(2 * 84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 6) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(2 * 82) - ScaleW(1), ScaleW(2 * 84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 7) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(82) - ScaleW(1), ScaleW(2 * 84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 8) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(-1), ScaleW(2 * 84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        } else if (idx == 9) {
            self.itemBorderView.byFrame(CGRectMake(ScaleW(-1), ScaleW(84) - ScaleW(1), ScaleW(80), ScaleW(82)));
        }
        if (self.slowIndex >= self.selectedIndex) {
            self.slowTimer.invalidate;
            self.bySlowTimer(nil);
            self.resultTimer = [NSTimer scheduledTimerWithTimeInterval:1.5 repeats:NO block:^(NSTimer *timer) {
                @jobs_strongify(self)
                if (!self || !self.viewIfLoaded.window) return;
                self.resultTimer = nil;
                self.startButton.byUserInteractionEnabled(YES);
                self.showLotteryResultView();
            }];
        }
    };
}
#pragma mark —— 结果弹窗
- (jobsByVoidBlock _Nonnull)showLotteryResultView {
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        // 触发懒加载
        (void)self.lotteryResultBgView;
        (void)self.lotteryResultView;
        self.lotteryResultBgView.byAlpha(1.0f);
        self.lotteryResultBgView.byBgColor([UIColor clearColor]);
        self.lotteryResultView.byAlpha(1.0f);
        CGRect resultFrame = [self resultFrameInSafeArea];
        self.lotteryResultView.byFrame(CGRectOffset(resultFrame, 0, CGRectGetHeight(self.view.bounds)));
        // 更新中奖文案
        self.resultLabel.byText([NSString stringWithFormat:@"恭喜您获得%@!", self.result]);
        UIView.jobsAnimate(0.3,
            ^{
            self.lotteryResultView.byFrame(resultFrame);
            self.lotteryResultBgView.byBgColor(RGBA_COLOR(0, 0, 0, 0.7));
        });
    };
}

-(jobsByBtnBlock _Nonnull)closeButtonEvent{
    @jobs_weakify(self)
    return ^(UIButton * sender){
        @jobs_strongify(self)
        if (!self) return;
        UIView.jobsAnimate(0.2,
            ^{
            self.lotteryResultView.byAlpha(0.0f);
            self.lotteryResultBgView.byAlpha(0.0f);
        });
    };
}
#pragma mark —— 懒加载属性
- (__kindof NSArray *)itemTitleArray {
    if (!_itemTitleArray) {
        _itemTitleArray = jobsMakeMutArr(^(__kindof NSMutableArray<NSObject *> * _Nullable arr) {
            arr.add(@"3跳币")
                .add(@"嘉年华门票")
                .add(@"8跳币")
                .add(@"10朵花")
                .add(@"128朵花")
                .add(@"2018跳币")
                .add(@"528跳币")
                .add(@"128跳币")
                .add(@"28朵花")
                .add(@"88跳币");
        });
    };return _itemTitleArray;
}

- (UIScrollView *)contentScrollView {
    if (!_contentScrollView) {
        _contentScrollView = jobsMakeScrollView(^(__kindof UIScrollView * _Nullable scrollView) {
            scrollView
                .byBounces(NO)
                .byShowsVerticalScrollIndicator(NO)
                .byShowsHorizontalScrollIndicator(NO)
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever);
        });
    };return _contentScrollView;
}

- (UIImageView *)backgroundImageView {
    if (!_backgroundImageView) {
        _backgroundImageView = jobsMakeImageView(^(__kindof UIImageView * _Nullable imageView) {
            imageView.byImage(@"LuckDraw_bg".img);
        });
    };return _backgroundImageView;
}

- (UIView *)itemContainerView {
    if (!_itemContainerView) {
        _itemContainerView = jobsMakeView(^(UIView *object){});
    };return _itemContainerView;
}

- (NSMutableArray<UIImageView *> *)prizeImageViewMutArr {
    if (!_prizeImageViewMutArr) {
        _prizeImageViewMutArr = NSMutableArray.array;
    };return _prizeImageViewMutArr;
}

- (NSMutableArray<UILabel *> *)prizeTitleLabelMutArr {
    if (!_prizeTitleLabelMutArr) {
        _prizeTitleLabelMutArr = NSMutableArray.array;
    };return _prizeTitleLabelMutArr;
}

- (UIImageView *)rotaryTable {
    if (!_rotaryTable) {
        _rotaryTable = jobsMakeImageView(^(__kindof UIImageView * _Nullable imageView) {
            imageView
                .byImage(@"bg_lamp_1".img)
                .byTag(100)
                .byAlpha(0.0f);   // 初始不显示，外部用 alpha = 1 唤起
        });
    };return _rotaryTable;
}

- (UIView *)itemBorderView {
    if (!_itemBorderView) {
        _itemBorderView = jobsMakeView(^(__kindof UIView * _Nullable view) {
            view
                .byAlpha(0.0f) // 初始隐藏
                .byLayer(^(CALayer *layer) {
                    layer
                        .byBorderColor(RGB_COLOR(247, 227, 2).CGColor)
                        .byBorderWidth(ScaleW(2));
                })
                .byCornerRadius(ScaleW(12));
        });
    };return _itemBorderView;
}

- (UIButton *)startButton {
    if (!_startButton) {
        _startButton = jobsMakeButton(^(__kindof UIButton * _Nullable button) {
            button.byAlpha(0.0f);
        });
    };return _startButton;
}

- (UILabel *)startLabel {
    if (!_startLabel) {
        _startLabel = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label.byAlpha(0.0f);
        });
    };return _startLabel;
}

- (UIView *)lotteryResultBgView {
    if (!_lotteryResultBgView) {
        _lotteryResultBgView = jobsMakeView(^(__kindof UIView * _Nullable view) {
            view
                .byFrame(self.view.bounds)
                .byBgColor(UIColor.clearColor)
                .byAlpha(0.0f)
                .addOn(self.view);
        });
    };return _lotteryResultBgView;
}

- (UIView *)lotteryResultView {
    if (!_lotteryResultView) {
        _lotteryResultView = jobsMakeView(^(__kindof UIView * _Nullable view) {
            view
                .byAlpha(0.0f)
                .addOn(self.view);
        });
        // 关闭按钮
        self.resultCloseButton
            .byFrame(CGRectMake(ScaleW(140.5), ScaleW(342), ScaleW(44), ScaleW(44)))
            .addOn(_lotteryResultView);
        // 弹窗背景图
        self.resultBackgroundImageView
            .byFrame(CGRectMake(0, 0, ScaleW(325), ScaleW(341)))
            .addOn(_lotteryResultView);
        // 中奖结果文案（懒加载）
        self.resultLabel.addOn(_lotteryResultView);
    };return _lotteryResultView;
}

- (UIButton *)resultCloseButton {
    if (!_resultCloseButton) {
        @jobs_weakify(self)
        _resultCloseButton = jobsMakeButton(^(__kindof UIButton * _Nullable button) {
            button
                .jobsResetBtnImage(@"pop_video_close".img)
                .byAccessibilityLabel(@"关闭".jobsTr())
                .onClickBy(^(__kindof UIButton * _Nullable button) {
                    weak_self.closeButtonEvent(button);
                });
        });
    };return _resultCloseButton;
}

- (UIImageView *)resultBackgroundImageView {
    if (!_resultBackgroundImageView) {
        _resultBackgroundImageView = jobsMakeImageView(^(__kindof UIImageView * _Nullable imageView) {
            imageView.byImage(@"bg_video".img);
        });
    };return _resultBackgroundImageView;
}

- (UILabel *)resultLabel {
    if (!_resultLabel) {
        _resultLabel = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label
                .byTextCor(RGB_COLOR(243, 246, 25))
                .byFont(UIFontSystemFontOfSizeAndWeight(ScaleW(18), ScaleW(1.5)))
                .byTextAlignment(NSTextAlignmentCenter)
                .byFrame(CGRectMake(0, ScaleW(155), ScaleW(325), ScaleW(18)));
        });
    };return _resultLabel;
}

// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_BEGIN LuckyDiskDemoVC
-(JobsRetLuckyDiskDemoVCByNSIntegerBlock _Nonnull)byFastIndex{
    @jobs_weakify(self)
    return ^__kindof LuckyDiskDemoVC * _Nullable(NSInteger data){
        @jobs_strongify(self)
        [self setFastIndex:data];
        return self;
    };
}

-(JobsRetLuckyDiskDemoVCByNSIntegerBlock _Nonnull)bySelectedIndex{
    @jobs_weakify(self)
    return ^__kindof LuckyDiskDemoVC * _Nullable(NSInteger data){
        @jobs_strongify(self)
        [self setSelectedIndex:data];
        return self;
    };
}

-(JobsRetLuckyDiskDemoVCByNSIntegerBlock _Nonnull)bySlowIndex{
    @jobs_weakify(self)
    return ^__kindof LuckyDiskDemoVC * _Nullable(NSInteger data){
        @jobs_strongify(self)
        [self setSlowIndex:data];
        return self;
    };
}

-(JobsRetLuckyDiskDemoVCByNSTimerBlock _Nonnull)byFastTimer{
    @jobs_weakify(self)
    return ^__kindof LuckyDiskDemoVC * _Nullable(NSTimer * _Nullable data){
        @jobs_strongify(self)
        [self setFastTimer:data];
        return self;
    };
}

-(JobsRetLuckyDiskDemoVCByNSTimerBlock _Nonnull)bySlowTimer{
    @jobs_weakify(self)
    return ^__kindof LuckyDiskDemoVC * _Nullable(NSTimer * _Nullable data){
        @jobs_strongify(self)
        [self setSlowTimer:data];
        return self;
    };
}
// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_END LuckyDiskDemoVC
@end
