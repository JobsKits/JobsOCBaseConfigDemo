//
//  CompressStrVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "CompressStrVC.h"

static NSString *const JobsStringCodecCompressionMarker = @"JobsZlib1:";

static NSString *JobsStringCodecEncode(NSString *source) {
    NSData *original = [source dataUsingEncoding:NSUTF8StringEncoding];
    NSData *compressed = [original compressedDataUsingAlgorithm:NSDataCompressionAlgorithmZlib error:NULL];
    if (!compressed.length) return nil;

    NSMutableData *archive = [[JobsStringCodecCompressionMarker dataUsingEncoding:NSUTF8StringEncoding] mutableCopy];
    [archive appendData:compressed];
    return [archive base64EncodedStringWithOptions:0];
}

static NSString *JobsStringCodecDecode(NSString *encoded) {
    NSString *base64 = [[encoded componentsSeparatedByCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet]
        componentsJoinedByString:@""];
    NSData *archive = [[NSData alloc] initWithBase64EncodedString:base64 ?: @"" options:0];
    NSData *marker = [JobsStringCodecCompressionMarker dataUsingEncoding:NSUTF8StringEncoding];
    NSData *original = nil;
    if (archive.length >= marker.length &&
        [archive rangeOfData:marker options:NSDataSearchAnchored range:NSMakeRange(0, marker.length)].length) {
        NSData *compressed = [archive subdataWithRange:NSMakeRange(marker.length, archive.length - marker.length)];
        original = [compressed decompressedDataUsingAlgorithm:NSDataCompressionAlgorithmZlib error:NULL];
    } else if (archive.length) {
        // 保留旧版归档格式的解码。
        original = [NSKeyedUnarchiver unarchivedObjectOfClass:NSData.class fromData:archive error:NULL];
    }
    return original ? [[NSString alloc] initWithData:original encoding:NSUTF8StringEncoding] : nil;
}

@interface JobsStringCodecPanel : UIScrollView <JXCategoryListContentViewDelegate>

Prop_copy()NSString *inputTitle;
Prop_copy()NSString *outputTitle;
Prop_copy()NSString *actionTitle;
Prop_strong()UIStackView *form;
Prop_strong()UILabel *inputLabel;
Prop_strong()UILabel *outputLabel;
Prop_strong()UITextView *inputTextView;
Prop_strong()UITextView *outputTextView;
Prop_strong()UIButton *actionButton;

-(instancetype)initWithInputTitle:(NSString *)inputTitle
                     outputTitle:(NSString *)outputTitle
                     actionTitle:(NSString *)actionTitle
                      identifier:(NSString *)identifier
                       onExecute:(jobsByVoidBlock)onExecute;
-(jobsByVoidBlock _Nonnull)refreshLabels;

@end

@implementation JobsStringCodecPanel

-(instancetype)initWithInputTitle:(NSString *)inputTitle
                     outputTitle:(NSString *)outputTitle
                     actionTitle:(NSString *)actionTitle
                      identifier:(NSString *)identifier
                       onExecute:(jobsByVoidBlock)onExecute{
    if (self = [super initWithFrame:CGRectZero]) {
        _inputTitle = [inputTitle copy];
        _outputTitle = [outputTitle copy];
        _actionTitle = [actionTitle copy];
        self.byAlwaysBounceVertical(YES)
            .byKeyboardDismissMode(UIScrollViewKeyboardDismissModeInteractive)
            .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
            .byAccessibilityIdentifier(identifier);
        self.inputTextView.byAccessibilityIdentifier([identifier stringByAppendingString:@".input"]);
        self.outputTextView.byAccessibilityIdentifier([identifier stringByAppendingString:@".output"]);
        self.actionButton.onClickBy(^(UIButton *button) {
            onExecute();
        }).byAccessibilityIdentifier([identifier stringByAppendingString:@".execute"]);
        self.refreshLabels();
        self.form
            .byAddArrangedSubview(self.inputLabel)
            .byAddArrangedSubview(self.inputTextView)
            .byAddArrangedSubview(self.outputLabel)
            .byAddArrangedSubview(self.outputTextView)
            .byAddArrangedSubview(self.actionButton);
        [self.form setCustomSpacing:18 afterView:self.inputTextView];
        [self.form setCustomSpacing:18 afterView:self.outputTextView];
        [self.inputTextView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(132);
        }];
        [self.outputTextView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(132);
        }];
        [self.actionButton mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_greaterThanOrEqualTo(48);
        }];
    }
    return self;
}

-(UIView *)listView{
    return self;
}

