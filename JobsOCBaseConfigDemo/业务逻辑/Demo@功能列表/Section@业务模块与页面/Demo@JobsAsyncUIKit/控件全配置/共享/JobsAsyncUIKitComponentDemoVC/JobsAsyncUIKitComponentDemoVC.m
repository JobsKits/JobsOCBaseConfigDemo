//
//  JobsAsyncUIKitComponentDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC.h"
#import "JobsAsyncUIKitComponentDemoVC+SampleContext.h"
#import "JobsAsyncUIKitSystemComponentSamples.h"
#import "JobsAsyncUIKitComponentDemoVC+UIActivityIndicatorView.h"
#import "JobsAsyncUIKitComponentDemoVC+UIBackgroundExtensionView.h"
#import "JobsAsyncUIKitComponentDemoVC+UIButton.h"
#import "JobsAsyncUIKitComponentDemoVC+UICalendarView.h"
#import "JobsAsyncUIKitComponentDemoVC+UICollectionReusableView.h"
#import "JobsAsyncUIKitComponentDemoVC+UICollectionView.h"
#import "JobsAsyncUIKitComponentDemoVC+UICollectionViewCell.h"
#import "JobsAsyncUIKitComponentDemoVC+UICollectionViewController.h"
#import "JobsAsyncUIKitComponentDemoVC+UICollectionViewListCell.h"
#import "JobsAsyncUIKitComponentDemoVC+UIColorWell.h"
#import "JobsAsyncUIKitComponentDemoVC+UIContentUnavailableView.h"
#import "JobsAsyncUIKitComponentDemoVC+UIControl.h"
#import "JobsAsyncUIKitComponentDemoVC+UIDatePicker.h"
#import "JobsAsyncUIKitComponentDemoVC+UIImageView.h"
#import "JobsAsyncUIKitComponentDemoVC+UIInputView.h"
#import "JobsAsyncUIKitComponentDemoVC+UILabel.h"
#import "JobsAsyncUIKitComponentDemoVC+UIListContentView.h"
#import "JobsAsyncUIKitComponentDemoVC+UINavigationController.h"
#import "JobsAsyncUIKitComponentDemoVC+UIPageControl.h"
#import "JobsAsyncUIKitComponentDemoVC+UIPageViewController.h"
#import "JobsAsyncUIKitComponentDemoVC+UIPasteControl.h"
#import "JobsAsyncUIKitComponentDemoVC+UIPickerView.h"
#import "JobsAsyncUIKitComponentDemoVC+UIProgressView.h"
#import "JobsAsyncUIKitComponentDemoVC+UIRefreshControl.h"
#import "JobsAsyncUIKitComponentDemoVC+UIScrollView.h"
#import "JobsAsyncUIKitComponentDemoVC+UISearchBar.h"
#import "JobsAsyncUIKitComponentDemoVC+UISegmentedControl.h"
#import "JobsAsyncUIKitComponentDemoVC+UISlider.h"
#import "JobsAsyncUIKitComponentDemoVC+UISplitViewController.h"
#import "JobsAsyncUIKitComponentDemoVC+UIStackView.h"
#import "JobsAsyncUIKitComponentDemoVC+UIStepper.h"
#import "JobsAsyncUIKitComponentDemoVC+UISwitch.h"
#import "JobsAsyncUIKitComponentDemoVC+UITabBarController.h"
#import "JobsAsyncUIKitComponentDemoVC+UITableView.h"
#import "JobsAsyncUIKitComponentDemoVC+UITableViewCell.h"
#import "JobsAsyncUIKitComponentDemoVC+UITableViewController.h"
#import "JobsAsyncUIKitComponentDemoVC+UITableViewHeaderFooterView.h"
#import "JobsAsyncUIKitComponentDemoVC+UITextField.h"
#import "JobsAsyncUIKitComponentDemoVC+UITextView.h"
#import "JobsAsyncUIKitComponentDemoVC+UIView.h"
#import "JobsAsyncUIKitComponentDemoVC+UIViewController.h"
#import "JobsAsyncUIKitComponentDemoVC+UIVisualEffectView.h"

@interface JobsAsyncUIKitComponentDemoVC ()

Prop_strong() UIButton *catalogBackButton;

@end

@implementation JobsAsyncUIKitComponentDemoVC

