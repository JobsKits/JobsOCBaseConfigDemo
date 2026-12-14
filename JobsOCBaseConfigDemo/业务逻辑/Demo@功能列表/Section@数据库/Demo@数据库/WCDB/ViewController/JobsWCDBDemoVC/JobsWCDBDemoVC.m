//
//  JobsWCDBDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月26日，星期四.
//

#import "JobsWCDBDemoVC.h"

@interface JobsWCDBDemoVC () {

    UILabel *_mainTitleLabel;
    UILabel *_subtitleLabel;
    UIButton *_pathButton;
    UILabel *_pathLabel;
    NSArray<UIButton *> *_actionButtons;
    UITextView *_console;
    NSString *_statusKey;
    NSString *_errorDetail;
    NSArray<NSArray<NSObject *> *> *_rows;
}

-(jobsByVoidBlock _Nonnull)insertRow;
-(jobsByVoidBlock _Nonnull)queryRows;
-(jobsByVoidBlock _Nonnull)clearRows;
-(jobsByVoidBlock _Nonnull)refreshPresentation;
-(jobsByVoidBlock _Nonnull)buildInterface;
-(void)showStatus:(NSString *)statusKey
             rows:(NSArray<NSArray<NSObject *> *> *)rows
            error:(nullable NSString *)errorDetail;

@end

@implementation JobsWCDBDemoVC

-(void)dealloc{
    JobsRemoveNotification(self);
}

-(void)viewDidLoad{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsWCDBDemoVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        [super viewDidLoad];
        self->_statusKey = @"等待数据库操作";
        self.makeNavByAlpha(1);
        self.buildInterface();
        self.refreshPresentation();
        [self addNotificationName:语言切换 block:^(id _Nullable observer, id _Nullable value) {
            @jobs_strongify(self)
            if (self) {
                self.refreshPresentation();
            }
        }];
        [self addNotificationName:JobsThemeDidChangeNotification block:^(id _Nullable observer, id _Nullable value) {
            @jobs_strongify(self)
            if (self) {
                self.refreshPresentation();
            }
        }];
    };
}

