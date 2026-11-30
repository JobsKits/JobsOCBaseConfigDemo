//
//  JobsOCCrashLogVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月19日，星期日.
//

#import "JobsOCCrashLogVC.h"

static NSString *const JobsCrashSampleDeletionKey = @"jobs.crashLog.deletedSamples";

@interface JobsOCCrashLogVC ()

Prop_strong()UITextView *logTextView;
Prop_strong()JobsOCEditableListView *recordList;
Prop_strong(nullable)NSData *logSnapshot;
Prop_copy(nullable)NSString *recordText;
Prop_assign()BOOL sampleDetail;
Prop_strong()UIButton *copyButton;
Prop_strong()UIButton *refreshButton;

-(jobsByVoidBlock _Nonnull)reloadLog;
-(JobsRetImageByStrBlock _Nonnull)buttonImageBySystemName;

@end

@implementation JobsOCCrashLogVC

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCrashLogVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsLoadView{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super loadView];
        if ([self.requestParams isKindOfClass:UIViewModel.class]) {
            self.byViewModel((UIViewModel *)self.requestParams);
            if (self.viewModel.pushOrPresent != ComingStyle_Unknown) {
                self.byPushOrPresent(self.viewModel.pushOrPresent);
            }
        }
        self.viewModel
            .byBackBtnTitleModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"返回".jobsTr());
            })
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                NSString *title = data.attributedTitle.string;
                if (self.recordText) {
                    title = self.sampleDetail ? @"测试数据".jobsTr() : @"真实日志".jobsTr();
                }
                data.byText(isValue(title) ? title : @"崩溃日志".jobsTr())
                    .byTextCor(JobsLabelColor)
                    .byFont(UIFontWeightRegularSize(16));
            })
            .byBgCor(JobsSystemBackgroundColor)
            .byNavBgCor(JobsSystemBackgroundColor)
            .byNavBgImage(@"".img);
    };
}

-(void)viewDidLoad{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCrashLogVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLoad];
        self.view.byBgColor(JobsSystemBackgroundColor);
        self.byRightBarButtonItems(jobsMakeMutArr(^(__kindof NSMutableArray<UIBarButtonItem *> * _Nullable data) {
            if (self.recordText) {
                data.add(self.copyButton.barBtnItem());
            } else {
                data.add(self.refreshButton.barBtnItem());
            }
        }));
        self.byGKNavItemRightSpace(JobsWidth(8));
        self.makeNavByAlpha(1);
        if (self.recordText) {
            self.logTextView.byText(self.recordText);
        } else {
            [self installEditableLogList];
            self.reloadLog();
        }
    };
}

#pragma mark —— Actions
-(jobsByVoidBlock _Nonnull)reloadLog{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        JobsOCCrashLogCenter *center = (JobsOCCrashLogCenter *)JobsOCCrashLogCenter.jobsSharedManager();
        self.logSnapshot = [NSData dataWithContentsOfFile:center.fileInfo().path];
        NSArray *records = [[self sampleRecords] arrayByAddingObjectsFromArray:[self crashRecordsFromData:self.logSnapshot]];
        [self.recordList reloadItems:records];
    };
}

- (void)installEditableLogList {
    __weak typeof(self) weakSelf = self;
    JobsOCEditableListModel *model = [[JobsOCEditableListModel alloc] init];
    model.byLongPressEnabled(NO)
        .bySwipeEnabled(YES)
        .byHidesToolbarWhenEmpty(YES)
        .bySectionTitle(^NSString *(JobsOCListItem *item) {
            return [item.identifier hasPrefix:@"sample."] ? @"测试数据".jobsTr() : @"真实日志".jobsTr();
        })
        .byLocalize(^NSString *(NSString *text) {
        return text.jobsTr();
    }).bySelection(^(JobsOCListItem *item) {
        [weakSelf openRecord:item];
    }).byDeletion(^BOOL(NSArray<JobsOCListItem *> *items) {
        return [weakSelf deleteRecords:items];
    });
    self.recordList = [[JobsOCEditableListView alloc] initWithModel:model presenter:self];
    [self.view addSubview:self.recordList];
    [self.recordList mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];
}

