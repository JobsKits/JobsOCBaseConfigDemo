//
//  JobsOCAvatarHistoryDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月26日，星期四.
//

#import "JobsOCAvatarHistoryDemoVC.h"

#if __has_include(<JobsOCAvatarHistory/JobsOCAvatarHistory.h>)
#import <JobsOCAvatarHistory/JobsOCAvatarHistory.h>
#else
#import "JobsOCAvatarHistoryView.h"
#endif

@interface JobsOCAvatarHistoryDemoVC () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) UITableView *list;
@property (nonatomic, strong) JobsOCAvatarHistoryView *avatarHeader;
@property (nonatomic, strong) NSMutableArray<JobsOCAvatarHistoryItem *> *avatarItems;
@property (nonatomic, strong) JobsOCAvatarHistoryItem *currentAvatar;
@property (nonatomic, copy) NSArray<NSString *> *rows;

@end

@implementation JobsOCAvatarHistoryDemoVC

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"头像伸缩与历史轮播".jobsTr();
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installAvatarDemo];
    };
}

- (void)installAvatarDemo {
    self.parityScrollView.byRemove();
    self.rows = @[@"个人资料", @"通知", @"隐私", @"消息设置", @"主题", @"语言",
                  @"存储空间", @"登录设备", @"辅助功能", @"关于"];
    self.avatarItems = NSMutableArray.array;
    self.currentAvatar = [self makeSampleAtIndex:3];
    for (NSUInteger index = 0; index < 3; index++) {
        [self.avatarItems addObject:[self makeSampleAtIndex:index]];
    }

    self.list = jobsMakeTableViewByPlain(^(__kindof UITableView *table) {
        table.dataSource = self;
        table.delegate = self;
        table.rowHeight = 56;
        table.alwaysBounceVertical = YES;
        table.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        table.backgroundColor = JobsSystemGroupedBackgroundColor;
        table.separatorColor = JobsSeparatorColor;
        table.accessibilityIdentifier = @"jobs.avatarHistory.list";
        [table registerClass:UITableViewCell.class forCellReuseIdentifier:@"AvatarDemoRow"];
    });
    [self.view addSubview:self.list];
    [self.list mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];

    UIImage *placeholder = [UIImage systemImageNamed:@"person.crop.circle"];
    self.avatarHeader = [JobsOCAvatarHistoryView.alloc initWithPlaceholder:placeholder];
    self.avatarHeader.accessibilityLabel = @"更换头像".jobsTr();
    [self.avatarHeader attachToTableView:self.list];
    [self.avatarHeader applyCurrentItem:self.currentAvatar historyItems:self.avatarItems];

    __weak typeof(self) weakSelf = self;
    self.avatarHeader.onAvatarTap = ^{
        [weakSelf showAvatarSelection];
    };
    self.avatarHeader.onLongPressItem = ^(JobsOCAvatarHistoryItem *item) {
        [weakSelf confirmRemoval:item];
    };
    self.avatarHeader.onUserCollapse = ^(JobsOCAvatarHistoryItem *item) {
        [weakSelf makeCurrent:item];
    };
}

- (void)makeCurrent:(JobsOCAvatarHistoryItem *)item {
    if (self.currentAvatar == item) {
        return;
    }
    [self.avatarItems removeObjectIdenticalTo:item];
    if (self.currentAvatar) {
        [self.avatarItems insertObject:self.currentAvatar atIndex:0];
    }
    self.currentAvatar = item;
    [self.avatarHeader applyCurrentItem:item historyItems:self.avatarItems];
}

