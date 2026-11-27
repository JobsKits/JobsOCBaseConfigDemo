//
//  CoreTextLearningVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "CoreTextLearningVC.h"

@interface CoreTextLearningVC ()

Prop_strong() UIScrollView *scroll;
Prop_strong() UIStackView *content;
Prop_strong() UISegmentedControl *exampleControl;
Prop_strong() UISwitch *widthSwitch;
Prop_strong() UISwitch *baselinesSwitch;
Prop_strong() CutomView *sampleView;
Prop_strong() UILabel *instruction;
Prop_strong() UILabel *widthTitle;
Prop_strong() UILabel *baselineTitle;
Prop_strong() UILabel *explanationTitle;
Prop_strong() UILabel *explanation;

@end

@implementation CoreTextLearningVC

-(void)viewDidLoad {
    [super viewDidLoad];
    self.makeNavByAlpha(1);
    [self buildLesson];
    [self localizeLesson];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(appearanceDidChange:)
                                               name:JobsThemeDidChangeNotification object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(languageDidChange:)
                                               name:语言切换 object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(appearanceDidChange:)
                                               name:UIContentSizeCategoryDidChangeNotification object:nil];
}

-(void)dealloc {
    [NSNotificationCenter.defaultCenter removeObserver:self];
}

-(UILabel *)lessonLabelWithStyle:(UIFontTextStyle)style {
    return jobsMakeLabel(^(__kindof UILabel *label) {
        label.byNumberOfLines(0)
            .byFont([UIFont preferredFontForTextStyle:style])
            .byAdjustsFontForContentSizeCategory(YES);
    });
}

