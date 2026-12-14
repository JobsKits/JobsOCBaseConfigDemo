//
//  JobsAsyncUIKitRenderingDiagnosticsDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderingDiagnosticsDemoVC.h"
#import "JobsOCThemeAwareDemoVC.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@interface JobsAsyncUIKitRenderingDiagnosticsDemoVC ()

Prop_strong() UIScrollView *demoScrollView;
Prop_strong() UIStackView *samplesStack;
Prop_strong() JobsAsyncUIKitLabel *plainLabel;
Prop_strong() JobsAsyncUIKitLabel *richLabel;
Prop_strong() JobsAsyncUIKitImageView *dataImageView;
Prop_strong() JobsAsyncUIKitImageView *fileImageView;
Prop_strong() JobsAsyncUIKitShapeView *gradientView;
Prop_strong() JobsAsyncUIKitShapeView *pathView;
Prop_strong() UIButton *rerenderButton;
Prop_strong() UIButton *cancelButton;
Prop_strong() UITextField *demoInputField;
Prop_strong() UITextView *demoEditorView;
Prop_strong() UILabel *renderStatusLabel;
Prop_strong() NSArray<UILabel *> *sectionHeadings;
Prop_strong() MASConstraint *plainLabelHeight;
Prop_strong() JobsAsyncUIKitTask *measurementTask;

@end

@implementation JobsAsyncUIKitRenderingDiagnosticsDemoVC

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    NSString *title = self.demoNavigationTitle().jobsTr();
    self.byTitle(title);
    self.gk_navTitle = title;
}

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"异步绘制诊断";
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installSamples];
    };
}

- (void)installSamples {
    self.parityScrollView.byRemove();
    self.demoScrollView
        .addOn(self.view)
        .byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.gk_navigationBar.mas_bottom);
            make.leading.trailing.equalTo(self.view);
            make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
        });
    self.samplesStack
        .addOn(self.demoScrollView)
        .byAdd(^(MASConstraintMaker *make) {
            make.edges.equalTo(self.demoScrollView);
            make.width.equalTo(self.demoScrollView);
        });
    NSArray<NSArray<UIView *> *> *sections = @[
        @[self.plainLabel, self.richLabel],
        @[self.dataImageView, self.fileImageView],
        @[self.gradientView, self.pathView],
        @[self.demoInputField, self.demoEditorView, self.rerenderButton, self.cancelButton, self.renderStatusLabel]
    ];
    [sections enumerateObjectsUsingBlock:^(NSArray<UIView *> *views, NSUInteger index, BOOL *stop) {
        [self.samplesStack addArrangedSubview:self.sectionHeadings[index]];
        for (UIView *view in views) {
            [self.samplesStack addArrangedSubview:view];
        }
        [self.samplesStack setCustomSpacing:24 afterView:views.lastObject];
    }];
    [self.plainLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        self.plainLabelHeight = make.height.equalTo(@92).priority(999);
    }];
    [self.richLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@54);
    }];
    [self.dataImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(@128);
    }];
    [self.fileImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(@112);
    }];
    [self.gradientView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(@56);
    }];
    [self.pathView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(@54);
    }];
    [self.demoInputField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@44);
    }];
    [self.demoEditorView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@72);
    }];
    [self.rerenderButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@44);
    }];
    [self.cancelButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@44);
    }];
}

- (UIScrollView *)demoScrollView {
    if (!_demoScrollView) {
        _demoScrollView = jobsMakeScrollView(^(__kindof UIScrollView *scrollView) {
            scrollView
                .byAlwaysBounceVertical(YES)
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .byBgColor(JobsSystemGroupedBackgroundColor);
            scrollView.byKeyboardDismissMode(UIScrollViewKeyboardDismissModeInteractive);
            scrollView.accessibilityIdentifier = @"jobs.asyncUIKit.renderingDiagnosticsPage";
        });
    }
    return _demoScrollView;
}

- (UIStackView *)samplesStack {
    if (!_samplesStack) {
        _samplesStack = jobsMakeStackView(^(__kindof UIStackView *stack) {
            stack
                .byAxis(UILayoutConstraintAxisVertical)
                .bySpacing(10)
                .byLayoutMarginsRelativeArrangement(YES)
                .byLayoutMargins(UIEdgeInsetsMake(20, 18, 24, 18));
        });
    }
    return _samplesStack;
}