-(jobsByVoidBlock _Nonnull)buildInterface{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        self->_mainTitleLabel = jobsMakeLabel(^(UILabel *label) {
            label.byText(@"WCDB")
                .byFont(UIFontWeightSemiboldSize(16))
                .byTextAlignment(NSTextAlignmentCenter);
        });
        self->_subtitleLabel = jobsMakeLabel(^(UILabel *label) {
            label.byFont(UIFontWeightRegularSize(10))
                .byTextAlignment(NSTextAlignmentCenter)
                .byNumberOfLines(2)
                .byLineBreakMode(NSLineBreakByWordWrapping);
        });
        UIStackView *titleView = jobsMakeStackView(^(UIStackView *stack) {
            stack.byAxis(UILayoutConstraintAxisVertical)
                .byAlignment(UIStackViewAlignmentFill)
                .bySpacing(1);
            [stack addArrangedSubview:self->_mainTitleLabel];
            [stack addArrangedSubview:self->_subtitleLabel];
            CGFloat width = MIN(CGRectGetWidth(self.view.bounds) * 0.68, 255);
            stack.byFrame(CGRectMake(0, 0, width, 44));
        });
        self.byGKNavTitle(@"WCDB").byGKNavTitleView(titleView);

        self->_pathButton = jobsMakeButton(^(UIButton *button) {
            button.onClickBy(^(UIButton *sender) {
                UIPasteboard.generalPasteboard.byString(JobsWCDBDemoPath());
                @"复制成功".jobsTr().toast();
            })
                .byEnabled(JobsWCDBDemoIsAvailable())
                .byAccessibilityIdentifier(@"jobs.database.wcdb.path")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(12);
                    make.left.equalTo(self.view.mas_safeAreaLayoutGuideLeft).offset(16);
                    make.right.equalTo(self.view.mas_safeAreaLayoutGuideRight).offset(-16);
                    make.height.mas_greaterThanOrEqualTo(44);
                });
        });
        UIImageView *copyIcon = jobsMakeImageView(^(UIImageView *imageView) {
            imageView.byImage(@"doc.on.doc".sys_img)
                .addOn(self->_pathButton)
                .byAdd(^(MASConstraintMaker *make) {
                    make.right.centerY.equalTo(self->_pathButton);
                    make.size.mas_equalTo(CGSizeMake(16, 16));
                });
        });
        self->_pathLabel = jobsMakeLabel(^(UILabel *label) {
            label.byFont([UIFont preferredFontForTextStyle:UIFontTextStyleFootnote])
                .byNumberOfLines(0)
                .addOn(self->_pathButton)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.bottom.left.equalTo(self->_pathButton);
                    make.right.equalTo(copyIcon.mas_left).offset(-8);
                });
        });
        UIStackView *buttons = jobsMakeStackView(^(UIStackView *stack) {
            stack.byAxis(UILayoutConstraintAxisVertical)
                .byDistribution(UIStackViewDistributionFillEqually)
                .bySpacing(4)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self->_pathButton.mas_bottom).offset(12);
                    make.left.right.equalTo(self->_pathButton);
                });
        });
        NSArray<NSString *> *identifiers = @[@"jobs.database.wcdb.insert", @"jobs.database.wcdb.query", @"jobs.database.wcdb.clear"];
        NSArray<jobsByVoidBlock> *actions = @[self.insertRow, self.queryRows, self.clearRows];
        NSMutableArray<UIButton *> *actionButtons = NSMutableArray.array;
        for (NSUInteger index = 0; index < actions.count; index++) {
            jobsByVoidBlock action = actions[index];
            UIButton *button = jobsMakeButton(^(UIButton *target) {
                target.jobsResetBtnTitleFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
                    .jobsResetBtnCornerRadiusValue(10)
                    .jobsUpdateButtonConfigurationBy(^(UIButtonConfiguration *configuration) {
                        configuration.byContentInsets(NSDirectionalEdgeInsetsMake(8, 6, 8, 6))
                            .byTitleLineBreakMode(NSLineBreakByWordWrapping);
                    })
                    .onClickBy(^(UIButton *sender) {
                        action();
                    })
                    .byEnabled(JobsWCDBDemoIsAvailable())
                    .byAccessibilityIdentifier(identifiers[index])
                    .byAdd(^(MASConstraintMaker *make) {
                        make.height.mas_greaterThanOrEqualTo(44);
                    });
            });
            [actionButtons addObject:button];
        }
        self->_actionButtons = actionButtons.copy;
        UIStackView *firstRow = jobsMakeStackView(^(UIStackView *stack) {
            stack.byAxis(UILayoutConstraintAxisHorizontal)
                .byDistribution(UIStackViewDistributionFillEqually)
                .bySpacing(8);
            [stack addArrangedSubview:actionButtons[0]];
            [stack addArrangedSubview:actionButtons[1]];
        });
        [buttons addArrangedSubview:firstRow];
        [buttons addArrangedSubview:actionButtons[2]];

        self->_console = jobsMakeTextView(^(UITextView *textView) {
            textView.byEditable(NO)
                .byFont(UIFontMonospacedSystemWeightRegularSize(12))
                .byTextContainerInset(UIEdgeInsetsMake(12, 8, 12, 8))
                .byAccessibilityIdentifier(@"jobs.database.wcdb.console")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(buttons.mas_bottom).offset(12);
                    make.left.right.equalTo(self->_pathButton);
                    make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-16);
                });
        });
    };
}

