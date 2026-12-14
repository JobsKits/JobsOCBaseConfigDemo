//
//  JobsOCMediaGridMenuVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaGridMenuVC.h"
#import "JobsOCAsyncMediaGridDemoVC.h"
#import "JobsOCUIKitMediaGridDemoVC.h"

static NSString * const JobsOCMediaGridMenuReuseIdentifier = @"JobsOCMediaGridMenuRow";

@interface JobsOCMediaGridMenuVC () <UITableViewDataSource, UITableViewDelegate>

Prop_strong() UITableView *demoTableView;

@end

@implementation JobsOCMediaGridMenuVC

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    NSString *title = self.demoNavigationTitle().jobsTr();
    self.byTitle(title);
    self.gk_navTitle = title;
}

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"九宫格";
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installDemoList];
    };
}

- (void)installDemoList {
    self.parityScrollView.byRemove();
    self.demoTableView
        .addOn(self.view)
        .byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.gk_navigationBar.mas_bottom);
            make.leading.trailing.bottom.equalTo(self.view);
        });
}

- (UITableView *)demoTableView {
    if (!_demoTableView) {
        _demoTableView = jobsMakeTableViewByInsetGrouped(^(__kindof UITableView *tableView) {
            // 使用原生数据源，避免数据源代理在角色探测时回绕到自己。
            tableView.dataSource = self;
            tableView.delegate = self;
            tableView
                .byRowHeight(UITableViewAutomaticDimension)
                .byEstimatedRowHeight(64)
                .byRegisterCellOnID(UITableViewCell.class, JobsOCMediaGridMenuReuseIdentifier)
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .byAccessibilityIdentifier(@"jobs.mediaGrid.demo.menu")
                .byBgColor(JobsSystemGroupedBackgroundColor);
        });
    }
    return _demoTableView;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 2;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:JobsOCMediaGridMenuReuseIdentifier
                                                           forIndexPath:indexPath];
    NSArray<NSString *> *titles = @[@"UIKit 的九宫格", @"JobsAsyncUIKit 的九宫格"];
    NSArray<NSString *> *subtitles = @[@"原生缩略图、编辑与全屏预览", @"异步缩略图、编辑与全屏预览"];
    NSArray<NSString *> *icons = @[@"square.grid.3x3", @"square.grid.3x3.fill"];
    NSArray<NSString *> *identifiers = @[@"jobs.mediaGrid.demo.uikit", @"jobs.mediaGrid.demo.async"];
    NSUInteger row = indexPath.row;
    UIListContentConfiguration *content = [UIListContentConfiguration subtitleCellConfiguration];
    content.text = titles[row].jobsTr();
    content.secondaryText = subtitles[row].jobsTr();
    content.textProperties.color = JobsLabelColor;
    content.secondaryTextProperties.color = [JobsLabelColor colorWithAlphaComponent:0.68];
    content.secondaryTextProperties.numberOfLines = 0;
    content.image = [UIImage systemImageNamed:icons[row]];
    cell.contentConfiguration = content;
    cell.byAccessibilityIdentifier(identifiers[row]);
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSArray<Class> *destinations = @[JobsOCUIKitMediaGridDemoVC.class, JobsOCAsyncMediaGridDemoVC.class];
    UIViewController *destination = [destinations[indexPath.row] new];
    [self.navigationController pushViewController:destination animated:YES];
}

@end