- (NSArray<JobsOCListItem *> *)sampleRecords {
    NSArray<NSArray<NSString *> *> *samples = @[
        @[@"NSRangeException", @"09:00:00", @"NSRangeException\nreason: Index 3 is outside the range 0..<3.\nstack: sampleArrayAccess()"],
        @[@"NSInvalidArgumentException", @"09:01:00", @"NSInvalidArgumentException\nreason: The sample payload has an unsupported value.\nstack: sampleDecodePayload()"],
        @[@"SIGABRT", @"09:02:00", @"SIGABRT\nreason: The sample raised a fatal assertion.\nstack: sampleTerminate()"],
    ];
    NSArray<NSString *> *deleted = [NSUserDefaults.standardUserDefaults stringArrayForKey:JobsCrashSampleDeletionKey];
    NSMutableArray<JobsOCListItem *> *records = [NSMutableArray arrayWithCapacity:samples.count];
    [samples enumerateObjectsUsingBlock:^(NSArray<NSString *> *sample, NSUInteger index, BOOL *stop) {
        NSString *identifier = [NSString stringWithFormat:@"sample.%lu", (unsigned long)index + 1];
        if (![deleted containsObject:identifier]) {
            [records addObject:[[JobsOCListItem alloc] initWithIdentifier:identifier title:sample[0]
                                                              subtitle:sample[1] payload:sample[2]]];
        }
    }];
    return records;
}

- (NSArray<JobsOCListItem *> *)crashRecordsFromData:(nullable NSData *)data {
    NSMutableArray<JobsOCListItem *> *records = [NSMutableArray array];
    const uint8_t *bytes = data.bytes;
    NSUInteger start = 0;
    NSUInteger exceptionStart = NSNotFound;
    for (NSUInteger index = 0; index < data.length; index++) {
        if (bytes[index] != '\n') {
            continue;
        }
        // Byte-based snapshots keep non-record lines unchanged when deleting rows.
        NSUInteger lineStart = start;
        start = index + 1;
        NSString *line = [[NSString alloc] initWithBytes:bytes + lineStart
                                                 length:index - lineStart
                                               encoding:NSUTF8StringEncoding];
        if ([line hasPrefix:@"[PREVIOUS_SIGNAL] signal="]) {
            JobsOCListItem *item = [self itemFromData:data range:NSMakeRange(lineStart, start - lineStart)];
            if (item) {
                [records addObject:item];
            }
        } else if ([line hasPrefix:@"========"] && [line containsString:@"Uncaught NSException"]) {
            exceptionStart = lineStart;
        } else if (exceptionStart != NSNotFound && [line hasPrefix:@"========"]) {
            JobsOCListItem *item = [self itemFromData:data range:NSMakeRange(exceptionStart, start - exceptionStart)];
            if (item) {
                [records addObject:item];
            }
            exceptionStart = NSNotFound;
        }
    }
    return records.reverseObjectEnumerator.allObjects;
}

- (JobsOCListItem *)itemFromData:(NSData *)data range:(NSRange)range {
    NSData *raw = [data subdataWithRange:range];
    NSString *record = [[NSString alloc] initWithData:raw encoding:NSUTF8StringEncoding];
    if (!record) {
        return nil;
    }
    NSString *title = @"NSException";
    NSString *subtitle = nil;
    if ([record hasPrefix:@"[PREVIOUS_SIGNAL]"]) {
        title = [record componentsSeparatedByString:@" "][1];
        NSRange importedAt = [record rangeOfString:@"importedAt="];
        if (importedAt.location != NSNotFound) {
            subtitle = [[record substringFromIndex:importedAt.location]
                stringByTrimmingCharactersInSet:NSCharacterSet.newlineCharacterSet];
        }
    } else {
        for (NSString *line in [record componentsSeparatedByString:@"\n"]) {
            if ([line hasPrefix:@"name: "]) {
                title = [line substringFromIndex:6];
            } else if ([line hasPrefix:@"time: "]) {
                subtitle = [line substringFromIndex:6];
            }
        }
    }
    NSString *identifier = [NSString stringWithFormat:@"%lu-%lu-%lu", (unsigned long)range.location,
        (unsigned long)range.length, (unsigned long)raw.hash];
    return [[JobsOCListItem alloc] initWithIdentifier:identifier title:title subtitle:subtitle
                                             payload:[NSValue valueWithRange:range]];
}

- (void)openRecord:(JobsOCListItem *)item {
    BOOL sample = [item.identifier hasPrefix:@"sample."];
    NSString *record;
    if (sample) {
        record = item.payload;
    } else {
        NSRange range = [item.payload rangeValue];
        if (!range.length || range.location >= self.logSnapshot.length ||
            range.length > self.logSnapshot.length - range.location) {
            self.reloadLog();
            return;
        }
        record = [[NSString alloc] initWithData:[self.logSnapshot subdataWithRange:range]
                                     encoding:NSUTF8StringEncoding];
    }
    JobsOCCrashLogVC *detail = [[JobsOCCrashLogVC alloc] init];
    detail.recordText = record;
    detail.sampleDetail = sample;
    detail.hidesBottomBarWhenPushed = YES;
    detail.byPushOrPresent(ComingStyle_PUSH);
    [self.navigationController pushViewController:detail animated:YES];
}

