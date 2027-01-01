//
//  UIViewController+TFPopupView.m
//  TFPopupExtra
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "UIViewController+TFPopupView.h"

@implementation UIViewController (TFPopupView)

/// 弹出筛选视图
-(JobsRetViewByVoidBlock _Nonnull)popUpFiltrationView{
    @jobs_weakify(self)
    return ^__kindof UIView *{
        @jobs_strongify(self)
        if (!self) return nil;
        self.popupParameter.byDisuseBackgroundTouchHide(NO);
        if ([self isKindOfClass:UIViewController.class]) {
            [self.filtrationView tf_showFold:self.view
                                 targetFrame:jobsMakeFrameByLocationModelBlock(^(__kindof JobsLocationModel * _Nullable data) {
                data.byJobsWidth(JobsFiltrationView.viewSizeByModel(nil).width)
                    .byJobsHeight(JobsFiltrationView.viewSizeByModel(nil).height);
            })
                                   direction:PopupDirectionTop
                                  popupParam:self.popupParameter];
        };return self.filtrationView;
    };
}
/// 弹出自定义视图
-(JobsRetViewByVoidBlock _Nonnull)popUpCustomView{
    @jobs_weakify(self)
    return ^__kindof UIView *{
        @jobs_strongify(self)
        if (!self) return nil;
        self.popupParameter.byDisuseBackgroundTouchHide(NO);
        if ([self isKindOfClass:UIViewController.class]) {
            [self.customView tf_showFold:self.view
                             targetFrame:jobsMakeFrameByLocationModelBlock(^(__kindof JobsLocationModel * _Nullable data) {
                data.byJobsWidth(JobsCustomView.viewSizeByModel(nil).width)
                    .byJobsHeight(JobsCustomView.viewSizeByModel(nil).height);
            })
                               direction:PopupDirectionTop
                              popupParam:self.popupParameter];
        };return self.customView;
    };
}
/// 关闭弹出的视图
-(jobsByViewBlock _Nonnull)hidePopupView{
    return ^(__kindof UIView *_Nullable view){
        [view tf_hide:nil];
    };
}
#pragma mark —— Prop_strong()JobsFiltrationView *filtrationView;/// 过滤
JobsKey(_filtrationView)
@dynamic filtrationView;
-(JobsFiltrationView *)filtrationView{
    JobsFiltrationView *filtrationView = Jobs_getAssociatedObject(_filtrationView);
    if (!filtrationView) {
        filtrationView = JobsFiltrationView
            .BySize(JobsFiltrationView.viewSizeByModel(nil))
            .JobsRichViewByModel2(nil);
        Jobs_setAssociatedRETAIN_NONATOMIC(_filtrationView, filtrationView)
    }
    return filtrationView;
}

-(void)setFiltrationView:(JobsFiltrationView *)filtrationView{
    Jobs_setAssociatedRETAIN_NONATOMIC(_filtrationView, filtrationView)
}
#pragma mark —— Prop_strong()JobsCustomView *customView;/// 自定义
JobsKey(_customView)
@dynamic customView;
-(JobsCustomView *)customView{
    JobsCustomView *customView = Jobs_getAssociatedObject(_customView);
    if (!customView) {
        customView = JobsCustomView
            .BySize(JobsCustomView.viewSizeByModel(nil))
            .JobsRichViewByModel2(nil);
        Jobs_setAssociatedRETAIN_NONATOMIC(_customView, customView)
    }
    return customView;
}

-(void)setCustomView:(JobsCustomView *)customView{
    Jobs_setAssociatedRETAIN_NONATOMIC(_customView, customView)
}

@end