- (NSArray<UILabel *> *)sectionHeadings {
    if (!_sectionHeadings) {
        NSArray<NSString *> *titles = @[@"异步文本".jobsTr(), @"异步图片".jobsTr(),
                                        @"异步绘制".jobsTr(), @"原生交互与渲染状态".jobsTr()];
        NSMutableArray<UILabel *> *headings = [NSMutableArray arrayWithCapacity:titles.count];
        for (NSString *title in titles) {
            UILabel *heading = jobsMakeLabel(^(__kindof UILabel *label) {
                label
                    .byText(title)
                    .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleHeadline])
                    .byTextAlignment(NSTextAlignmentNatural)
                    .byTextCor(JobsLabelColor)
                    .byNumberOfLines(0);
                label.adjustsFontForContentSizeCategory = YES;
                label.accessibilityTraits |= UIAccessibilityTraitHeader;
            });
            [headings addObject:heading];
        }
        _sectionHeadings = headings.copy;
    }
    return _sectionHeadings;
}

- (JobsAsyncUIKitLabel *)plainLabel {
    if (!_plainLabel) {
        _plainLabel = JobsAsyncUIKitLabel.new;
        _plainLabel.text = @"UIKit 继续处理视图和交互。JobsAsyncUIKit 在后台测量文本、绘制像素，然后回到主线程显示。".jobsTr();
        _plainLabel.font = UIFontWeightRegularSize(16);
        JobsOCBindAsyncDemoLabelColor(_plainLabel);
        _plainLabel.numberOfLines = 3;
        _plainLabel.lineBreakMode = NSLineBreakByTruncatingTail;
        _plainLabel.textAlignment = NSTextAlignmentNatural;
        _plainLabel.adjustsFontForContentSizeCategory = YES;
        _plainLabel.textStyle = UIFontTextStyleBody;
        _plainLabel.preferredMaxLayoutWidth = 280;
        _plainLabel.textInsets = UIEdgeInsetsMake(10, 12, 10, 12);
        _plainLabel.renderPriority = JobsAsyncUIKitRenderPriorityVisible;
        _plainLabel.placeholderColor = JobsSecondarySystemGroupedBackgroundColor;
        _plainLabel.accessibilityIdentifier = @"jobs.asyncUIKit.controls.text";
        [_plainLabel setContentCompressionResistancePriority:UILayoutPriorityRequired
                                                     forAxis:UILayoutConstraintAxisVertical];
    }
    return _plainLabel;
}

- (JobsAsyncUIKitLabel *)richLabel {
    if (!_richLabel) {
        _richLabel = JobsAsyncUIKitLabel.new;
        _richLabel.font = UIFontWeightRegularSize(15);
        _richLabel.textColor = UIColor.systemBlueColor;
        _richLabel.numberOfLines = 0;
        _richLabel.lineBreakMode = NSLineBreakByCharWrapping;
        _richLabel.textAlignment = NSTextAlignmentCenter;
        _richLabel.adjustsFontForContentSizeCategory = YES;
        _richLabel.textStyle = UIFontTextStyleCallout;
        _richLabel.preferredMaxLayoutWidth = 280;
        _richLabel.textInsets = UIEdgeInsetsMake(10, 12, 10, 12);
        _richLabel.attributedText = [[NSAttributedString alloc] initWithString:@"点按富文本链接".jobsTr()
                                                                    attributes:@{
            NSLinkAttributeName: @"jobs-async-uikit",
            NSUnderlineStyleAttributeName: @(NSUnderlineStyleSingle)
        }];
        _richLabel.renderPriority = JobsAsyncUIKitRenderPriorityVisible;
        _richLabel.placeholderColor = JobsSecondarySystemGroupedBackgroundColor;
        _richLabel.accessibilityIdentifier = @"jobs.asyncUIKit.controls.link";
        __weak typeof(self) weakSelf = self;
        _richLabel.linkHandler = ^(id link) {
            JobsAsyncUIKitRenderingDiagnosticsDemoVC *controller = weakSelf;
            if (controller) {
                controller.renderStatusLabel.byText(@"已触发链接回调".jobsTr());
            }
        };
    }
    return _richLabel;
}

- (JobsAsyncUIKitImageView *)dataImageView {
    if (!_dataImageView) {
        _dataImageView = JobsAsyncUIKitImageView.new;
        NSURL *fileURL = [NSBundle.mainBundle URLForResource:@"JobsAsyncUIKitMoment01" withExtension:@"jpg"];
        _dataImageView.imageData = fileURL ? [NSData dataWithContentsOfURL:fileURL options:NSDataReadingMappedIfSafe error:NULL] : nil;
        _dataImageView.placeholderImage = [UIImage systemImageNamed:@"photo"];
        _dataImageView.placeholderColor = JobsSecondarySystemGroupedBackgroundColor;
        _dataImageView.allowsUpscaling = NO;
        _dataImageView.renderPriority = JobsAsyncUIKitRenderPriorityVisible;
        _dataImageView.accessibilityLabel = @"从图片数据解码".jobsTr();
        _dataImageView.isAccessibilityElement = YES;
        _dataImageView.accessibilityTraits = UIAccessibilityTraitImage;
        _dataImageView.byContentMode(UIViewContentModeScaleAspectFit);
    }
    return _dataImageView;
}

