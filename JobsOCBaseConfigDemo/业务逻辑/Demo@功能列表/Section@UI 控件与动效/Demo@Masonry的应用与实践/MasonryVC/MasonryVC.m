//
//  MasonryVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "MasonryVC.h"

#if __has_include(<GKCustomNavigationBarExtra/UIViewController+GKCustomNavigationBar.h>)
#import <GKCustomNavigationBarExtra/UIViewController+GKCustomNavigationBar.h>
#else
#import "UIViewController+GKCustomNavigationBar.h"
#endif

#if __has_include(<JobsOCUILabelScrolling/JobsOCUILabelScrolling.h>)
#import <JobsOCUILabelScrolling/JobsOCUILabelScrolling.h>
#else
#import "JobsOCUILabelScrolling.h"
#endif

@implementation MasonryVC

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(MasonryVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
                data.byText(@"Masonry的应用与实践".jobsTr())
                    .byAttributedTitle(nil)
                    .byTextCor(JobsLabelColor)
                    .byFont(UIFontWeightSemiboldSize(17));
            })
            .byBgCor(JobsSystemBackgroundColor)
            .byNavBgCor(JobsSystemBackgroundColor);
    };
}

-(void)viewDidLoad {
    [super viewDidLoad];
    self.view.byBgColor(JobsSystemBackgroundColor);
    self.makeNavByAlpha(1);
    [self installAnimationDemos];
}

-(void)viewWillAppear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(MasonryVC.class, @selector(jobsViewWillAppear)))(self, @selector(jobsViewWillAppear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewWillAppear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewWillAppear:animated];

        // 页面入口可能在加载时先装配目录用的自适应标题。
        UIViewModel *navigationTitleModel = jobsMakeViewModel(^(__kindof UIViewModel *model) {
            model.byTextModelBlock(^(__kindof UITextModel *textModel) {
                textModel.byText(@"Masonry的应用与实践".jobsTr())
                    .byTextCor(JobsLabelColor)
                    .byFont(UIFontWeightSemiboldSize(17));
            });
        });
        [self jobsConfigureGKScrollingTitleWithModel:navigationTitleModel
                                      configureLabel:^(UILabel *titleLabel) {
            titleLabel.accessibilityIdentifier = @"jobs.navigation.scrollingTitle";
            titleLabel.byTextDisplayMode(JobsLabelTextDisplayModeScrolling);
        }];
    };
}

-(void)installAnimationDemos {
    UIScrollView *scrollView = jobsMakeScrollView(nil);
    scrollView.addOn(self.view).byAdd(^(MASConstraintMaker *make) {
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    });
    UIStackView *stack = [[UIStackView alloc] initWithArrangedSubviews:@[]];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 14;
    stack.addOn(scrollView).byAdd(^(MASConstraintMaker *make) {
        make.edges.equalTo(scrollView).insets(UIEdgeInsetsMake(16, 16, 20, 16));
        make.width.equalTo(scrollView).offset(-32);
    });
    [self installPositionDemoIn:stack];
    [self installSizeDemoIn:stack];
    [self installAlignmentDemoIn:stack];
}

-(UIView *)addStageTo:(UIStackView *)stack
                title:(NSString *)title
               action:(void (^)(UIView *stage))action {
    UIView *card = jobsMakeView(^(UIView *view) {
        view.byBgColor(UIColor.secondarySystemGroupedBackgroundColor)
            .byCornerRadius(14);
    });
    [stack addArrangedSubview:card];
    UIView *stage = jobsMakeView(^(UIView *view) {
        view.byBgColor(UIColor.tertiarySystemGroupedBackgroundColor)
            .byCornerRadius(10)
            .byClipsToBounds(YES);
    });
    UIButton *button = jobsMakeButton(^(UIButton *button) {
        button.jobsResetBtnTitle(title.jobsTr())
            .jobsResetBtnTitleFont(UIFontWeightSemiboldSize(16))
            .jobsResetBtnTitleCor(UIColor.systemBlueColor)
            .onClickBy(^(UIButton *sender) {
                [stage layoutIfNeeded];
                action(stage);
                if (UIAccessibilityIsReduceMotionEnabled()) {
                    [stage layoutIfNeeded];
                } else {
                    UIView.jobsAnimate(0.35, ^{
                        [stage layoutIfNeeded];
                    });
                }
            });
    });
    button.addOn(card).byAdd(^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(card).inset(8);
        make.height.mas_greaterThanOrEqualTo(44);
    });
    stage.addOn(card).byAdd(^(MASConstraintMaker *make) {
        make.top.equalTo(button.mas_bottom);
        make.left.right.bottom.equalTo(card).inset(10);
        make.height.mas_equalTo(68);
    });
    return stage;
}

-(void)installPositionDemoIn:(UIStackView *)stack {
    UIView *marker = jobsMakeView(^(UIView *view) {
        view.byBgColor(UIColor.systemBlueColor).byCornerRadius(10);
    });
    __block BOOL moved = NO;
    __block MASConstraint *centerOffset;
    UIView *stage = [self addStageTo:stack title:@"位置移动" action:^(UIView *stage) {
        moved = !moved;
        centerOffset.offset(moved ? 66 : 0);
    }];
    marker.addOn(stage).byAdd(^(MASConstraintMaker *make) {
        centerOffset = make.centerX.equalTo(stage);
        make.centerY.equalTo(stage);
        make.size.mas_equalTo(CGSizeMake(44, 30));
    });
}

-(void)installSizeDemoIn:(UIStackView *)stack {
    UIView *marker = jobsMakeView(^(UIView *view) {
        view.byBgColor(UIColor.systemTealColor).byCornerRadius(10);
    });
    __block BOOL expanded = NO;
    UIView *stage = [self addStageTo:stack title:@"尺寸变化" action:^(UIView *stage) {
        expanded = !expanded;
        [marker mas_updateConstraints:^(MASConstraintMaker *make) {
            make.width.mas_equalTo(expanded ? 126 : 58);
            make.height.mas_equalTo(expanded ? 48 : 28);
        }];
    }];
    marker.addOn(stage).byAdd(^(MASConstraintMaker *make) {
        make.center.equalTo(stage);
        make.width.mas_equalTo(58);
        make.height.mas_equalTo(28);
    });
}

-(void)installAlignmentDemoIn:(UIStackView *)stack {
    MSMineView2 *panel = MSMineView2.alloc.init;
    panel.jobsRichViewByModel(nil);
    panel.byCornerRadius(12).byClipsToBounds(YES);
    __block BOOL alignTrailing = NO;
    UIView *stage = [self addStageTo:stack title:@"对齐切换" action:^(UIView *stage) {
        alignTrailing = !alignTrailing;
        [panel mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(stage);
            make.width.equalTo(stage).multipliedBy(0.91);
            make.height.mas_equalTo(52);
            if (alignTrailing) {
                make.right.equalTo(stage).offset(-4);
            } else {
                make.left.equalTo(stage).offset(4);
            }
        }];
    }];
    panel.addOn(stage).byAdd(^(MASConstraintMaker *make) {
        make.centerY.equalTo(stage);
        make.width.equalTo(stage).multipliedBy(0.91);
        make.height.mas_equalTo(52);
        make.left.equalTo(stage).offset(4);
    });
}

@end
