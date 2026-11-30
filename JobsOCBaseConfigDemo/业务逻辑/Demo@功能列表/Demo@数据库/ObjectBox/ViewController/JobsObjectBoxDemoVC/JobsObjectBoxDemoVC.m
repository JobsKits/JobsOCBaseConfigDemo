//
//  JobsObjectBoxDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

#import "JobsObjectBoxDemoVC.h"

static NSString * const JobsObjectBoxRecordCell = @"JobsObjectBoxRecordCell";

typedef NS_ENUM(NSUInteger, JobsObjectBoxAction) {
    JobsObjectBoxActionInsert,
    JobsObjectBoxActionUpdate,
    JobsObjectBoxActionDelete,
    JobsObjectBoxActionQuery,
    JobsObjectBoxActionReset,
};

@interface JobsObjectBoxDemoVC () <UITableViewDataSource, UITableViewDelegate> {
    UITextField *_nameField;
    UITextField *_ageField;
    NSArray<UIButton *> *_buttons;
    UITableView *_recordsTable;
    UILabel *_emptyLabel;
    NSArray<JobsObjectBoxDemoRecord *> *_records;
    uint64_t _selectedID;
}

-(jobsByVoidBlock _Nonnull)buildInterface;
-(jobsByVoidBlock _Nonnull)refreshPresentation;
-(jobsByVoidBlock _Nonnull)loadRecords;
-(jobsByVoidBlock _Nonnull)resetSelection;
-(jobsByNSUIntegerBlock _Nonnull)performAction;

@end

static UIStackView *JobsObjectBoxButtonRow(NSArray<UIButton *> *buttons) {
    return jobsMakeStackView(^(UIStackView *stack) {
        stack.byAxis(UILayoutConstraintAxisHorizontal)
            .byDistribution(UIStackViewDistributionFillEqually)
            .bySpacing(8);
        for (UIButton *button in buttons) {
            [stack addArrangedSubview:button];
        }
    });
}

@implementation JobsObjectBoxDemoVC

-(void)dealloc{
    JobsRemoveNotification(self);
}

