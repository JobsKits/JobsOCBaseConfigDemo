//
//  JXCategoryViewWithHeaderViewSubVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "JXCategoryViewWithHeaderViewVC.h"
#import "../../../../../Commons/App工具类/测试支持/JobsOCCoverageGestureProbe/JobsOCCoverageGestureProbe.h"

static NSString * const JobsVIPDetailCellIdentifier = @"JobsVIPDetailCell";

@interface JXCategoryViewWithHeaderViewSubVC () <JXPagerViewListViewDelegate>

Prop_copy()void (^pagerScrollCallback)(UIScrollView *scrollView);
Prop_copy()NSString *venueName;

@end

@implementation JXCategoryViewWithHeaderViewSubVC

@synthesize collectionView = _collectionView;

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.byBgColor(JobsSystemBackgroundColor);
    self.venueName = @"DG真人";
    self.collectionView.byShow(self);
    [NSNotificationCenter.defaultCenter addObserver:self
                                           selector:@selector(languageDidChange:)
                                               name:语言切换
                                             object:nil];
}

- (void)languageDidChange:(NSNotification *)notification {
    [self.collectionView reloadData];
}

#pragma mark - JXPagerViewListViewDelegate

- (UIView *)listView {
    return self.view;
}

- (UIScrollView *)listScrollView {
    return self.collectionView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))callback {
    self.pagerScrollCallback = callback;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.pagerScrollCallback) self.pagerScrollCallback(scrollView);
}

- (void)listDidAppear {
    if (JobsOCCoverageGestureProbeEnabled()) {
        self.collectionView.byAccessibilityIdentifier(@"jobs.coverage.page.JXCategoryViewWithHeaderViewSubVC");
    }
}

- (void)listDidDisappear {
    if (JobsOCCoverageGestureProbeEnabled()) {
        self.collectionView.byAccessibilityIdentifier(@"jobs.jx.header.list");
    }
}

#pragma mark - UICollectionView

- (UICollectionView *)collectionView {
    if (!_collectionView) {
        self.verticalLayout.minimumLineSpacing = 12;
        self.verticalLayout.sectionInset = UIEdgeInsetsMake(12, 16, 16, 16);
        _collectionView = UICollectionView.initByLayout(self.verticalLayout);
        // 装配约束时可能立即布局，先注册再连接数据源。
        _collectionView
            .registerCollectionViewCellClass_(UICollectionViewCell.class, JobsVIPDetailCellIdentifier)
            .dataLink(self)
            .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
            .byBgColor(JobsSystemBackgroundColor)
            .byAccessibilityIdentifier(@"jobs.jx.header.list")
            .addOn(self.view)
            .byAdd(^(MASConstraintMaker *make) {
                make.edges.equalTo(self.view);
            });
    }
    return _collectionView;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return 5;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView
                             cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:JobsVIPDetailCellIdentifier
                                                                            forIndexPath:indexPath];
    NSString *level = [NSString stringWithFormat:@"Lv %ld", (long)self.jobsTag];
    NSArray<NSString *> *titles = @[@"VIP", @"當前存款".jobsTr(), @"當前流水".jobsTr(),
                                     @"選擇場館".jobsTr(), @"查看VIP規則".jobsTr()];
    NSString *venue = self.venueName ?: @"DG真人";
    NSArray<NSString *> *details = @[level, @"7.00 / 40,000.00", @"1.00 / 20,000.00", venue.jobsTr(), @""];
    UIListContentConfiguration *content = UIListContentConfiguration.subtitleCellConfiguration;
    content.text = titles[indexPath.item];
    content.secondaryText = details[indexPath.item];
    content.textProperties.color = JobsLabelColor;
    content.textProperties.font = UIFontWeightSemiboldSize(17);
    content.secondaryTextProperties.color = JobsLabelColor;
    content.secondaryTextProperties.font = UIFontWeightRegularSize(14);
    content.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(10, 16, 10, 16);
    cell.contentConfiguration = content;
    cell.contentView.byBgColor(JobsSecondarySystemBackgroundColor)
        .byCornerRadius(14)
        .byClipsToBounds(YES);
    cell.byAccessibilityIdentifier([NSString stringWithFormat:@"jobs.jx.header.row.%ld", (long)indexPath.item]);
    return cell;
}

- (CGSize)collectionView:(UICollectionView *)collectionView
                  layout:(UICollectionViewLayout *)layout
  sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    CGFloat width = CGRectGetWidth(collectionView.bounds) - self.verticalLayout.sectionInset.left - self.verticalLayout.sectionInset.right;
    return CGSizeMake(MAX(1, width), indexPath.item < 4 ? 76 : 60);
}

- (BOOL)collectionView:(UICollectionView *)collectionView shouldSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    return indexPath.item >= 3;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [collectionView deselectItemAtIndexPath:indexPath animated:YES];
    if (indexPath.item == 3) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"選擇場館".jobsTr()
                                                                       message:nil
                                                                preferredStyle:UIAlertControllerStyleAlert];
        @jobs_weakify(self)
        for (NSString *name in @[@"DG體育", @"DG真人", @"DG電子", @"DG彩票", @"DG棋牌"]) {
            [alert addAction:[UIAlertAction actionWithTitle:name.jobsTr() style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
                @jobs_strongify(self)
                if (!self) return;
                self.venueName = name;
                [self.collectionView reloadItemsAtIndexPaths:@[indexPath]];
            }]];
        }
        [alert addAction:[UIAlertAction actionWithTitle:@"取消".jobsTr() style:UIAlertActionStyleCancel handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
    } else {
        toastBy(@"VIP規則".jobsTr());
    }
}

@end
