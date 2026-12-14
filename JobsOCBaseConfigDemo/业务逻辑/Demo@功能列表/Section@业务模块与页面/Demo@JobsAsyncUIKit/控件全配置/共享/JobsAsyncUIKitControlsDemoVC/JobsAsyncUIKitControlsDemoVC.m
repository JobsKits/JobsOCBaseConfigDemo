//
//  JobsAsyncUIKitControlsDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitControlsDemoVC.h"
#import "JobsAsyncUIKitComponentDemoVC.h"
#import "JobsAsyncUIKitRenderingDiagnosticsDemoVC.h"

static NSString * const JobsAsyncUIKitControlReuseIdentifier = @"JobsAsyncUIKitControl";
static NSString * const JobsAsyncUIKitRenderingDiagnostics = @"JobsAsyncUIKitRenderingDiagnostics";

@interface JobsAsyncUIKitControlsDemoVC () <UITableViewDataSource, UITableViewDelegate>

Prop_copy() NSArray<NSArray<NSString *> *> *sections;
Prop_copy() NSArray<NSString *> *sectionTitles;
Prop_strong() NSMutableIndexSet *collapsedSections;

@end

@implementation JobsAsyncUIKitControlsDemoVC

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    NSString *title = self.demoNavigationTitle().jobsTr();
    self.byTitle(title);
    self.gk_navTitle = title;
}

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"控件全配置";
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installCatalog];
    };
}

- (void)installCatalog {
    self.collapsedSections = NSMutableIndexSet.indexSet;
    self.sections = @[
        @[@"UIViewController", @"UINavigationController", @"UIScrollView", @"UITableView", @"UICollectionView",
          @"UITabBarController", @"UISplitViewController", @"UIPageViewController", @"UIStackView",
          @"UITableViewController", @"UICollectionViewController"],
        @[@"UIView", @"UILabel", @"UIImageView", @"UIVisualEffectView", @"UIActivityIndicatorView",
          @"UIProgressView", @"UIPageControl", @"UIListContentView", @"UIContentUnavailableView",
          @"UIBackgroundExtensionView"],
        @[@"UIControl", @"UIButton", @"UISwitch", @"UISlider", @"UIStepper", @"UISegmentedControl",
          @"UITextField", @"UITextView", @"UISearchBar", @"UIPickerView", @"UIDatePicker",
          @"UIColorWell", @"UICalendarView", @"UIPasteControl", @"UIInputView"],
        @[@"UITableViewCell", @"UITableViewHeaderFooterView", @"UICollectionViewCell", @"UICollectionViewListCell",
          @"UICollectionReusableView", @"UIRefreshControl"],
        @[@"UINavigationBar", @"UITabBar", @"UIToolbar", @"UIBarButtonItem", @"UITabBarItem",
          @"UISearchController", @"UIAlertController", @"UIActivityViewController", @"UIColorPickerViewController",
          @"UIFontPickerViewController", @"UIImagePickerController", @"UIDocumentPickerViewController"],
        @[JobsAsyncUIKitRenderingDiagnostics]
    ];
    self.sectionTitles = @[@"容器与页面", @"文本与展示", @"输入与选择", @"列表组件", @"条栏与系统面板", @"异步绘制"];
    [self.parityScrollView removeFromSuperview];
    UITableView *tableView = [JobsAsyncUIKitControls tableViewWithStyle:UITableViewStyleInsetGrouped];
    tableView
        .byDataSource(self)
        .byDelegate(self)
        .byRowHeight(UITableViewAutomaticDimension)
        .byEstimatedRowHeight(56)
        .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
        .byBgColor(JobsSystemGroupedBackgroundColor)
        .byAccessibilityIdentifier(@"jobs.asyncUIKit.controlsPage")
        .addOn(self.view)
        .byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.gk_navigationBar.mas_bottom);
            make.leading.trailing.bottom.equalTo(self.view);
        });
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.sections.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [self.collapsedSections containsIndex:section] ? 0 : self.sections[section].count;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UIButton *button = UIButton.jobsInit();
    button
        .byConfiguration(UIButtonConfiguration.plainButtonConfiguration
            .byTitle(self.sectionTitles[section].jobsTr())
            .byBaseForegroundColor(UIColor.labelColor)
            .byTitleLineBreakMode(NSLineBreakByWordWrapping)
            .byImagePlacement(NSDirectionalRectEdgeTrailing)
            .byImagePadding(8)
            .byContentInsets(NSDirectionalEdgeInsetsMake(14, 16, 14, 16)))
        .byContentHorizontalAlignment(UIControlContentHorizontalAlignmentLeading)
        .byAccessibilityIdentifier([NSString stringWithFormat:@"jobs.asyncUIKit.controls.section.%ld", (long)section]);
    [self updateDisclosureButton:button section:section];

    __weak typeof(self) weakSelf = self;
    __weak UITableView *weakTableView = tableView;
    UIAction *toggle = [UIAction actionWithHandler:^(UIAction *action) {
        [weakSelf toggleSection:section inTableView:weakTableView button:(UIButton *)action.sender];
    }];
    return button.byAddAction(toggle, UIControlEventPrimaryActionTriggered);
}