-(void)viewDidLoad{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsObjectBoxDemoVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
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
        self->_records = @[];
        self.makeNavByAlpha(1);
        self.byGKNavTitle(@"ObjectBox");
        self.buildInterface();
        self.refreshPresentation();
        self.loadRecords();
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
        self->_nameField = jobsMakeTextField(^(UITextField *field) {
            field.byBorderStyle(UITextBorderStyleRoundedRect)
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
                .byAdjustsFontForContentSizeCategory(YES)
                .byClearButtonMode(UITextFieldViewModeWhileEditing)
                .byAccessibilityIdentifier(@"jobs.database.objectbox.name");
        });
        self->_ageField = jobsMakeTextField(^(UITextField *field) {
            field.byBorderStyle(UITextBorderStyleRoundedRect)
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
                .byAdjustsFontForContentSizeCategory(YES)
                .byKeyboardType(UIKeyboardTypeNumberPad)
                .byClearButtonMode(UITextFieldViewModeWhileEditing)
                .byAccessibilityIdentifier(@"jobs.database.objectbox.age");
        });
        NSArray<NSString *> *identifiers = @[@"insert", @"update", @"delete", @"query", @"reset"];
        NSMutableArray<UIButton *> *buttons = NSMutableArray.array;
        for (NSUInteger index = 0; index < identifiers.count; index++) {
            UIButton *button = jobsMakeButton(^(UIButton *target) {
                target.jobsResetBtnTitleFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
                    .jobsResetBtnCornerRadiusValue(10)
                    .jobsUpdateButtonConfigurationBy(^(UIButtonConfiguration *configuration) {
                        configuration.byContentInsets(NSDirectionalEdgeInsetsMake(8, 6, 8, 6))
                            .byTitleLineBreakMode(NSLineBreakByWordWrapping);
                    })
                    .onClickBy(^(UIButton *sender) {
                        @jobs_strongify(self)
                        if (self) {
                            self.performAction(index);
                        }
                    })
                    .byAccessibilityIdentifier([@"jobs.database.objectbox." stringByAppendingString:identifiers[index]])
                    .byAdd(^(MASConstraintMaker *make) {
                        make.height.mas_greaterThanOrEqualTo(44);
                    });
            });
            [buttons addObject:button];
        }
        self->_buttons = buttons.copy;

        UIStackView *controls = jobsMakeStackView(^(UIStackView *stack) {
            stack.byAxis(UILayoutConstraintAxisVertical)
                .bySpacing(8)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(12);
                    make.left.equalTo(self.view.mas_safeAreaLayoutGuideLeft).offset(16);
                    make.right.equalTo(self.view.mas_safeAreaLayoutGuideRight).offset(-16);
                });
            [stack addArrangedSubview:self->_nameField];
            [stack addArrangedSubview:self->_ageField];
            [stack addArrangedSubview:JobsObjectBoxButtonRow(@[buttons[0], buttons[1]])];
            [stack addArrangedSubview:JobsObjectBoxButtonRow(@[buttons[2], buttons[3]])];
            [stack addArrangedSubview:buttons[4]];
        });
        self->_nameField.byAdd(^(MASConstraintMaker *make) {
            make.height.mas_greaterThanOrEqualTo(44);
        });
        self->_ageField.byAdd(^(MASConstraintMaker *make) {
            make.height.mas_greaterThanOrEqualTo(44);
        });

        self->_recordsTable = jobsMakeTableViewByPlain(^(UITableView *table) {
            [table registerClass:UITableViewCell.class forCellReuseIdentifier:JobsObjectBoxRecordCell];
            table.byDataSource(self)
                .byDelegate(self)
                .byRowHeight(UITableViewAutomaticDimension)
                .byEstimatedRowHeight(56)
                .byKeyboardDismissMode(UIScrollViewKeyboardDismissModeOnDrag)
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .byAccessibilityIdentifier(@"jobs.database.objectbox.records")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(controls.mas_bottom).offset(12);
                    make.left.right.equalTo(controls);
                    make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
                });
        });
        self->_emptyLabel = jobsMakeLabel(^(UILabel *label) {
            label.byFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
                .byAdjustsFontForContentSizeCategory(YES)
                .byNumberOfLines(0)
                .byTextAlignment(NSTextAlignmentCenter)
                .byAccessibilityIdentifier(@"jobs.database.objectbox.empty")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(controls.mas_bottom).offset(24);
                    make.left.right.equalTo(controls);
                });
        });
    };
}

-(jobsByVoidBlock _Nonnull)refreshPresentation{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        self.view.byBgColor(JobsSystemBackgroundColor);
        self->_nameField.byPlaceholder(@"姓名".jobsTr())
            .byPlaceholderColor(JobsSecondaryLabelColor)
            .byTextCor(JobsLabelColor)
            .byBgColor(JobsSecondarySystemBackgroundColor);
        self->_ageField.byPlaceholder(@"年龄".jobsTr())
            .byPlaceholderColor(JobsSecondaryLabelColor)
            .byTextCor(JobsLabelColor)
            .byBgColor(JobsSecondarySystemBackgroundColor);
        NSArray<NSString *> *titleKeys = @[@"新增", @"编辑", @"删除", @"刷新", @"重置"];
        [self->_buttons enumerateObjectsUsingBlock:^(UIButton *button, NSUInteger index, BOOL *stop) {
            BOOL enabled = self->_selectedID != 0 || (index != JobsObjectBoxActionUpdate && index != JobsObjectBoxActionDelete);
            button.jobsResetBtnTitle(titleKeys[index].jobsTr())
                .jobsResetBtnTitleCor(enabled ? JobsLabelColor : JobsSecondaryLabelColor)
                .jobsResetBtnBgCor(JobsSecondarySystemBackgroundColor)
                .byEnabled(enabled);
        }];
        self->_emptyLabel.byText(@"暂无数据".jobsTr())
            .byTextCor(JobsSecondaryLabelColor)
            .byHidden(self->_records.count > 0);
        self->_recordsTable.bySeparatorColor(JobsSeparatorColor)
            .bySeparatorStyle(self->_records.count ? UITableViewCellSeparatorStyleSingleLine : UITableViewCellSeparatorStyleNone)
            .byBgColor(JobsSystemBackgroundColor);
        [self->_recordsTable reloadData];
    };
}

