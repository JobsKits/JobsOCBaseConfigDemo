//
//  JobsOCAppSwitchDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月23日，星期一.
//

#import "JobsOCAppSwitchDemoVC.h"
#import "../../../../Commons/App工具类/JobsOCDemoGroupedListLayout.h"
#import "UIViewController+BaseNavigationBar.h"

#if __has_include(<JobsByOCPods/JobsByOCPods.h>)
#import <JobsByOCPods/JobsByOCPods.h>
#else
#import "JobsByOCPods.h"
#endif

#if __has_include(<JobsMakes/JobsMakes.h>)
#import <JobsMakes/JobsMakes.h>
#else
#import "JobsMakes.h"
#endif

typedef struct {
    __unsafe_unretained NSString *title;
    __unsafe_unretained NSString *url;
} JobsOCAppSwitchDestination;

static const JobsOCAppSwitchDestination JobsOCAppSwitchDestinations[] = {
    { @"Swift", @"jobsswiftdemo://launch" },
    { @"SwiftUI", @"jobsswiftuidemo://launch" },
    { @"Flutter", @"jobsflutterdemo://launch" }
};

@implementation JobsOCAppSwitchDemoVC

-(void)loadView{
    [super loadView];
    self.viewModel
        .byBackBtnTitleModelBlock(^(UITextModel *model) {
            model.byText(@"返回".jobsTr())
                .byTextCor(JobsLabelColor);
        })
        .byTextModelBlock(^(UITextModel *model) {
            model.byText(@"应用间跳转".jobsTr())
                .byFont(UIFontWeightRegularSize(17))
                .byTextCor(JobsLabelColor);
        })
        .byBgCor(JobsSystemGroupedBackgroundColor)
        .byNavBgCor(JobsSystemGroupedBackgroundColor);
}

-(void)viewDidLoad{
    [super viewDidLoad];
    self.makeNavByAlpha(1);
    jobsMakeTableViewByInsetGrouped(^(UITableView *tableView) {
        tableView.byDelegate(self)
            .byDataSource(self)
            .byRowHeight(UITableViewAutomaticDimension)
            .byEstimatedRowHeight(56)
            .byBgColor(JobsSystemGroupedBackgroundColor);
        JobsLayoutDemoGroupedList(tableView, self.gk_navigationBar, self.view);
    });
}

-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return CGFLOAT_MIN;
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return sizeof(JobsOCAppSwitchDestinations) / sizeof(JobsOCAppSwitchDestinations[0]);
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    UITableViewCell *cell = JobsRegisterDequeueTableViewSubtitleCell(UITableViewCell);
    JobsOCAppSwitchDestination destination = JobsOCAppSwitchDestinations[indexPath.row];
    cell.accessibilityIdentifier = [@"jobs.appSwitch.open." stringByAppendingString:destination.title];
    return cell
        .byTextLabel(^(UILabel *label) {
            label.byText(destination.title)
                .byTextCor(JobsLabelColor);
            label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
            label.adjustsFontForContentSizeCategory = YES;
        })
        .byDetailTextLabel(^(UILabel *label) {
            label.byText(destination.url)
                .byTextCor(JobsSecondaryLabelColor)
                .byNumberOfLines(0);
            label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleCaption1];
            label.adjustsFontForContentSizeCategory = YES;
        })
        .byAccessoryType(UITableViewCellAccessoryDisclosureIndicator)
        .byBgColor(JobsSecondarySystemGroupedBackgroundColor);
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];

    JobsOCAppSwitchDestination destination = JobsOCAppSwitchDestinations[indexPath.row];
    __weak typeof(self) weakSelf = self;
    // 直接使用系统异步打开结果，安装状态以 iOS 实际处理结果为准。
    [UIApplication.sharedApplication openURL:destination.url.jobsURL()
                                      options:@{}
                            completionHandler:^(BOOL opened) {
        typeof(self) self = weakSelf;
        if (opened || !self.viewIfLoaded.window || self.presentedViewController) {
            return;
        }

        UIAlertController *alert = JobsMakeAlertControllerBy(jobsMakeAlertModel(^(JobsAlertModel *model) {
            model.byAlertControllerTitle(destination.title)
                .byMessage(@"无法打开目标应用，请确认已安装。".jobsTr())
                .byPreferredStyle(UIAlertControllerStyleAlert);
        }));
        alert.add(JobsMakeAlertActionBy(jobsMakeAlertModel(^(JobsAlertModel *model) {
            model.byAlertActionTitle(@"确定".jobsTr())
                .byAlertActionStyle(UIAlertActionStyleDefault);
        })));
        [self presentViewController:alert animated:YES completion:nil];
    }];
}

@end
