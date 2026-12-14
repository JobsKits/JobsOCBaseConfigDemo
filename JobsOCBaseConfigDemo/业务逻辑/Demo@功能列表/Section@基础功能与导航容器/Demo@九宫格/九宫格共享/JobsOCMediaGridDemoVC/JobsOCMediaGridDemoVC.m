//
//  JobsOCMediaGridDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaGridDemoVC.h"
#import "AppDelegate+Func.h"

#if __has_include(<JobsMediaGrid/JobsMediaGrid.h>)
#import <JobsMediaGrid/JobsMediaGrid.h>
#else
#import "JobsMediaGrid.h"
#endif

@interface JobsOCMediaGridDemoVC ()

@property (nonatomic, strong) JobsOCMediaGridView *mediaGrid;
@property (nonatomic, strong) UIScrollView *demoScrollView;
@property (nonatomic, strong) UIStackView *demoStack;
@property (nonatomic, strong) UISwitch *editingSwitch;
@property (nonatomic, strong) UILabel *editingTitle;
@property (nonatomic, strong) UILabel *hintLabel;
@property (nonatomic, strong) UIStackView *editingRow;

@end

@implementation JobsOCMediaGridDemoVC

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    NSString *title = self.demoNavigationTitle().jobsTr();
    self.byTitle(title);
    self.gk_navTitle = title;
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installDemo];
    };
}

- (void)installDemo {
    self.parityScrollView.byRemove();
    self.demoScrollView
        .addOn(self.view)
        .byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.gk_navigationBar.mas_bottom);
            make.leading.trailing.equalTo(self.view);
            make.bottom.equalTo(self.view);
        });
    UIStackView *stack = self.demoStack;
    UIScrollView *scroll = self.demoScrollView;
    [scroll addSubview:stack];
    [NSLayoutConstraint activateConstraints:@[
        [stack.leadingAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.leadingAnchor constant:20],
        [stack.trailingAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.trailingAnchor constant:-20],
        [stack.topAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.topAnchor constant:18],
        [stack.bottomAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.bottomAnchor constant:-18],
        [stack.widthAnchor constraintEqualToAnchor:scroll.frameLayoutGuide.widthAnchor constant:-40],
    ]];
}

- (JobsOCMediaGridView *)makeMediaGrid {
    return [[JobsOCMediaGridView alloc] initWithFrame:CGRectZero];
}

- (UIScrollView *)demoScrollView {
    if (!_demoScrollView) {
        _demoScrollView = jobsMakeScrollView(^(__kindof UIScrollView *scroll) {
            scroll
                .byAlwaysBounceVertical(YES)
                .byBgColor(JobsSystemBackgroundColor);
        });
    }
    return _demoScrollView;
}

- (UIStackView *)demoStack {
    if (!_demoStack) {
        _demoStack = jobsMakeStackView(^(__kindof UIStackView *stack) {
            stack
                .byAxis(UILayoutConstraintAxisVertical)
                .bySpacing(16);
            stack.translatesAutoresizingMaskIntoConstraints = NO;
            [stack addArrangedSubview:self.editingRow];
            [stack addArrangedSubview:self.hintLabel];
            [stack addArrangedSubview:self.mediaGrid];
        });
    }
    return _demoStack;
}

- (UIStackView *)editingRow {
    if (!_editingRow) {
        _editingRow = jobsMakeStackView(^(__kindof UIStackView *row) {
            row
                .byAxis(UILayoutConstraintAxisHorizontal)
                .byAlignment(UIStackViewAlignmentCenter)
                .bySpacing(12);
            [row addArrangedSubview:self.editingTitle];
            [row addArrangedSubview:self.editingSwitch];
        });
    }
    return _editingRow;
}

- (UILabel *)editingTitle {
    if (!_editingTitle) {
        _editingTitle = jobsMakeLabel(^(__kindof UILabel *label) {
            label
                .byText(@"编辑模式".jobsTr())
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleHeadline])
                .byNumberOfLines(0)
                .byTextCor(JobsLabelColor);
            label.adjustsFontForContentSizeCategory = YES;
        });
    }
    return _editingTitle;
}

- (UILabel *)hintLabel {
    if (!_hintLabel) {
        _hintLabel = jobsMakeLabel(^(__kindof UILabel *label) {
            label
                .byText(@"点按媒体可全屏预览。左右滑动切换，上下拖动退出。".jobsTr())
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleFootnote])
                .byNumberOfLines(0)
                .byTextCor(JobsSecondaryLabelColor);
            label.adjustsFontForContentSizeCategory = YES;
        });
    }
    return _hintLabel;
}

- (UISwitch *)editingSwitch {
    if (!_editingSwitch) {
        _editingSwitch = [[UISwitch alloc] initWithFrame:CGRectZero];
        _editingSwitch.byAccessibilityIdentifier(@"jobs.mediaGrid.demo.editing");
        _editingSwitch.accessibilityLabel = @"编辑模式".jobsTr();
        [_editingSwitch addTarget:self action:@selector(changeEditing:) forControlEvents:UIControlEventValueChanged];
    }
    return _editingSwitch;
}

- (JobsOCMediaGridView *)mediaGrid {
    if (!_mediaGrid) {
        _mediaGrid = [self makeMediaGrid];
        _mediaGrid.presenter = self;
        _mediaGrid.items = [self bundledItems];
    }
    return _mediaGrid;
}

- (NSArray<JobsOCMediaItem *> *)bundledItems {
    NSBundle *bundle = NSBundle.mainBundle;
    NSMutableArray<JobsOCMediaItem *> *items = [NSMutableArray array];
    NSURL *image = [bundle URLForResource:@"JobsAsyncUIKitMoment01" withExtension:@"jpg"];
    if (image) {
        [items addObject:[JobsOCMediaItem imageAtURL:image kind:JobsOCMediaKindImage]];
    }
    NSURL *video = JobsOCSplashBundledVideoURL();
    if (video) {
        [items addObject:[JobsOCMediaItem videoAtURL:video]];
    }
    NSURL *animation = [bundle URLForResource:@"JobsAvatarVideoPreview" withExtension:@"gif"];
    if (animation) {
        [items addObject:[JobsOCMediaItem imageAtURL:animation kind:JobsOCMediaKindAnimatedImage]];
    }
    NSURL *otherImage = [bundle URLForResource:@"JobsAsyncUIKitMoment02" withExtension:@"jpg"];
    if (otherImage) {
        [items addObject:[JobsOCMediaItem imageAtURL:otherImage kind:JobsOCMediaKindImage]];
    }
    return items.copy;
}

- (void)changeEditing:(UISwitch *)sender {
    self.mediaGrid.editing = sender.isOn;
    self.hintLabel.byText(sender.isOn ? @"点加号添加资源。长按可交换位置，也可拖到底部删除。".jobsTr()
                                     : @"点按媒体可全屏预览。左右滑动切换，上下拖动退出。".jobsTr());
}

@end