-(jobsByVoidBlock _Nonnull)refreshLabels{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        NSString *inputTitle = self.inputTitle.jobsTr();
        NSString *outputTitle = self.outputTitle.jobsTr();
        self.inputLabel.byText(inputTitle);
        self.outputLabel.byText(outputTitle);
        self.inputTextView.accessibilityLabel = inputTitle;
        self.outputTextView.accessibilityLabel = outputTitle;
        self.actionButton.jobsResetBtnTitle(self.actionTitle.jobsTr());
    };
}

-(UIStackView *)form{
    if (!_form) {
        _form = jobsMakeStackView(^(UIStackView *stack) {
            stack.byAxis(UILayoutConstraintAxisVertical)
                .bySpacing(8)
                .addOn(self)
                .byAdd(^(MASConstraintMaker *make) {
                    make.edges.equalTo(self).insets(UIEdgeInsetsMake(20, 16, 20, 16));
                    make.width.equalTo(self).offset(-32);
                });
        });
    }
    return _form;
}

-(UILabel *)inputLabel{
    if (!_inputLabel) _inputLabel = self.makeFieldLabel();
    return _inputLabel;
}

-(UILabel *)outputLabel{
    if (!_outputLabel) _outputLabel = self.makeFieldLabel();
    return _outputLabel;
}

-(JobsRetLabelByVoidBlock _Nonnull)makeFieldLabel{
    return ^UILabel *{
        return jobsMakeLabel(^(UILabel *label) {
            label.byFont(UIFontWeightSemiboldSize(15))
                .byTextCor(JobsLabelColor)
                .byNumberOfLines(0);
        });
    };
}

-(UITextView *)inputTextView{
    if (!_inputTextView) _inputTextView = self.makeTextView(YES);
    return _inputTextView;
}

-(UITextView *)outputTextView{
    if (!_outputTextView) _outputTextView = self.makeTextView(NO);
    return _outputTextView;
}

-(JobsRetTextViewByBOOLBlock _Nonnull)makeTextView{
    return ^UITextView *(BOOL editable){
        return jobsMakeTextView(^(UITextView *textView) {
            textView.byEditable(editable)
                .bySelectable(YES)
                .byFont([UIFont monospacedSystemFontOfSize:14 weight:UIFontWeightRegular])
                .byTextCor(JobsLabelColor)
                .byTextContainerInset(UIEdgeInsetsMake(10, 10, 10, 10))
                .byBgColor(JobsSecondarySystemBackgroundColor);
            textView.layer.byCornerRadius(10).byMasksToBounds(YES);
        });
    };
}

-(UIButton *)actionButton{
    if (!_actionButton) {
        _actionButton = jobsMakeButton(^(UIButton *button) {
            button.jobsResetBtnTitleCor(JobsWhiteColor)
                .jobsResetBtnTitleFont(UIFontWeightSemiboldSize(16))
                .jobsResetBtnBgCor(JobsSystemBlueColor)
                .byClipsToBounds(YES);
            button.layer.byCornerRadius(10);
        });
    }
    return _actionButton;
}

@end

@interface CompressStrVC () <JXCategoryListContainerViewDelegate, JXCategoryViewDelegate>

Prop_strong()JXCategoryTitleView *categoryView;
Prop_strong()JXCategoryListContainerView *listContainerView;
Prop_strong()JXCategoryIndicatorLineView *lineView;
Prop_strong()JobsStringCodecPanel *compressPanel;
Prop_strong()JobsStringCodecPanel *decompressPanel;
Prop_copy(nullable)NSString *compressedBase64Str;

@end

// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_BEGIN CompressStrVC
@interface CompressStrVC (JobsPropertyDSLSetterAutogen_80afe47fbc)
-(void)setCompressedBase64Str:(NSString * _Nullable)data;
@end
// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_END CompressStrVC

@implementation CompressStrVC

-(void)viewDidLoad{
    [super viewDidLoad];
    self.view.byBgColor(JobsSystemBackgroundColor);
    self.makeNavByAlpha(1);
    self.listContainerView
        .addOn(self.view)
        .byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.categoryView.mas_bottom);
            make.left.right.equalTo(self.view);
            make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
        });
    for (NSString *name in @[语言切换, JobsThemeDidChangeNotification]) {
        [self addNotificationName:name block:^(id weakSelf, id notification) {
            CompressStrVC *controller = weakSelf;
            if (controller) controller.refreshCategoryPresentation();
        }];
    }
}

-(jobsByVoidBlock _Nonnull)refreshCategoryPresentation{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.categoryView.byTitles(@[@"字符串压缩".jobsTr(), @"字符串解压".jobsTr()])
            .byTitleColor(JobsSecondaryLabelColor)
            .byTitleSelectedColor(JobsSystemBlueColor);
        self.lineView.indicatorColor = JobsSystemBlueColor;
        [self.categoryView reloadDataWithoutListContainer];
        if (self->_compressPanel) self->_compressPanel.refreshLabels();
        if (self->_decompressPanel) self->_decompressPanel.refreshLabels();
    };
}