-(UIStackView *)rowWithTitle:(UILabel *)title control:(UISwitch *)control {
    return jobsMakeStackView(^(__kindof UIStackView *row) {
        row.byAxis(UILayoutConstraintAxisHorizontal)
            .byAlignment(UIStackViewAlignmentCenter)
            .bySpacing(12)
            .byAddArrangedSubview(title)
            .byAddArrangedSubview(control);
        [control setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    });
}

-(void)buildLesson {
    @jobs_weakify(self)
    self.scroll = jobsMakeScrollView(^(__kindof UIScrollView *scroll) {
        @jobs_strongify(self)
        scroll.byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
            .byAlwaysBounceVertical(YES)
            .addOn(self.view)
            .byAdd(^(MASConstraintMaker *make) {
                make.top.equalTo(self.gk_navigationBar.mas_bottom);
                make.left.equalTo(self.view.mas_safeAreaLayoutGuideLeft);
                make.right.equalTo(self.view.mas_safeAreaLayoutGuideRight);
                make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
            });
    });
    self.content = jobsMakeStackView(^(__kindof UIStackView *stack) {
        @jobs_strongify(self)
        stack.byAxis(UILayoutConstraintAxisVertical)
            .bySpacing(14)
            .addOn(self.scroll)
            .byAdd(^(MASConstraintMaker *make) {
                make.edges.equalTo(self.scroll).insets(UIEdgeInsetsMake(16, 18, 26, 18));
                make.width.equalTo(self.scroll).offset(-36);
            });
    });
    self.instruction = [self lessonLabelWithStyle:UIFontTextStyleBody];
    self.widthTitle = [self lessonLabelWithStyle:UIFontTextStyleBody];
    self.baselineTitle = [self lessonLabelWithStyle:UIFontTextStyleBody];
    self.explanationTitle = [self lessonLabelWithStyle:UIFontTextStyleHeadline];
    self.explanation = [self lessonLabelWithStyle:UIFontTextStyleBody];

    self.exampleControl = jobsMakeSegmentedControl(@[@"", @""], ^(__kindof UISegmentedControl *control) {
        control.bySelectedSegmentIndex(0)
            .byAccessibilityIdentifier(@"jobs.coreText.example");
    });
    self.widthSwitch = jobsMakeSwitch(^(__kindof UISwitch *control) {
        control.byAccessibilityIdentifier(@"jobs.coreText.narrow");
    });
    self.baselinesSwitch = jobsMakeSwitch(^(__kindof UISwitch *control) {
        control.byAccessibilityIdentifier(@"jobs.coreText.baselines");
    });
    for (UIControl *control in @[self.exampleControl, self.widthSwitch, self.baselinesSwitch]) {
        [control addTarget:self action:@selector(exampleDidChange:) forControlEvents:UIControlEventValueChanged];
    }

    self.sampleView = CutomView.new;
    self.sampleView.byCornerRadius(14)
        .byClipsToBounds(YES)
        .byAccessibilityIdentifier(@"jobs.coreText.canvas");
    UIStackView *widthRow = [self rowWithTitle:self.widthTitle control:self.widthSwitch];
    UIStackView *baselineRow = [self rowWithTitle:self.baselineTitle control:self.baselinesSwitch];
    self.content
        .byAddArrangedSubview(self.instruction)
        .byAddArrangedSubview(self.exampleControl)
        .byAddArrangedSubview(widthRow)
        .byAddArrangedSubview(baselineRow)
        .byAddArrangedSubview(self.sampleView)
        .byAddArrangedSubview(self.explanationTitle)
        .byAddArrangedSubview(self.explanation);
}

-(void)localizeLesson {
    self.byGKNavTitle(@"Core Text 排版实验".jobsTr());
    self.instruction.byText(@"切换示例和栏宽，打开基线辅助线，看看 Core Text 如何安排每一行。".jobsTr());
    [self.exampleControl setTitle:@"段落".jobsTr() forSegmentAtIndex:0];
    [self.exampleControl setTitle:@"行内图片".jobsTr() forSegmentAtIndex:1];
    self.widthTitle.byText(@"窄栏".jobsTr());
    self.widthSwitch.accessibilityLabel = self.widthTitle.text;
    self.baselineTitle.byText(@"显示基线".jobsTr());
    self.baselinesSwitch.accessibilityLabel = self.baselineTitle.text;
    self.explanationTitle.byText(@"排版原理".jobsTr());
    [self refreshExample];
}

-(void)refreshExample {
    BOOL attachment = self.exampleControl.selectedSegmentIndex == 1;
    [self.sampleView showAttachment:attachment
                       narrowColumn:self.widthSwitch.isOn
                          baselines:self.baselinesSwitch.isOn];
    self.explanation.byText(attachment
        ? @"CTRunDelegate 提供图片宽度和基线高度。Core Text 预留位置，视图找到对应的 CTRun 再绘制图标。".jobsTr()
        : @"CTFramesetter 按栏宽生成 CTFrame。每一行是 CTLine，基线决定字形从哪里绘制。每个 CTRun 包含一组使用相同属性的字形。".jobsTr());
    [self refreshAppearance];
}

-(void)refreshAppearance {
    JobsThemeCenter *center = JobsThemeCenter.shared;
    UIColor *foreground = center.resolvedColorForKey(JobsThemeColorKeyTextPrimary);
    UIColor *accent = center.isDarkMode ? HEXCOLOR(0x77D8C4) : HEXCOLOR(0x0D6259);
    self.view.byBgColor(center.resolvedColorForKey(JobsThemeColorKeyBackgroundPrimary));
    self.sampleView.byBgColor(center.resolvedColorForKey(JobsThemeColorKeyBackgroundSecondary));
    for (UILabel *label in @[self.instruction, self.widthTitle, self.baselineTitle, self.explanationTitle, self.explanation]) {
        label.byTextColor(foreground);
    }
    self.widthSwitch.onTintColor = accent;
    self.baselinesSwitch.onTintColor = accent;
    [self.sampleView invalidateIntrinsicContentSize];
    [self.sampleView setNeedsDisplay];
}

-(void)exampleDidChange:(UIControl *)control {
    [self refreshExample];
}

-(void)appearanceDidChange:(NSNotification *)notification {
    [self refreshAppearance];
}

-(void)languageDidChange:(NSNotification *)notification {
    [self localizeLesson];
}

@end
