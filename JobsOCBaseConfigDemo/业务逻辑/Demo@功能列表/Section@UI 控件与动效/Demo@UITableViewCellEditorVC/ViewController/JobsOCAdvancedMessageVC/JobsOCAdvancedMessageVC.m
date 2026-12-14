//
//  JobsOCAdvancedMessageVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCAdvancedMessageVC.h"
#import <Masonry/Masonry.h>

@interface JobsOCAdvancedMessageVC ()

@property (nonatomic, strong) JobsOCEditableListView *messageList;

@end

@implementation JobsOCAdvancedMessageVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.systemBackgroundColor;
    self.title = @"进阶系统消息页面".jobsTr();
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"xmark"]
        style:UIBarButtonItemStylePlain target:self action:@selector(close)];
    self.navigationItem.rightBarButtonItem.accessibilityLabel = @"关闭".jobsTr();
    UISegmentedControl *layout = [[UISegmentedControl alloc] initWithItems:@[@"UITableView", @"UICollectionView"]];
    layout.selectedSegmentIndex = 0;
    layout.accessibilityIdentifier = @"jobs.advancedMessages.presentation";
    [layout addTarget:self action:@selector(changeLayout:) forControlEvents:UIControlEventValueChanged];
    [self.view addSubview:layout];
    [layout mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(8);
        make.left.equalTo(self.view).offset(12);
        make.right.equalTo(self.view).offset(-12);
    }];

    NSArray<NSString *> *titles = @[@"维护公告", @"系统更新", @"登录通知", @"服务提醒", @"活动消息"];
    NSArray<NSString *> *details = @[@"系统将于今晚维护，维护期间部分服务暂停。",
                                   @"系统已就绪，可以查看本次更新。",
                                   @"检测到新的设备登录，请核对会话。",
                                   @"请查看待处理的服务事项。",
                                   @"功能实验室的活动已更新。"];
    NSMutableArray<JobsOCListItem *> *items = [NSMutableArray arrayWithCapacity:titles.count];
    for (NSUInteger index = 0; index < titles.count; index++) {
        NSString *identifier = [NSString stringWithFormat:@"message-%lu", (unsigned long)index];
        [items addObject:[[JobsOCListItem alloc] initWithIdentifier:identifier title:titles[index].jobsTr()
                                                          subtitle:details[index].jobsTr() payload:nil]];
    }

    __weak typeof(self) weakSelf = self;
    JobsOCEditableListModel *model = [[JobsOCEditableListModel alloc] init];
    model.byItems(items).bySwipeEnabled(YES).byLongPressEnabled(YES).byLocalize(^NSString *(NSString *text) {
        return text.jobsTr();
    }).bySelection(^(JobsOCListItem *item) {
        [weakSelf showMessage:item];
    }).bySwipeActions(^NSArray<JobsOCListAction *> *(JobsOCListItem *item) {
        if (![item.identifier isEqualToString:@"message-0"]) {
            return nil;
        }
        return [weakSelf extraActions];
    });

    self.messageList = [[JobsOCEditableListView alloc] initWithModel:model presenter:self];
    [self.view addSubview:self.messageList];
    [self.messageList mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(layout.mas_bottom).offset(6);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];
}

- (NSArray<JobsOCListAction *> *)extraActions {
    __weak typeof(self) weakSelf = self;
    return @[
        [[JobsOCListAction alloc] initWithTitle:@"详情".jobsTr() image:[UIImage systemImageNamed:@"doc.text"]
                                        color:UIColor.systemIndigoColor perform:^(JobsOCListItem *item) {
            [weakSelf showMessage:item];
        }],
        [[JobsOCListAction alloc] initWithTitle:@"复制".jobsTr() image:[UIImage systemImageNamed:@"doc.on.doc"]
                                        color:UIColor.systemBlueColor perform:^(JobsOCListItem *item) {
            UIPasteboard.generalPasteboard.string = item.title;
        }],
        [[JobsOCListAction alloc] initWithTitle:@"复制内容".jobsTr() image:[UIImage systemImageNamed:@"text.document"]
                                        color:[UIColor colorWithRed:0.12 green:0.41 blue:0.44 alpha:1] perform:^(JobsOCListItem *item) {
            UIPasteboard.generalPasteboard.string = item.subtitle;
        }],
        [[JobsOCListAction alloc] initWithTitle:@"分享".jobsTr() image:[UIImage systemImageNamed:@"square.and.arrow.up"]
                                        color:[UIColor colorWithRed:0.36 green:0.28 blue:0.58 alpha:1] perform:^(JobsOCListItem *item) {
            [weakSelf shareMessage:item];
        }],
        [[JobsOCListAction alloc] initWithTitle:@"复制全部".jobsTr() image:[UIImage systemImageNamed:@"document.on.document"]
                                        color:UIColor.darkGrayColor perform:^(JobsOCListItem *item) {
            UIPasteboard.generalPasteboard.string = [@[item.title, item.subtitle ?: @""] componentsJoinedByString:@"\n"];
        }],
    ];
}

- (void)changeLayout:(UISegmentedControl *)sender {
    [self.messageList useCollectionView:sender.selectedSegmentIndex == 1];
}

- (void)showMessage:(JobsOCListItem *)item {
    UIViewController *detail = [[UIViewController alloc] init];
    detail.title = item.title;
    detail.view.backgroundColor = UIColor.systemBackgroundColor;
    UITextView *text = [[UITextView alloc] init];
    text.editable = NO;
    text.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
    text.text = item.subtitle;
    [detail.view addSubview:text];
    [text mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(detail.view.mas_safeAreaLayoutGuideTop).offset(12);
        make.left.equalTo(detail.view.mas_safeAreaLayoutGuideLeft).offset(16);
        make.right.equalTo(detail.view.mas_safeAreaLayoutGuideRight).offset(-16);
        make.bottom.equalTo(detail.view.mas_safeAreaLayoutGuideBottom);
    }];
    [self.navigationController pushViewController:detail animated:YES];
}

- (void)shareMessage:(JobsOCListItem *)item {
    UIActivityViewController *activity = [[UIActivityViewController alloc]
        initWithActivityItems:@[item.title, item.subtitle ?: @""] applicationActivities:nil];
    activity.popoverPresentationController.sourceView = self.view;
    activity.popoverPresentationController.sourceRect = CGRectMake(CGRectGetMidX(self.view.bounds),
                                                                    CGRectGetMidY(self.view.bounds), 1, 1);
    [self presentViewController:activity animated:YES completion:nil];
}

- (void)close {
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end