-(NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return 2;
}

-(id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView
                                       initListForIndex:(NSInteger)index{
    return index == 0 ? self.compressPanel : self.decompressPanel;
}

-(void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    [self.view endEditing:YES];
}

-(JXCategoryListContainerView *)listContainerView{
    if (!_listContainerView) {
        _listContainerView = [JXCategoryListContainerView.alloc initWithType:JXCategoryListContainerType_ScrollView
                                                                    delegate:self];
    }
    return _listContainerView;
}

-(JXCategoryIndicatorLineView *)lineView{
    if (!_lineView) {
        _lineView = jobsMakeCategoryIndicatorLineView(^(JXCategoryIndicatorLineView *line) {
            line.indicatorColor = JobsSystemBlueColor;
            line.indicatorHeight = 3;
        });
    }
    return _lineView;
}

-(JXCategoryTitleView *)categoryView{
    if (!_categoryView) {
        _categoryView = jobsMakeCategoryTitleView(^(JXCategoryTitleView *view) {
            view.byTitles(@[@"字符串压缩".jobsTr(), @"字符串解压".jobsTr()])
                .byTitleColor(JobsSecondaryLabelColor)
                .byTitleSelectedColor(JobsSystemBlueColor)
                .byTitleFont(UIFontWeightRegularSize(15))
                .byTitleSelectedFont(UIFontWeightSemiboldSize(15))
                .byIndicators(@[self.lineView])
                .byListContainer(self.listContainerView)
                .byDelegate(self)
                .byBgColor(JobsSystemBackgroundColor)
                .byAccessibilityIdentifier(@"jobs.stringCodec.tabs")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom);
                    make.left.right.equalTo(self.view);
                    make.height.mas_equalTo(48);
                });
        });
    }
    return _categoryView;
}

-(JobsStringCodecPanel *)compressPanel{
    if (!_compressPanel) {
        @jobs_weakify(self)
        _compressPanel = [JobsStringCodecPanel.alloc initWithInputTitle:@"原始字符串"
                                                           outputTitle:@"压缩后字符串"
                                                           actionTitle:@"开始压缩"
                                                            identifier:@"jobs.stringCodec.compress"
                                                             onExecute:^{
            @jobs_strongify(self)
            if (self) self.compressInput();
        }];
        _compressPanel.inputTextView.byText(@"这是一个需要压缩的字符串");
    }
    return _compressPanel;
}

-(JobsStringCodecPanel *)decompressPanel{
    if (!_decompressPanel) {
        @jobs_weakify(self)
        _decompressPanel = [JobsStringCodecPanel.alloc initWithInputTitle:@"压缩后字符串"
                                                             outputTitle:@"原始字符串"
                                                             actionTitle:@"开始解压"
                                                              identifier:@"jobs.stringCodec.decompress"
                                                               onExecute:^{
            @jobs_strongify(self)
            if (self) self.decompressInput();
        }];
        _decompressPanel.inputTextView.byText(self.compressedBase64Str ?: @"");
    }
    return _decompressPanel;
}

-(jobsByVoidBlock _Nonnull)compressInput{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [self.view endEditing:YES];
        NSString *source = self.compressPanel.inputTextView.text;
        if (!source.length) {
            self.compressPanel.outputTextView.byText(@"");
            @"请输入原始字符串".jobsTr().toast();
            return;
        }
        NSString *encoded = JobsStringCodecEncode(source);
        if (!encoded.length) {
            self.compressPanel.outputTextView.byText(@"");
            @"压缩失败".jobsTr().toast();
            return;
        }
        self.compressPanel.outputTextView.byText(encoded);
        UITextView *decodeInput = self->_decompressPanel.inputTextView;
        if (decodeInput && (!decodeInput.text.length || [decodeInput.text isEqualToString:self.compressedBase64Str])) {
            decodeInput.byText(encoded);
            self->_decompressPanel.outputTextView.byText(@"");
        }
        self.compressedBase64Str = encoded;
    };
}

-(jobsByVoidBlock _Nonnull)decompressInput{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [self.view endEditing:YES];
        NSString *decoded = JobsStringCodecDecode(self.decompressPanel.inputTextView.text);
        self.decompressPanel.outputTextView.byText(decoded ?: @"");
        if (!decoded) @"解压失败".jobsTr().toast();
    };
}

// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_BEGIN CompressStrVC
-(JobsRetCompressStrVCByNSStringBlock _Nonnull)byCompressedBase64Str{
    @jobs_weakify(self)
    return ^__kindof CompressStrVC * _Nullable(NSString * _Nullable data){
        @jobs_strongify(self)
        [self setCompressedBase64Str:data];
        return self;
    };
}
// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_END CompressStrVC
@end
