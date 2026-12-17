//
//  JobsMobileDBDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月15日，星期二.
//

#import "JobsMobileDBDemoVC.h"

static NSString *JobsMobileDBText(NSString *key) {
    static NSDictionary *catalog;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        NSURL *url = [NSBundle.mainBundle URLForResource:@"JobsMobileDBDemo" withExtension:@"json"];
        NSData *data = url ? [NSData dataWithContentsOfURL:url] : nil;
        catalog = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:nil] : @{};
    });
    NSString *code = LanMgr.languageCodeByAppLanguage(LanMgr.language) ?: @"en";
    if ([code hasPrefix:@"zh"]) {
        code = [code containsString:@"Hant"] || [code containsString:@"TW"] || [code containsString:@"HK"]
            ? @"zh-Hant" : @"zh-Hans";
    } else {
        code = [code componentsSeparatedByString:@"-"].firstObject;
    }
    return catalog[code][key] ?: catalog[@"en"][key] ?: key;
}

static NSDictionary *JobsMobileDBRun(NSString *action, NSString *account, NSInteger page) {
    NSFileManager *files = NSFileManager.defaultManager;
    NSURL *root = [files URLForDirectory:NSApplicationSupportDirectory
                               inDomain:NSUserDomainMask
                      appropriateForURL:nil
                                 create:YES
                                  error:nil];
    NSURL *directory = [root URLByAppendingPathComponent:@"JobsMobileDBDemo" isDirectory:YES];
    if (!directory || ![files createDirectoryAtURL:directory
                      withIntermediateDirectories:YES
                                       attributes:nil
                                            error:nil]) {
        return @{@"error": @"io"};
    }
    NSDictionary *request = @{@"dir": directory.path, @"account": account, @"action": action, @"page": @(page)};
    return JMDBDemoExecute(request);
}

@interface JobsMobileDBDemoVC () <UITableViewDataSource, UITableViewDelegate> {
    UITableView *_messagesTable;
    NSArray<NSString *> *_actions;
    NSString *_account;
    NSString *_lastAction;
    NSString *_failure;
    NSDictionary *_snapshot;
    double _elapsed;
    BOOL _busy;
}

@end

@implementation JobsMobileDBDemoVC

-(void)dealloc{
    JobsRemoveNotification(self);
}

-(void)viewDidLoad{
    [super viewDidLoad];
    self.makeNavByAlpha(1);
    self.byGKNavTitle(@"JobsMobileDB");
    _account = @"A";
    _actions = @[@"seed", @"send", @"reopen", @"ack", @"rollback", @"bench", @"reset"];
    @jobs_weakify(self)
    _messagesTable = jobsMakeTableViewByInsetGrouped(^(UITableView *table) {
        @jobs_strongify(self)
        [table registerClass:UITableViewCell.class forCellReuseIdentifier:@"JobsMobileDB"];
        table.byDelegate(self)
            .byDataSource(self)
            .byRowHeight(UITableViewAutomaticDimension)
            .byEstimatedRowHeight(54)
            .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
            .byAccessibilityIdentifier(@"jmdb.list")
            .addOn(self.view)
            .byAdd(^(MASConstraintMaker *make) {
                make.top.equalTo(self.gk_navigationBar.mas_bottom);
                make.left.right.equalTo(self.view);
                make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
            });
    });
    [self addNotificationName:语言切换 block:^(id observer, id value) {
        @jobs_strongify(self)
        if (self) {
            self->_messagesTable.byReloadData();
        }
    }];
    [self addNotificationName:JobsThemeDidChangeNotification block:^(id observer, id value) {
        @jobs_strongify(self)
        if (self) {
            self->_messagesTable.byReloadData();
        }
    }];
    [self runAction:@"status" page:0];
}

-(void)runAction:(NSString *)action page:(NSInteger)page{
    if (_busy) {
        return;
    }
    _busy = YES;
    _messagesTable.byReloadData();
    NSString *account = _account;
    @jobs_weakify(self)
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        NSDictionary *result = JobsMobileDBRun(action, account, page);
        dispatch_async(dispatch_get_main_queue(), ^{
            @jobs_strongify(self)
            if (!self) {
                return;
            }
            self->_busy = NO;
            if ([result[@"ok"] boolValue] && [result[@"verified"] boolValue]) {
                if (![action isEqualToString:@"bench"]) {
                    self->_snapshot = result;
                }
                self->_elapsed = [result[@"elapsedMs"] doubleValue];
                self->_lastAction = action;
                self->_failure = nil;
            } else {
                self->_failure = result[@"error"] ?: @"verification";
            }
            self->_messagesTable.byReloadData();
        });
    });
}

-(void)confirmReset{
    @jobs_weakify(self)
    UIAlertController *alert = JobsMakeAlertControllerBy(jobsMakeAlertModel(^(JobsAlertModel *model) {
        model.byAlertControllerTitle([NSString stringWithFormat:@"%@ · %@", JobsMobileDBText(@"reset"), self->_account])
            .byMessage(JobsMobileDBText(@"warning"))
            .byPreferredStyle(UIAlertControllerStyleAlert);
    }));
    alert.add(JobsMakeAlertActionBy(jobsMakeAlertModel(^(JobsAlertModel *model) {
        model.byAlertActionTitle(JobsMobileDBText(@"cancel"))
            .byAlertActionStyle(UIAlertActionStyleCancel);
    }))).add(JobsMakeAlertActionBy(jobsMakeAlertModel(^(JobsAlertModel *model) {
        model.byAlertActionTitle(JobsMobileDBText(@"reset"))
            .byAlertActionStyle(UIAlertActionStyleDestructive)
            .byAlertActionBlock(^(UIAlertAction *action) {
                @jobs_strongify(self)
                [self runAction:@"reset" page:0];
            });
    })));
    self.comingToPresentVC(alert);
}