-(jobsByVoidBlock _Nonnull)refreshPresentation{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || !self->_console) {
            return;
        }
        self.view.byBgColor(JobsSystemBackgroundColor);
        self->_mainTitleLabel.byTextCor(JobsLabelColor);
        UIColor *foreground = JobsThemeCenter.shared.resolvedColorForKey(JobsThemeColorKeyTextPrimary);
        UIColor *supportingTextColor = JobsColorWithAlpha(foreground, 0.76);
        self->_subtitleLabel.byText(@"腾讯微信二开：SQLite+SQLCipher".jobsTr())
            .byTextCor(supportingTextColor);
        self->_pathLabel.byTextCor(supportingTextColor);
        self->_pathButton.byTintColor(supportingTextColor);
        NSArray<NSString *> *titleKeys = @[@"插入一行", @"查询最近20条数据", @"清空数据库"];
        [self->_actionButtons enumerateObjectsUsingBlock:^(UIButton *button, NSUInteger index, BOOL *stop) {
            button.jobsResetBtnTitle(titleKeys[index].jobsTr())
                .jobsResetBtnTitleCor(JobsLabelColor)
                .jobsResetBtnBgCor(JobsSecondarySystemBackgroundColor);
        }];

        if (JobsWCDBDemoIsAvailable()) {
            NSString *path = JobsWCDBDemoPath();
            NSString *displayPath = [NSString stringWithFormat:@"数据库路径：%@".jobsTr(), path];
            self->_pathLabel.byText(displayPath);
            self->_pathButton.byAccessibilityLabel([NSString stringWithFormat:@"%@, %@", @"复制数据库路径".jobsTr(), path]);
        } else {
            self->_statusKey = @"数据库尚未就绪。";
        }
        NSMutableArray<NSString *> *lines = [NSMutableArray arrayWithObject:self->_statusKey.jobsTr()];
        if (self->_errorDetail.length) {
            [lines addObject:self->_errorDetail];
        }
        if (self->_rows.count) {
            NSString *locale = LanMgr.languageCodeByAppLanguage(LanMgr.language);
            NSDateFormatter *formatter = jobsMakeDateFormatter(^(NSDateFormatter *dateFormatter) {
                dateFormatter.byDateStyle(NSDateFormatterShortStyle)
                    .byTimeStyle(NSDateFormatterMediumStyle)
                    .byLocale(locale.length ? [NSLocale localeWithLocaleIdentifier:locale] : NSLocale.currentLocale);
            });
            for (NSArray<NSObject *> *row in self->_rows) {
                NSDate *createdAt = [NSDate dateWithTimeIntervalSince1970:((NSNumber *)row[1]).doubleValue];
                [lines addObject:[NSString stringWithFormat:@"%@ | %@ | %@", row[0], [formatter stringFromDate:createdAt], row[2]]];
            }
        }
        NSString *text = [lines componentsJoinedByString:@"\n"];
        if (![self->_console.text isEqualToString:text]) {
            self->_console.byText(text);
        }
        self->_console.byTextCor(JobsLabelColor)
            .byBgColor(JobsSecondarySystemBackgroundColor);
    };
}

-(void)showStatus:(NSString *)statusKey
             rows:(NSArray<NSArray<NSObject *> *> *)rows
            error:(nullable NSString *)errorDetail{
    _statusKey = statusKey;
    _rows = rows;
    _errorDetail = errorDetail;
    self.refreshPresentation();
    _console.byContentOffset(CGPointZero);
}

-(jobsByVoidBlock _Nonnull)insertRow{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        NSString *error = nil;
        NSArray<NSObject *> *row = JobsWCDBDemoInsert(&error);
        if (row) {
            [self showStatus:@"已插入一条记录" rows:@[row] error:nil];
        } else {
            [self showStatus:@"插入失败" rows:@[] error:error];
        }
    };
}

-(jobsByVoidBlock _Nonnull)queryRows{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        NSString *error = nil;
        NSArray<NSArray<NSObject *> *> *rows = JobsWCDBDemoQuery(&error);
        if (rows) {
            [self showStatus:rows.count ? @"最近查询结果" : @"没有查询到记录" rows:rows error:nil];
        } else {
            [self showStatus:@"查询失败" rows:@[] error:error];
        }
    };
}

-(jobsByVoidBlock _Nonnull)clearRows{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        NSString *error = nil;
        if (JobsWCDBDemoClear(&error)) {
            [self showStatus:@"数据库已清空" rows:@[] error:nil];
        } else {
            [self showStatus:@"清空失败" rows:@[] error:error];
        }
    };
}

@end