- (BOOL)deleteRecords:(NSArray<JobsOCListItem *> *)items {
    NSMutableArray<NSValue *> *ranges = [NSMutableArray arrayWithCapacity:items.count];
    NSMutableSet<NSString *> *sampleIDs = [NSMutableSet set];
    for (JobsOCListItem *item in items) {
        if ([item.identifier hasPrefix:@"sample."]) {
            [sampleIDs addObject:item.identifier];
        } else {
            [ranges addObject:item.payload];
        }
    }
    JobsOCCrashLogCenter *center = (JobsOCCrashLogCenter *)JobsOCCrashLogCenter.jobsSharedManager();
    BOOL success = !ranges.count || (self.logSnapshot && [center removeRecordsAtRanges:ranges fromSnapshot:self.logSnapshot]);
    if (success && sampleIDs.count) {
        NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
        [sampleIDs addObjectsFromArray:[defaults stringArrayForKey:JobsCrashSampleDeletionKey] ?: @[]];
        [defaults setObject:sampleIDs.allObjects forKey:JobsCrashSampleDeletionKey];
    }
    if (!success) {
        toastBy(@"日志清理失败❌".jobsTr());
    }
    dispatch_async(dispatch_get_main_queue(), ^{
        self.reloadLog();
    });
    return success;
}

-(JobsRetImageByStrBlock _Nonnull)buttonImageBySystemName{
    @jobs_weakify(self)
    return ^UIImage *_Nullable(NSString * systemName){
        @jobs_strongify(self)
        if (!self) return nil;
        if (@available(iOS 13.0, *)) return systemName.sys_img;
        return nil;
    };
}

#pragma mark —— lazyLoad
-(UITextView *)logTextView{
    if (!_logTextView) {
        _logTextView = jobsMakeTextView(^(__kindof UITextView * _Nullable textView) {
            textView.accessibilityIdentifier = @"jobs.crashLog.detail";
            textView
                .byFont(UIFontSystemFontOfSize(14))
                .byTextCor(JobsLabelColor)
                .byEditable(NO)
                .bySelectable(YES)
                .byTextContainerInset(UIEdgeInsetsMake(JobsWidth(8),
                                                       JobsWidth(8),
                                                       JobsWidth(8),
                                                       JobsWidth(8)))
                .byAlwaysBounceVertical(YES)
                .byBgColor(JobsSecondarySystemBackgroundColor)
                .byCornerRadius(JobsWidth(10))
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(JobsWidth(10));
                    make.left.equalTo(self.view).offset(JobsWidth(12));
                    make.right.equalTo(self.view).offset(-JobsWidth(12));
                    make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-JobsWidth(12));
                });
        });
    };return _logTextView;
}

-(UIButton *)copyButton{
    if (!_copyButton) {
        @jobs_weakify(self)
        UIImage *image = self.buttonImageBySystemName(@"doc.on.doc.fill");
        _copyButton = jobsMakeButton(^(__kindof UIButton * _Nullable button) {
            button
                .jobsResetBtnImage(image)
                .jobsResetBtnTitle(image ? @"" : @"复制".jobsTr())
                .jobsResetBtnTitleCor(JobsLabelColor)
                .jobsResetBtnTitleFont(UIFontWeightRegularSize(12))
                .jobsResetBtnBgCor(JobsClearColor)
                .onClickBy(^(__unused UIButton *x) {
                    @jobs_strongify(self)
                    jobsMakePasteboard(^(__kindof UIPasteboard * _Nullable pasteboard) {
                        pasteboard.byString(self.logTextView.text);
                    });
                    toastBy(@"复制日志成功✅".jobsTr());
                })
                .byTintColor(JobsLabelColor)
                .byFrame(CGRectMake(0, 0, JobsWidth(32), JobsWidth(32)));
        });
    };return _copyButton;
}

-(UIButton *)refreshButton{
    if (!_refreshButton) {
        @jobs_weakify(self)
        UIImage *image = self.buttonImageBySystemName(@"arrow.clockwise");
        _refreshButton = jobsMakeButton(^(__kindof UIButton * _Nullable button) {
            button
                .jobsResetBtnImage(image)
                .jobsResetBtnTitle(image ? @"" : @"刷新".jobsTr())
                .jobsResetBtnTitleCor(JobsLabelColor)
                .jobsResetBtnTitleFont(UIFontWeightRegularSize(12))
                .jobsResetBtnBgCor(JobsClearColor)
                .onClickBy(^(__unused UIButton *x) {
                    @jobs_strongify(self)
                    self.reloadLog();
                })
                .byTintColor(JobsLabelColor)
                .byFrame(CGRectMake(0, 0, JobsWidth(32), JobsWidth(32)));
        });
    };return _refreshButton;
}

@end
