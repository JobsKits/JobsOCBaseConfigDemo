//
//  JXCategoryViewWithHeaderViewVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "JXCategoryViewWithHeaderViewVC.h"
#import "../../../../../Commons/App工具类/测试支持/JobsOCCoverageGestureProbe/JobsOCCoverageGestureProbe.h"

@interface JXCategoryViewWithHeaderViewVC ()

Prop_strong()BaseButton *ruleBtn;
Prop_strong()JXCategoryTitleView *categoryView;
Prop_strong()JXPagerView *pagerView;
Prop_strong()BaiShaETProjCollectionHeaderView *collectionHeaderView;
Prop_copy()NSArray<NSString *> *categoryTitles;

@end

@implementation JXCategoryViewWithHeaderViewVC

- (void)loadView {
    [super loadView];
    self.viewModel
        .byBgCor(JobsSystemBackgroundColor)
        .byNavBgCor(JobsSystemBackgroundColor)
        .byNavBgImage(nil)
        .byTextModelBlock(^(__kindof UITextModel *model) {
            model.byText(@"VIP俱乐部".jobsTr())
                 .byTextCor(JobsLabelColor)
                 .byFont(UIFontWeightSemiboldSize(18));
        });
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.topLineLab.byHidden(YES);
    self.byRightBarButtonItems(@[UIBarButtonItem.initBy(self.ruleBtn)]);
    self.makeNavByAlpha(1);
    [self reloadLocalizedContent];
    self.pagerView.byVisible(YES);
    self.categoryView.byVisible(YES);
    [NSNotificationCenter.defaultCenter addObserver:self
                                           selector:@selector(languageDidChange:)
                                               name:语言切换
                                             object:nil];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self reloadLocalizedNavigationTitle];
}

- (void)languageDidChange:(NSNotification *)notification {
    [self reloadLocalizedNavigationTitle];
    [self reloadLocalizedContent];
}

- (void)reloadLocalizedNavigationTitle {
    NSString *title = @"VIP俱乐部".jobsTr();
    self.title = title;
    self.viewModel.textModel.byText(title);
    self.byGKNavTitle(title);
    // 在父类装配导航栏后替换目录传入的自适应标题。
    UIView *titleView = self.gk_navTitleViewBy(jobsMakeViewModel(^(__kindof UIViewModel *model) {
        model.byTextModelBlock(^(__kindof UITextModel *textModel) {
            textModel.byText(title)
                .byTextCor(JobsLabelColor)
                .byFont(UIFontWeightSemiboldSize(17));
        });
    }));
    UILabel *titleLabel = self.gk_navMainTitleLab;
    if (titleView && titleLabel) {
        titleView.accessibilityLabel = nil;
        titleView.accessibilityElements = @[titleLabel];
        titleLabel.isAccessibilityElement = YES;
        titleLabel.byAccessibilityIdentifier(@"jobs.jx.header.navigationTitle");
    }
}

- (void)reloadLocalizedContent {
    self.ruleBtn.jobsResetBtnTitle(@"VIP規則".jobsTr());
    self.collectionHeaderView.jobsRichViewByModel(nil);
    self.jobs_ensureDemoThemeButton();
}

#pragma mark - JXPagerViewDelegate

- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView {
    return self.collectionHeaderView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return (NSUInteger)ceil(BaiShaETProjCollectionHeaderView.viewSizeByModel(nil).height);
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return 48;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.categoryTitles.count;
}

- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index {
    return (id<JXPagerViewListViewDelegate>)JXCategoryViewWithHeaderViewSubVC.new.byJobsTag(index);
}

- (void)pagerView:(JXPagerView *)pagerView mainTableViewDidScroll:(UIScrollView *)scrollView {
    CGFloat offset = scrollView.contentOffset.y + scrollView.adjustedContentInset.top;
    [self.collectionHeaderView scrollViewDidScrollWithContentOffsetY:offset];
}

#pragma mark - Views

- (JXPagerView *)pagerView {
    if (!_pagerView) {
        _pagerView = jobsMakeCategoryPagerView(self);
        _pagerView.defaultSelectedIndex = 1;
        _pagerView.mainTableView
            .byBounces(YES)
            .byAlwaysBounceVertical(YES)
            .byBgColor(JobsSystemBackgroundColor)
            .byAccessibilityIdentifier(@"jobs.jx.header.pager");
        _pagerView.addOn(self.view).byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.gk_navigationBar.mas_bottom);
            make.left.right.equalTo(self.view);
            make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
        });
    }
    return _pagerView;
}

- (BaiShaETProjCollectionHeaderView *)collectionHeaderView {
    if (!_collectionHeaderView) {
        _collectionHeaderView = BaiShaETProjCollectionHeaderView.new.byZoom(YES);
        _collectionHeaderView.jobsRichViewByModel(nil);
    }
    return _collectionHeaderView;
}

- (JXCategoryTitleView *)categoryView {
    if (!_categoryView) {
        @jobs_weakify(self)
        _categoryView = jobsMakeCategoryTitleView(^(JXCategoryTitleView *view) {
            @jobs_strongify(self)
            if (!self) return;
            view.byTitleSelectedColor(JobsLabelColor)
                .byTitleColor(JobsLabelColor)
                .byTitleFont(UIFontWeightRegularSize(15))
                .byTitleSelectedFont(UIFontWeightSemiboldSize(15))
                .byTitles(self.categoryTitles)
                .byIndicators(jobsMakeMutArr(^(NSMutableArray *indicators) {
                    indicators.add(jobsMakeCategoryIndicatorLineView(^(JXCategoryIndicatorLineView *indicator) {
                        indicator.indicatorColor = JobsSystemBlueColor;
                        indicator.indicatorHeight = 3;
                        indicator.indicatorWidth = 24;
                    }));
                }))
                .byDefaultSelectedIndex(1)
                .byCellSpacing(12)
                .byListContainer((id<JXCategoryViewListContainer>)self.pagerView.listContainerView)
                .byDelegate(self)
                .byBgColor(JobsSecondarySystemBackgroundColor)
                .byAccessibilityIdentifier(@"jobs.jx.header.tabs");
        });
    }
    return _categoryView;
}

- (BaseButton *)ruleBtn {
    if (!_ruleBtn) {
        @jobs_weakify(self)
        _ruleBtn = BaseButton.jobsInit()
            .jobsResetBtnTitle(@"VIP規則".jobsTr())
            .onClickBy(^(UIButton *button) {
                @jobs_strongify(self)
                if (!self) return;
                if (self.objBlock) {
                    self.objBlock(button);
                } else {
                    toastBy(@"VIP規則".jobsTr());
                }
            }).onLongPressGestureBy(^(id data) {
                JobsOCCoverageLongPressDelivered(data);
            });
        JobsOCCoveragePrepareLongPressButton(_ruleBtn, @"jobs.coverage.longPress.JXCategoryViewWithHeaderViewVC.ruleBtn");
    }
    return _ruleBtn;
}

- (NSArray<NSString *> *)categoryTitles {
    if (!_categoryTitles) {
        _categoryTitles = @[@"Lv 0", @"Lv 1", @"Lv 2", @"Lv 3", @"Lv 4", @"Lv 5"];
    }
    return _categoryTitles;
}

@end