- (JobsAsyncUIKitImageView *)fileImageView {
    if (!_fileImageView) {
        _fileImageView = JobsAsyncUIKitImageView.new;
        _fileImageView.imageURL = [NSBundle.mainBundle URLForResource:@"JobsAsyncUIKitMoment02" withExtension:@"jpg"];
        _fileImageView.placeholderImage = [UIImage systemImageNamed:@"photo.on.rectangle"];
        _fileImageView.placeholderColor = JobsTertiarySystemGroupedBackgroundColor;
        _fileImageView.allowsUpscaling = YES;
        _fileImageView.renderPriority = JobsAsyncUIKitRenderPriorityPrefetch;
        _fileImageView.isAccessibilityElement = YES;
        _fileImageView.accessibilityLabel = @"从本地 URL 解码".jobsTr();
        _fileImageView.accessibilityTraits = UIAccessibilityTraitImage;
        _fileImageView.byContentMode(UIViewContentModeScaleAspectFill);
    }
    return _fileImageView;
}

- (JobsAsyncUIKitShapeView *)gradientView {
    if (!_gradientView) {
        _gradientView = JobsAsyncUIKitShapeView.new;
        _gradientView.fillColor = UIColor.systemBlueColor;
        _gradientView.endColor = UIColor.systemTealColor;
        _gradientView.strokeColor = UIColor.systemIndigoColor;
        _gradientView.lineWidth = 2;
        _gradientView.cornerRadius = 16;
        _gradientView.path = nil;
        _gradientView.placeholderColor = JobsSecondarySystemGroupedBackgroundColor;
        _gradientView.renderPriority = JobsAsyncUIKitRenderPriorityVisible;
        _gradientView.isAccessibilityElement = YES;
        _gradientView.accessibilityLabel = @"异步渐变圆角与描边".jobsTr();
        _gradientView.accessibilityTraits = UIAccessibilityTraitImage;
    }
    return _gradientView;
}

- (JobsAsyncUIKitShapeView *)pathView {
    if (!_pathView) {
        _pathView = JobsAsyncUIKitShapeView.new;
        _pathView.fillColor = UIColor.systemGreenColor;
        _pathView.endColor = UIColor.systemMintColor;
        _pathView.strokeColor = UIColor.systemGreenColor;
        _pathView.lineWidth = 2;
        _pathView.cornerRadius = 0;
        _pathView.path = jobsMakeBezierPath(^(__kindof UIBezierPath *path) {
            [path moveToPoint:CGPointMake(8, 46)];
            [path addQuadCurveToPoint:CGPointMake(94, 16) controlPoint:CGPointMake(50, -2)];
            [path addQuadCurveToPoint:CGPointMake(176, 8) controlPoint:CGPointMake(130, 40)];
            [path addLineToPoint:CGPointMake(176, 46)];
            [path closePath];
        });
        _pathView.placeholderColor = JobsTertiarySystemGroupedBackgroundColor;
        _pathView.renderPriority = JobsAsyncUIKitRenderPriorityVisible;
        _pathView.isAccessibilityElement = YES;
        _pathView.accessibilityLabel = @"异步自定义路径".jobsTr();
        _pathView.accessibilityTraits = UIAccessibilityTraitImage;
    }
    return _pathView;
}

- (UITextField *)demoInputField {
    if (!_demoInputField) {
        _demoInputField = jobsMakeTextField(^(__kindof UITextField *field) {
            field
                .byPlaceholder(@"输入后点「更新并测量」".jobsTr())
                .byTextCor(JobsLabelColor)
                .byFont(UIFontWeightRegularSize(16))
                .byBorderStyle(UITextBorderStyleRoundedRect)
                .byClearButtonMode(UITextFieldViewModeWhileEditing);
        });
    }
    return _demoInputField;
}

- (UITextView *)demoEditorView {
    if (!_demoEditorView) {
        _demoEditorView = jobsMakeTextView(^(__kindof UITextView *demoEditorView) {
            demoEditorView
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
                .byText(@"这是可编辑、可选择、支持输入法的原生 UITextView。".jobsTr())
                .byTextCor(JobsLabelColor)
                .byBgColor(JobsSecondarySystemGroupedBackgroundColor)
                .byCornerRadius(10);
            demoEditorView.adjustsFontForContentSizeCategory = YES;
            demoEditorView.accessibilityLabel = @"原生多行编辑".jobsTr();
        });
    }
    return _demoEditorView;
}