- (instancetype)initWithComponentName:(NSString *)componentName {
    self = [super init];
    if (self) {
        _componentName = [componentName copy];
    }
    return self;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.gk_navTitle = self.componentName;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.byGKNavLeftBarButtonItem(UIBarButtonItem.initBy(self.catalogBackButton));
}

- (UIButton *)catalogBackButton {
    if (!_catalogBackButton) {
        _catalogBackButton = JobsAsyncUIKitControls.button;
        UIButtonConfiguration *configuration = UIButtonConfiguration.plainButtonConfiguration;
        configuration.image = [UIImage systemImageNamed:@"chevron.backward"];
        configuration.baseForegroundColor = JobsLabelColor;
        _catalogBackButton.configuration = configuration;
        _catalogBackButton.byFrame(CGRectMake(0, 0, 44, 44));
        _catalogBackButton.accessibilityIdentifier = @"jobs.asyncUIKit.controls.back";
        _catalogBackButton.accessibilityLabel = @"返回".jobsTr();
        [_catalogBackButton addTarget:self action:@selector(returnToCatalog) forControlEvents:UIControlEventTouchUpInside];
    }
    return _catalogBackButton;
}

- (void)returnToCatalog {
    [self.navigationController popViewControllerAnimated:YES];
}

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    __weak typeof(self) weakSelf = self;
    return ^NSString *{
        return weakSelf.componentName;
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installExample];
    };
}

- (void)installExample {
    [self.contentView removeFromSuperview];
    UIScrollView *scrollView = self.parityScrollView;
    scrollView.accessibilityIdentifier = [@"jobs.asyncUIKit.controls.example." stringByAppendingString:self.componentName];
    scrollView.byKeyboardDismissMode(UIScrollViewKeyboardDismissModeInteractive);

    self.sampleStack = JobsAsyncUIKitControls.stackView;
    self.sampleStack
        .byAxis(UILayoutConstraintAxisVertical)
        .bySpacing(16)
        .byLayoutMarginsRelativeArrangement(YES)
        .byLayoutMargins(UIEdgeInsetsMake(20, 20, 28, 20));
    self.sampleStack.addOn(scrollView).byAdd(^(MASConstraintMaker *make) {
        make.edges.equalTo(scrollView);
        make.width.equalTo(scrollView);
    });

    self.sampleStatus = JobsAsyncUIKitControls.label;
    self.sampleStatus
        .byNumberOfLines(0)
        .byTextCor(JobsLabelColor)
        .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleSubheadline])
        .byAdjustsFontForContentSizeCategory(YES);
    self.sampleStatus.accessibilityIdentifier = @"jobs.asyncUIKit.controls.sample.status";

    [self configureSample];
    if (self.sampleStatus.text.length) {
        [self.sampleStack addArrangedSubview:self.sampleStatus];
    }
}

- (void)configureSample {
    NSDictionary<NSString *, dispatch_block_t> *builders = @{
        @"UIViewController": ^{ [self showViewController]; },
        @"UINavigationController": ^{ [self showNavigationController]; },
        @"UITabBarController": ^{ [self showTabController]; },
        @"UISplitViewController": ^{ [self showSplitController]; },
        @"UIPageViewController": ^{ [self showPageController]; },
        @"UIScrollView": ^{ [self showScrollView]; },
        @"UITableView": ^{ [self showTable]; },
        @"UITableViewController": ^{ [self showTableViewController]; },
        @"UITableViewCell": ^{ [self showTableViewCell]; },
        @"UITableViewHeaderFooterView": ^{ [self showTableHeaderFooter]; },
        @"UIRefreshControl": ^{ [self showRefreshControl]; },
        @"UICollectionView": ^{ [self showCollection]; },
        @"UICollectionViewController": ^{ [self showCollectionViewController]; },
        @"UICollectionViewCell": ^{ [self showCollectionViewCell]; },
        @"UICollectionViewListCell": ^{ [self showCollectionViewListCell]; },
        @"UICollectionReusableView": ^{ [self showCollectionReusableView]; },
        @"UIStackView": ^{ [self showStackView]; },
        @"UIView": ^{ [self showShapeView]; },
        @"UILabel": ^{ [self showLabel]; },
        @"UIImageView": ^{ [self showImageView]; },
        @"UIVisualEffectView": ^{ [self showVisualEffect]; },
        @"UIActivityIndicatorView": ^{ [self showActivityIndicator]; },
        @"UIProgressView": ^{ [self showProgressView]; },
        @"UIPageControl": ^{ [self showPageControl]; },
        @"UIListContentView": ^{ [self showListContentView]; },
        @"UIContentUnavailableView": ^{ [self showUnavailableContent]; },
        @"UIBackgroundExtensionView": ^{ [self showBackgroundExtension]; },
        @"UIControl": ^{ [self showControl]; },
        @"UIButton": ^{ [self showButton]; },
        @"UISwitch": ^{ [self showSwitch]; },
        @"UISlider": ^{ [self showSlider]; },
        @"UIStepper": ^{ [self showStepper]; },
        @"UISegmentedControl": ^{ [self showSegmentedControl]; },
        @"UITextField": ^{ [self showTextField]; },
        @"UITextView": ^{ [self showTextView]; },
        @"UISearchBar": ^{ [self showSearchBar]; },
        @"UIPickerView": ^{ [self showPicker]; },
        @"UIDatePicker": ^{ [self showDatePicker]; },
        @"UIColorWell": ^{ [self showColorWell]; },
        @"UICalendarView": ^{ [self showCalendar]; },
        @"UIPasteControl": ^{ [self showPasteControl]; },
        @"UIInputView": ^{ [self showInputView]; },
    };

    dispatch_block_t builder = builders[self.componentName];
    if (builder) {
        builder();
        return;
    }
    if (![JobsAsyncUIKitSystemComponentSamples installDemoNamed:self.componentName
                                                   inController:self
                                                   contentStack:self.sampleStack]) {
        [self showUnsupportedSample];
    }
}

