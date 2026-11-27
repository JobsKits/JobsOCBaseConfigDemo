//
//  JobsOCDemoGroupedListLayout.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

#ifndef JobsOCDemoGroupedListLayout_h
#define JobsOCDemoGroupedListLayout_h

NS_INLINE CGFloat JobsDemoContentTopSpacing(void) {
    return JobsWidth(16);
}

NS_INLINE void JobsLayoutDemoGroupedList(UITableView *table, UIView *navigationBar, UIView *contentView) {
    table
        .byEstimatedSectionHeaderHeight(0)
        .byEstimatedSectionFooterHeight(0)
        .bySectionFooterHeight(CGFLOAT_MIN)
        .bySectionHeaderTopPadding(0)
        .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
        .byContentInset(UIEdgeInsetsMake(JobsDemoContentTopSpacing(), 0, JobsWidth(10), 0))
        .addOn(contentView)
        .byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(navigationBar.mas_bottom);
            make.left.right.equalTo(contentView);
            make.bottom.equalTo(contentView.mas_safeAreaLayoutGuideBottom);
        });
}

#endif