- (void)updateDisclosureButton:(UIButton *)button section:(NSInteger)section {
    BOOL collapsed = [self.collapsedSections containsIndex:section];
    UIButtonConfiguration *configuration = button.configuration;
    configuration.image = [UIImage systemImageNamed:collapsed ? @"chevron.forward" : @"chevron.down"];
    button
        .byConfiguration(configuration)
        .byAccessibilityValue((collapsed ? @"收起" : @"已展开").jobsTr());
}

- (void)toggleSection:(NSInteger)section inTableView:(UITableView *)tableView button:(UIButton *)button {
    if (!tableView) {
        return;
    }
    BOOL collapsed = [self.collapsedSections containsIndex:section];
    NSInteger rowCount = self.sections[section].count;
    NSMutableArray<NSIndexPath *> *rows = [NSMutableArray arrayWithCapacity:rowCount];
    for (NSInteger row = 0; row < rowCount; row++) {
        [rows addObject:[NSIndexPath indexPathForRow:row inSection:section]];
    }

    UITableViewRowAnimation animation = UIAccessibilityIsReduceMotionEnabled()
        ? UITableViewRowAnimationNone
        : UITableViewRowAnimationTop;
    [tableView performBatchUpdates:^{
        if (collapsed) {
            [self.collapsedSections removeIndex:section];
            [tableView insertRowsAtIndexPaths:rows withRowAnimation:animation];
        } else {
            [self.collapsedSections addIndex:section];
            [tableView deleteRowsAtIndexPaths:rows withRowAnimation:animation];
        }
    } completion:nil];
    [self updateDisclosureButton:button section:section];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *component = self.sections[indexPath.section][indexPath.row];
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:JobsAsyncUIKitControlReuseIdentifier];
    if (!cell) {
        cell = [JobsAsyncUIKitControls tableCellWithStyle:UITableViewCellStyleDefault reuseIdentifier:JobsAsyncUIKitControlReuseIdentifier];
    }
    NSString *version = [self minimumVersionForComponent:component];
    UIListContentConfiguration *content = version
        ? UIListContentConfiguration.subtitleCellConfiguration
        : UIListContentConfiguration.cellConfiguration;
    content.text = [component isEqualToString:JobsAsyncUIKitRenderingDiagnostics] ? @"异步绘制诊断".jobsTr() : component;
    content.secondaryText = version;
    content.textProperties.numberOfLines = 0;
    content.textProperties.lineBreakMode = NSLineBreakByCharWrapping;
    content.secondaryTextProperties.numberOfLines = 0;
    content.secondaryTextProperties.color = [JobsLabelColor colorWithAlphaComponent:0.68];
    content.textToSecondaryTextVerticalPadding = 3;
    NSArray<NSString *> *icons = @[@"rectangle.on.rectangle", @"text.alignleft", @"slider.horizontal.3",
                                    @"square.grid.2x2", @"rectangle.bottomthird.inset.filled", @"waveform.path"];
    content.image = [UIImage systemImageNamed:icons[indexPath.section]];
    content.imageProperties.tintColor = JobsSystemIndigoColor;
    content.imageProperties.reservedLayoutSize = CGSizeMake(26, 22);
    return cell
        .byContentConfiguration(content)
        .byAccessoryType(UITableViewCellAccessoryDisclosureIndicator)
        .byAccessibilityIdentifier([@"jobs.asyncUIKit.controls.item." stringByAppendingString:component]);
}

- (nullable NSString *)minimumVersionForComponent:(NSString *)component {
    if ([component isEqualToString:@"UICalendarView"] || [component isEqualToString:@"UIPasteControl"]) {
        return @"iOS 16+";
    }
    if ([component isEqualToString:@"UIContentUnavailableView"]) {
        return @"iOS 17+";
    }
    if ([component isEqualToString:@"UIBackgroundExtensionView"]) {
        return @"iOS 26+";
    }
    return nil;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSString *component = self.sections[indexPath.section][indexPath.row];
    UIViewController *destination = [component isEqualToString:JobsAsyncUIKitRenderingDiagnostics]
        ? JobsAsyncUIKitRenderingDiagnosticsDemoVC.new
        : [[JobsAsyncUIKitComponentDemoVC alloc] initWithComponentName:component];
    [self.navigationController pushViewController:destination animated:YES];
}

@end