- (void)addSampleView:(UIView *)view height:(CGFloat)height {
    [self.sampleStack addArrangedSubview:view];
    if (height > 0) {
        view.byAdd(^(MASConstraintMaker *make) {
            make.height.mas_equalTo(height);
        });
    }
}

- (UIButton *)sampleButton:(NSString *)title action:(dispatch_block_t)action {
    UIButton *button = JobsAsyncUIKitControls.button;
    UIButtonConfiguration *configuration = UIButtonConfiguration.tintedButtonConfiguration;
    configuration.title = title;
    configuration.buttonSize = UIButtonConfigurationSizeLarge;
    button.byConfiguration(configuration);
    [button addAction:[UIAction actionWithHandler:^(__kindof UIAction *event) {
        action();
    }] forControlEvents:UIControlEventTouchUpInside];
    return button;
}

- (UILabel *)sampleLabel:(NSString *)text {
    UILabel *label = JobsAsyncUIKitControls.label;
    label
        .byText(text)
        .byNumberOfLines(0)
        .byTextCor(JobsLabelColor)
        .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
        .byAdjustsFontForContentSizeCategory(YES);
    return label;
}

- (void)showUnsupportedSample {
    self.sampleStatus.byText(@"当前系统版本不支持此控件。".jobsTr());
}

- (UIViewController *)sampleChild:(NSString *)title symbol:(NSString *)symbol {
    UIViewController *child = JobsAsyncUIKitControls.viewController;
    child.title = title;
    child.tabBarItem.image = [UIImage systemImageNamed:symbol];
    child.view.byBgColor(JobsSecondarySystemGroupedBackgroundColor);
    UILabel *label = [self sampleLabel:title];
    label.byTextAlignment(NSTextAlignmentCenter);
    label.addOn(child.view).byAdd(^(MASConstraintMaker *make) {
        make.centerX.equalTo(child.view);
        make.centerY.equalTo(child.view);
        make.leading.greaterThanOrEqualTo(child.view).inset(16);
        make.trailing.lessThanOrEqualTo(child.view).inset(16);
    });
    return child;
}

- (void)embedController:(UIViewController *)child height:(CGFloat)height {
    [self addChildViewController:child];
    [self addSampleView:child.view height:height];
    [child didMoveToParentViewController:self];
}

- (UITextField *)exampleTextField {
    return jobsMakeTextField(^(__kindof UITextField *field) {
        field.byPlaceholder(@"请输入内容".jobsTr()).byBorderStyle(UITextBorderStyleRoundedRect);
        field.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
        field.adjustsFontForContentSizeCategory = YES;
        field.clearButtonMode = UITextFieldViewModeWhileEditing;
        field.returnKeyType = UIReturnKeyDone;
        [field addTarget:field action:@selector(resignFirstResponder) forControlEvents:UIControlEventEditingDidEndOnExit];
    });
}

@end