static void JobsObjectBoxShowFailure(NSString *titleKey, NSError *error) {
    NSString *title = titleKey.jobsTr();
    NSString *text = error.localizedDescription.length ?
        [NSString stringWithFormat:@"%@\n%@", title, error.localizedDescription] : title;
    text.toast();
}

-(jobsByVoidBlock _Nonnull)loadRecords{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        NSError *error = nil;
        JobsObjectBoxDemoStore *store = [JobsObjectBoxDemoStore sharedStoreWithError:&error];
        NSArray<JobsObjectBoxDemoRecord *> *records = [store allRecordsWithError:&error];
        if (!records) {
            JobsObjectBoxShowFailure(@"查询失败", error);
            return;
        }
        self->_records = records;
        self.refreshPresentation();
    };
}

-(jobsByVoidBlock _Nonnull)resetSelection{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        self->_selectedID = 0;
        self->_nameField.byText(nil);
        self->_ageField.byText(nil);
    };
}

-(jobsByNSUIntegerBlock _Nonnull)performAction{
    @jobs_weakify(self)
    return ^(NSUInteger action) {
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        [self.view endEditing:YES];
        if (action == JobsObjectBoxActionReset) {
            self.resetSelection();
            self.refreshPresentation();
            return;
        }
        if (action == JobsObjectBoxActionQuery) {
            self.loadRecords();
            return;
        }
        NSError *error = nil;
        JobsObjectBoxDemoStore *store = [JobsObjectBoxDemoStore sharedStoreWithError:&error];
        if (!store) {
            JobsObjectBoxShowFailure(@"数据库尚未就绪。", error);
            return;
        }
        if (action == JobsObjectBoxActionDelete) {
            if (![store deleteRecordID:self->_selectedID error:&error]) {
                JobsObjectBoxShowFailure(@"删除失败", error);
                return;
            }
        } else {
            NSCharacterSet *whitespace = NSCharacterSet.whitespaceAndNewlineCharacterSet;
            NSString *name = [self->_nameField.text stringByTrimmingCharactersInSet:whitespace];
            if (!name.length) {
                @"姓名不能为空".jobsTr().toast();
                return;
            }
            NSString *ageText = [self->_ageField.text stringByTrimmingCharactersInSet:whitespace] ?: @"";
            NSScanner *scanner = [NSScanner scannerWithString:ageText];
            NSInteger age = 0;
            if (![scanner scanInteger:&age] || !scanner.isAtEnd || age < 0 || age > INT32_MAX) {
                @"年龄不合法".jobsTr().toast();
                return;
            }
            BOOL saved = action == JobsObjectBoxActionInsert ?
                [store insertName:name age:(int32_t)age error:&error] :
                [store updateRecordID:self->_selectedID name:name age:(int32_t)age error:&error];
            if (!saved) {
                JobsObjectBoxShowFailure(@"保存失败", error);
                return;
            }
        }
        self.resetSelection();
        self.refreshPresentation();
        self.loadRecords();
    };
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return _records.count;
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    JobsObjectBoxDemoRecord *record = _records[indexPath.row];
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:JobsObjectBoxRecordCell forIndexPath:indexPath];
    UIListContentConfiguration *content = UIListContentConfiguration.subtitleCellConfiguration;
    content.text = record.name;
    content.secondaryText = [NSString stringWithFormat:@"%@: %d · ID: %llu", @"年龄".jobsTr(), record.age, (unsigned long long)record.recordID];
    content.textProperties.color = JobsLabelColor;
    content.secondaryTextProperties.color = JobsSecondaryLabelColor;
    return cell.byContentConfiguration(content)
        .byAccessoryType(record.recordID == _selectedID ? UITableViewCellAccessoryCheckmark : UITableViewCellAccessoryNone)
        .byBgColor(JobsSystemBackgroundColor);
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    JobsObjectBoxDemoRecord *record = _records[indexPath.row];
    _selectedID = record.recordID;
    _nameField.byText(record.name);
    _ageField.byText([NSString stringWithFormat:@"%d", record.age]);
    self.refreshPresentation();
}

@end
