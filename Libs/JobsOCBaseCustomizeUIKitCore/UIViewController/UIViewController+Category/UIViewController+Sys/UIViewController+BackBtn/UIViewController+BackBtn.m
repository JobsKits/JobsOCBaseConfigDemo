//
//  UIViewController+BackBtn.m
//  JobsNavigationTransitionMgr
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "UIViewController+BackBtn.h"

@implementation UIViewController (BackBtn)

/// GKNavigationBar 返回按钮点击方法
///【子类需要覆写 】创建返回键的点击事件
-(jobsByBtnBlock _Nonnull)backBtnClickEvent{
    @jobs_weakify(self)
    return ^(UIButton *_Nullable sender) {
        @jobs_strongify(self)
        self.jobsBackBtnClickEvent(sender);
    };
}
#pragma mark —— Prop_strong()BaseButton *backBtnCategory;
JobsKey(_backBtnCategory)
static char JobsOCBackButtonLanguageObserverKey;
@dynamic backBtnCategory;
-(BaseButton *)backBtnCategory{
    BaseButton *BackBtnCategory = Jobs_getAssociatedObject(_backBtnCategory);
    if (!BackBtnCategory) {
        @jobs_weakify(self)
        UIColor *backButtonColor = self.viewModel.backBtnTitleModel.textCor ? : JobsLabelColor;
        UIImage *backButtonImage = self.viewModel.backBtnIMG ? : @"全局返回箭头".img;
        BackBtnCategory = BaseButton.jobsInit()
            .jobsResetImagePlacement(NSDirectionalRectEdgeLeading)
            .jobsResetImagePadding(1)
            .jobsResetBtnImage([backButtonImage imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate])
            .jobsResetBtnTitleCor(backButtonColor)
            .jobsResetBtnTitleFont(self.viewModel.backBtnTitleModel.font)
            .jobsResetBtnTitle(@"返回".jobsTr())
            .jobsResetBtnBgCor(JobsClearColor)
            .onClickBy(^(UIButton *x){
                @jobs_strongify(self)
                if (self.objBlock) self.objBlock(x);
                self.backBtnClickEvent(x);
            }).onLongPressGestureBy(^(id data){
                JobsLog(@"");
            });
        BackBtnCategory
            .byTintColor(backButtonColor)
            .byBgColor(JobsClearColor);
        if (!objc_getAssociatedObject(self, &JobsOCBackButtonLanguageObserverKey)) {
            [NSNotificationCenter.defaultCenter addObserver:self
                                                   selector:@selector(jobs_backButtonLanguageDidChange:)
                                                       name:语言切换
                                                     object:nil];
            objc_setAssociatedObject(self, &JobsOCBackButtonLanguageObserverKey, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        }
        Jobs_setAssociatedRETAIN_NONATOMIC(_backBtnCategory, BackBtnCategory)
    };return BackBtnCategory;
}

-(void)jobs_backButtonLanguageDidChange:(NSNotification *)notification {
    BaseButton *button = Jobs_getAssociatedObject(_backBtnCategory);
    button.jobsResetBtnTitle(@"返回".jobsTr());
    [button invalidateIntrinsicContentSize];
    [button.superview setNeedsLayout];
}

-(void)setBackBtnCategory:(UIButton *)backBtnCategory{
    Jobs_setAssociatedRETAIN_NONATOMIC(_backBtnCategory, backBtnCategory)
}
#pragma mark —— Prop_strong()UIBarButtonItem *backBtnCategoryItem;
JobsKey(_backBtnCategoryItem)
@dynamic backBtnCategoryItem;
-(UIBarButtonItem *)backBtnCategoryItem{
    UIBarButtonItem *BackBtnCategoryItem = Jobs_getAssociatedObject(_backBtnCategoryItem);
    if (!BackBtnCategoryItem) {
        BackBtnCategoryItem = UIBarButtonItem.initBy(self.backBtnCategory);
#if defined(__IPHONE_26_0)
        if (@available(iOS 26.0, *)) {
            BackBtnCategoryItem.byHidesSharedBackground(YES);
        }
#endif
        Jobs_setAssociatedRETAIN_NONATOMIC(_backBtnCategoryItem, BackBtnCategoryItem)
    };return BackBtnCategoryItem;
}

-(void)setBackBtnCategoryItem:(UIBarButtonItem *)backBtnCategoryItem{
    Jobs_setAssociatedRETAIN_NONATOMIC(_backBtnCategoryItem, backBtnCategoryItem)
}

@end