-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 3;
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    if (section == 0) {
        return 3;
    }
    if (section == 1) {
        return _actions.count;
    }
    NSUInteger count = [_snapshot[@"rows"] count];
    return count ? count + 2 : 1;
}

-(NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section{
    if (section == 0) {
        return @"JobsMobileDB";
    }
    if (section == 1) {
        return JobsMobileDBText(@"steps");
    }
    NSInteger pages = MAX(1, ([_snapshot[@"count"] integerValue] + 49) / 50);
    return [NSString stringWithFormat:@"%@ · %ld / %ld", JobsMobileDBText(@"page"),
                                      (long)[_snapshot[@"page"] integerValue] + 1, (long)pages];
}

-(NSString *)actionAt:(NSIndexPath *)index{
    if (_busy) {
        return nil;
    }
    NSInteger count = [_snapshot[@"count"] integerValue];
    if (index.section == 0) {
        return index.row == 0 ? @"account" : nil;
    }
    if (index.section == 1) {
        NSString *key = _actions[index.row];
        if (([key isEqualToString:@"seed"] && (!_snapshot || count != 0)) ||
            ([key isEqualToString:@"send"] && count != 1000) ||
            ([key isEqualToString:@"ack"] && count != 1001)) {
            return nil;
        }
        return key;
    }
    NSInteger page = [_snapshot[@"page"] integerValue];
    if (index.row == 0 && page > 0) {
        return @"prev";
    }
    if (index.row == 1 && (page + 1) * 50 < count) {
        return @"next";
    }
    return nil;
}

-(NSString *)summary{
    if (_busy) {
        return JobsMobileDBText(@"busy");
    }
    if (_failure) {
        return [NSString stringWithFormat:@"%@ · %@", JobsMobileDBText(@"failed"), JobsMobileDBText(_failure)];
    }
    return [NSString stringWithFormat:@"%@ · %@ · %.2f ms",
                                      JobsMobileDBText(_lastAction), JobsMobileDBText(@"verified"), _elapsed];
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"JobsMobileDB" forIndexPath:indexPath];
    NSString *key = [self actionAt:indexPath];
    NSString *title;
    UIColor *color = key ? UIColor.systemBlueColor : JobsLabelColor;
    if (indexPath.section == 0) {
        if (indexPath.row == 0) {
            NSString *other = [_account isEqualToString:@"A"] ? @"B" : @"A";
            title = [NSString stringWithFormat:@"%@   %@ → %@", JobsMobileDBText(@"account"), _account, other];
        } else if (indexPath.row == 1) {
            title = _snapshot ? [NSString stringWithFormat:@"JobsMobileDB %@ · SQLite %@\n%@ %@ · %@ %@ · %@ %@",
                                           _snapshot[@"version"], _snapshot[@"engine"],
                                           JobsMobileDBText(@"count"), _snapshot[@"count"],
                                           JobsMobileDBText(@"pending"), _snapshot[@"pending"],
                                           JobsMobileDBText(@"sent"), _snapshot[@"sent"]] : JobsMobileDBText(@"status");
        } else {
            title = self.summary;
            color = _failure ? UIColor.systemRedColor : JobsLabelColor;
        }
    } else if (indexPath.section == 1) {
        title = JobsMobileDBText(_actions[indexPath.row]);
        if (!key) {
            color = UIColor.secondaryLabelColor;
        } else if ([key isEqualToString:@"reset"]) {
            color = UIColor.systemRedColor;
        }
    } else if (![_snapshot[@"rows"] count]) {
        title = JobsMobileDBText(@"seed_first");
    } else if (indexPath.row < 2) {
        title = JobsMobileDBText(indexPath.row ? @"next" : @"prev");
        color = key ? UIColor.systemBlueColor : UIColor.secondaryLabelColor;
    } else {
        NSDictionary *row = _snapshot[@"rows"][indexPath.row - 2];
        title = [NSString stringWithFormat:@"%@ · %@", row[@"body"], JobsMobileDBText(row[@"state"])];
    }
    cell.accessibilityTraits = key ? UIAccessibilityTraitButton : UIAccessibilityTraitStaticText;
    cell.byTextLabel(^(UILabel *label) {
        label.byText(title)
            .byTextCor(color)
            .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
            .byAdjustsFontForContentSizeCategory(YES)
            .byNumberOfLines(0);
    }).bySelectionStyle(key ? UITableViewCellSelectionStyleDefault : UITableViewCellSelectionStyleNone)
        .byAccessibilityIdentifier(key ? [@"jmdb." stringByAppendingString:key] : nil);
    return cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSString *key = [self actionAt:indexPath];
    if (!key) {
        return;
    }
    if ([key isEqualToString:@"account"]) {
        _account = [_account isEqualToString:@"A"] ? @"B" : @"A";
        _snapshot = nil;
        [self runAction:@"status" page:0];
    } else if ([key isEqualToString:@"reset"]) {
        [self confirmReset];
    } else if ([key isEqualToString:@"prev"] || [key isEqualToString:@"next"]) {
        NSInteger delta = [key isEqualToString:@"prev"] ? -1 : 1;
        [self runAction:@"page" page:[_snapshot[@"page"] integerValue] + delta];
    } else {
        [self runAction:key page:0];
    }
}

@end
