//
//  JobsAsyncUIKitDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitDemoVC.h"
#import "JobsAsyncUIKitControlsDemoVC.h"
#import "JobsAsyncUIKitMomentsDemoVC.h"

static NSString * const JobsAsyncUIKitDemoReuseIdentifier = @"JobsAsyncUIKitDemoRow";

@interface JobsAsyncUIKitDemoVC () <UITableViewDataSource, UITableViewDelegate>

Prop_strong() UITableView *demoTableView;

@end

@implementation JobsAsyncUIKitDemoVC

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    NSString *title = self.demoNavigationTitle().jobsTr();
    self.byTitle(title);
    self.gk_navTitle = title;
}

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"JobsAsyncUIKit";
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
                .byRegisterCellOnID(UITableViewCell.class, JobsAsyncUIKitDemoReuseIdentifier)
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .byBgColor(JobsSystemGroupedBackgroundColor);
        });
    }
    return _demoTableView;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 2;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:JobsAsyncUIKitDemoReuseIdentifier
                                                           forIndexPath:indexPath];
    NSArray<NSString *> *titles = @[@"控件全配置", @"朋友圈"];
    NSArray<NSString *> *subtitles = @[@"按 UIKit 类型独立测试控件", @"图文时间线、九宫格和互动"];
    NSArray<NSString *> *icons = @[@"slider.horizontal.3", @"rectangle.stack"];
    NSArray<NSString *> *identifiers = @[@"jobs.asyncUIKit.controls", @"jobs.asyncUIKit.moments"];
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
    NSArray<Class> *destinations = @[JobsAsyncUIKitControlsDemoVC.class, JobsAsyncUIKitMomentsDemoVC.class];
    UIViewController *destination = [destinations[indexPath.row] new];
    [self.navigationController pushViewController:destination animated:YES];
}

@end