- (UIButton *)rerenderButton {
    if (!_rerenderButton) {
        __weak typeof(self) weakSelf = self;
        _rerenderButton = jobsMakeButton(^(__kindof UIButton *button) {
            button
                .jobsResetBtnTitle(@"更新并测量".jobsTr())
                .jobsResetBtnTitleCor(UIColor.whiteColor)
                .jobsResetBtnBgCor([UIColor colorWithRed:0.13 green:0.29 blue:0.56 alpha:1.0])
                .jobsResetBtnCornerRadiusValue(10)
                .jobsResetBtnTitleFont(UIFontWeightBoldSize(16));
            UIAction *action = jobsMakeAction(@"更新并测量".jobsTr(), nil, nil, ^(UIAction *unused) {
                [weakSelf updateRenderSamples];
            }, nil);
            [button addAction:action forControlEvents:UIControlEventTouchUpInside];
        });
    }
    return _rerenderButton;
}

- (UIButton *)cancelButton {
    if (!_cancelButton) {
        __weak typeof(self) weakSelf = self;
        _cancelButton = jobsMakeButton(^(__kindof UIButton *button) {
            button
                .jobsResetBtnTitle(@"取消当前渲染".jobsTr())
                .jobsResetBtnTitleCor(JobsLabelColor)
                .jobsResetBtnBgCor(JobsSecondarySystemGroupedBackgroundColor)
                .jobsResetBtnCornerRadiusValue(10)
                .jobsResetBtnTitleFont(UIFontWeightRegularSize(16));
            UIAction *action = jobsMakeAction(@"取消当前渲染".jobsTr(), nil, nil, ^(UIAction *unused) {
                [weakSelf cancelRenderSamples];
            }, nil);
            [button addAction:action forControlEvents:UIControlEventTouchUpInside];
        });
    }
    return _cancelButton;
}

- (UILabel *)renderStatusLabel {
    if (!_renderStatusLabel) {
        _renderStatusLabel = jobsMakeLabel(^(__kindof UILabel *label) {
            label
                .byText(@"可点按链接、更新文本或取消任务".jobsTr())
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleFootnote])
                .byNumberOfLines(0)
                .byTextCor(JobsLabelColor);
            label.adjustsFontForContentSizeCategory = YES;
            label.accessibilityIdentifier = @"jobs.asyncUIKit.controls.status";
        });
    }
    return _renderStatusLabel;
}

- (void)updateRenderSamples {
    [self.view endEditing:YES];
    if (self.demoInputField.text.length > 0) {
        self.plainLabel.text = self.demoInputField.text;
    }
    self.renderStatusLabel.byText(@"正在后台测量".jobsTr());
    self.gradientView.renderPriority = JobsAsyncUIKitRenderPriorityVisible;
    [self.gradientView setNeedsAsyncRender];
    __weak typeof(self) weakSelf = self;
    self.plainLabel.renderCompletion = ^(BOOL didRender) {
        if (didRender && weakSelf.plainLabel.renderedImage) {
            NSUInteger lineCount = weakSelf.plainLabel.renderedTextLayout.lineCount;
            weakSelf.plainLabel.accessibilityHint = [NSString stringWithFormat:@"已异步渲染 %lu 行".jobsTr(),
                                                      (unsigned long)lineCount];
        }
    };
    [self.plainLabel setNeedsAsyncRender];
    CGFloat width = MAX(1, self.plainLabel.bounds.size.width);
    [self.measurementTask cancel];
    self.measurementTask = [self.plainLabel measureForWidth:width completion:^(CGSize size) {
        JobsAsyncUIKitRenderingDiagnosticsDemoVC *controller = weakSelf;
        if (controller && size.height > 0) {
            [controller.plainLabelHeight setOffset:MAX(62, ceil(size.height))];
            controller.renderStatusLabel.byText([NSString stringWithFormat:@"后台文本测量 %.0f × %.0f pt".jobsTr(),
                                                                              size.width, size.height]);
        }
    }];
}

- (void)cancelRenderSamples {
    [self.measurementTask cancel];
    NSArray<JobsAsyncUIKitRenderView *> *views = @[self.plainLabel, self.richLabel, self.dataImageView,
                                                  self.fileImageView, self.gradientView, self.pathView];
    for (JobsAsyncUIKitRenderView *view in views) {
        [view cancelRendering];
    }
    self.renderStatusLabel.byText(@"已取消当前渲染任务".jobsTr());
}

@end