- (JobsOCAvatarHistoryItem *)makeSampleAtIndex:(NSUInteger)index {
    NSArray<NSString *> *symbols = @[@"mountain.2.fill", @"moon.stars.fill", @"leaf.fill", @"sun.max.fill"];
    NSArray<UIColor *> *colors = @[
        [UIColor colorWithRed:0.12 green:0.37 blue:0.32 alpha:1],
        [UIColor colorWithRed:0.20 green:0.26 blue:0.46 alpha:1],
        [UIColor colorWithRed:0.34 green:0.26 blue:0.46 alpha:1],
        [UIColor colorWithRed:0.51 green:0.27 blue:0.16 alpha:1],
    ];
    NSUInteger variant = index % symbols.count;
    UIGraphicsImageRendererFormat *format = UIGraphicsImageRendererFormat.defaultFormat;
    format.scale = 1;
    format.opaque = YES;
    UIGraphicsImageRenderer *renderer = [UIGraphicsImageRenderer.alloc initWithSize:CGSizeMake(720, 560)
                                                                               format:format];
    UIImage *image = [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
        [colors[variant] setFill];
        UIRectFill(CGRectMake(0, 0, 720, 560));
        UIImage *symbol = [[UIImage systemImageNamed:symbols[variant]]
            imageWithTintColor:UIColor.whiteColor renderingMode:UIImageRenderingModeAlwaysOriginal];
        CGFloat width = 210;
        CGFloat height = width * symbol.size.height / MAX(1, symbol.size.width);
        [symbol drawInRect:CGRectMake((720 - width) / 2, (560 - height) / 2, width, height)];
    }];
    NSURL *video = variant == 1 ? [NSBundle.mainBundle URLForResource:@"JobsAvatarHistorySample" withExtension:@"mp4"] : nil;
    if (variant == 2) {
        UIImage *flipped = [renderer imageWithActions:^(__unused UIGraphicsImageRendererContext *context) {
            [image drawAtPoint:CGPointZero];
            [[UIColor colorWithRed:0.45 green:0.80 blue:0.70 alpha:0.30] setFill];
            UIRectFillUsingBlendMode(CGRectMake(0, 0, 720, 560), kCGBlendModeSourceAtop);
        }];
        image = [UIImage animatedImageWithImages:@[image, flipped] duration:1.2] ?: image;
    }
    return [JobsOCAvatarHistoryItem.alloc initWithIdentifier:NSUUID.UUID.UUIDString image:image videoURL:video];
}

- (void)showAvatarSelection {
    self.avatarHeader.interactionSuspended = YES;
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"更换头像".jobsTr()
                                                                   message:nil preferredStyle:UIAlertControllerStyleAlert];
    __weak typeof(self) weakSelf = self;
    [alert addAction:[UIAlertAction actionWithTitle:@"取消".jobsTr() style:UIAlertActionStyleCancel
                                           handler:^(__unused UIAlertAction *action) {
        weakSelf.avatarHeader.interactionSuspended = NO;
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:@"使用示例头像".jobsTr() style:UIAlertActionStyleDefault
                                           handler:^(__unused UIAlertAction *action) {
        typeof(self) strongSelf = weakSelf;
        if (!strongSelf) {
            return;
        }
        JobsOCAvatarHistoryItem *item = [strongSelf makeSampleAtIndex:strongSelf.avatarItems.count];
        [strongSelf.avatarHeader collapse];
        [strongSelf makeCurrent:item];
        strongSelf.avatarHeader.interactionSuspended = NO;
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)confirmRemoval:(JobsOCAvatarHistoryItem *)item {
    if (self.presentedViewController) {
        return;
    }
    self.avatarHeader.interactionSuspended = YES;
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"删除头像".jobsTr()
                                                                   message:nil preferredStyle:UIAlertControllerStyleAlert];
    __weak typeof(self) weakSelf = self;
    [alert addAction:[UIAlertAction actionWithTitle:@"取消".jobsTr() style:UIAlertActionStyleCancel
                                           handler:^(__unused UIAlertAction *action) {
        weakSelf.avatarHeader.interactionSuspended = NO;
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:@"删除".jobsTr() style:UIAlertActionStyleDestructive
                                           handler:^(__unused UIAlertAction *action) {
        typeof(self) strongSelf = weakSelf;
        if (!strongSelf) {
            return;
        }
        NSUInteger index = [strongSelf.avatarItems indexOfObjectPassingTest:^BOOL(
            JobsOCAvatarHistoryItem *candidate, NSUInteger index, BOOL *stop) {
            return [candidate.identifier isEqualToString:item.identifier];
        }];
        if (index != NSNotFound) {
            [strongSelf.avatarItems removeObjectAtIndex:index];
            [strongSelf.avatarHeader applyCurrentItem:strongSelf.currentAvatar historyItems:strongSelf.avatarItems];
        }
        strongSelf.avatarHeader.interactionSuspended = NO;
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.avatarHeader.playbackActive = YES;
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    self.avatarHeader.playbackActive = NO;
    [self.avatarHeader collapse];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.rows.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"AvatarDemoRow"
                                                            forIndexPath:indexPath];
    cell.textLabel.text = self.rows[indexPath.row].jobsTr();
    cell.textLabel.textColor = JobsLabelColor;
    cell.backgroundColor = JobsSystemGroupedBackgroundColor;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    return cell;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    [self.avatarHeader tableViewDidScroll];
}

- (void)scrollViewWillEndDragging:(UIScrollView *)scrollView
                    withVelocity:(CGPoint)velocity
             targetContentOffset:(inout CGPoint *)targetContentOffset {
    [self.avatarHeader tableViewWillEndDraggingWithTargetOffset:targetContentOffset];
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    [self.avatarHeader tableViewDidScroll];
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    [self.avatarHeader tableViewDidScroll];
}

@end
