//
//  JobsAsyncUIKitComponentDemoVC+UIRefreshControl.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIRefreshControl.h"
#import "JobsAsyncUIKitComponentDemoVC+SampleTable.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIRefreshControl)

- (void)showRefreshControl {
    self.sampleRowCount = 3;
    UITableView *table = [self installSampleTableWithController:NO];
    UIRefreshControl *refresh = [UIRefreshControl new];
    refresh.attributedTitle = [[NSAttributedString alloc] initWithString:@"下拉刷新".jobsTr()];
    [refresh addTarget:self action:@selector(refreshSample:) forControlEvents:UIControlEventValueChanged];
    table.refreshControl = refresh;
    self.sampleStatus.byText(@"下拉刷新".jobsTr());
}

- (void)refreshSample:(UIRefreshControl *)sender {
    self.refreshCount++;
    self.sampleStatus.byText([NSString stringWithFormat:@"刷新：%lu".jobsTr(), (unsigned long)self.refreshCount]);
    [sender endRefreshing];
}

@end
