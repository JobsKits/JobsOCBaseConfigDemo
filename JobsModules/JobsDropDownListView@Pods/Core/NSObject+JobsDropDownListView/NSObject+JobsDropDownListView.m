//
//  NSObject+JobsDropDownListView.m
//  JobsDropDownListView
//
//  Created by Jobs on 2026年7月6日，星期一.
//

#import "NSObject+JobsDropDownListView.h"

static CGFloat jobsDropDownListViewRowHeightByModel(UIViewModel *model) {
    return JobsDropDownListTBVCell.cellHeightByModel(model);
}

static CGFloat jobsDropDownListViewHeightByModels(NSArray <__kindof UIViewModel *>*models) {
    CGFloat listHeight = 0;
    for (UIViewModel *model in models) {
        listHeight += jobsDropDownListViewRowHeightByModel(model);
    };return listHeight;
}

@implementation NSObject (JobsDropDownListView)

-(JobsDropDownListView *_Nullable)jobsMotivateDropDownListFromView:(UIView *_Nonnull)motivateFromView
                                                         direction:(JobsDropDownListViewDirection)direction
                                                              data:(NSArray <__kindof UIViewModel *>*_Nullable)data
                                                motivateViewOffset:(CGFloat)motivateViewOffset
                                                       finishBlock:(jobsByIDBlock _Nullable)finishBlock{
    if (!motivateFromView || !data.count) return nil;
    UIWindow *window = motivateFromView.window ?: jobsGetMainWindow();
    if (!window) return nil;

    CGRect anchorFrame = [motivateFromView convertRect:motivateFromView.bounds toView:window];
    CGRect safeBounds = UIEdgeInsetsInsetRect(window.bounds, window.safeAreaInsets);
    BOOL opensUp = direction == JobsDropDownListViewDirection_UP;
    CGFloat anchorY = opensUp
        ? CGRectGetMinY(anchorFrame) - motivateViewOffset
        : CGRectGetMaxY(anchorFrame) + motivateViewOffset;
    CGFloat availableHeight = opensUp
        ? anchorY - CGRectGetMinY(safeBounds)
        : CGRectGetMaxY(safeBounds) - anchorY;
    CGFloat contentHeight = jobsDropDownListViewHeightByModels(data);
    CGFloat pixelTolerance = 0.5 / MAX(1, window.screen.scale);
    BOOL fitsContent = contentHeight <= availableHeight + pixelTolerance;
    CGFloat listHeight = fitsContent ? contentHeight : availableHeight;
    if (listHeight <= 0) return nil;

    JobsDropDownListView *dropDownListView = JobsDropDownListView.new.byDirection(direction);
    @jobs_weakify(dropDownListView)
    dropDownListView.actionObjBlock(^(id selectedData) {
        @jobs_strongify(dropDownListView)
        UIControl *motivateControl = [motivateFromView isKindOfClass:UIControl.class]
            ? (UIControl *)motivateFromView
            : nil;
        jobsByCtrlBlock disappearBlock = dropDownListView.dropDownListViewDisappear;
        if (disappearBlock) disappearBlock(motivateControl);
        if (finishBlock) finishBlock(selectedData);
    });
    dropDownListView.jobsReloadDataWithModels(data);
    dropDownListView.tableView
        .byScrollEnabled(!fitsContent)
        .byShowsVerticalScrollIndicator(!fitsContent);
    dropDownListView
        .byFrame(CGRectMake(CGRectGetMinX(anchorFrame),
                            opensUp ? anchorY - listHeight : anchorY,
                            CGRectGetWidth(anchorFrame),
                            listHeight))
        .addOn(window);
    return dropDownListView;
}

@end
