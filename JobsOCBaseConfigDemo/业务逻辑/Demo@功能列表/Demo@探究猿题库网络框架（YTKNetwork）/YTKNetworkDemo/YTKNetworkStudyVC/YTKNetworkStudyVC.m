//
//  YTKNetworkStudyVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "YTKNetworkStudyVC.h"
#import "NSObject+MyAppTools.h"

static const JobsYTKDemoVerb JobsYTKStudyVerbs[] = {
    JobsYTKDemoVerbGET, JobsYTKDemoVerbPOST, JobsYTKDemoVerbPUT,
    JobsYTKDemoVerbDELETE, JobsYTKDemoVerbPATCH, JobsYTKDemoVerbHEAD,
    JobsYTKDemoVerbOPTIONS, JobsYTKDemoVerbCONNECT, JobsYTKDemoVerbTRACE
};

@interface JobsYTKVerbDemoVC : BaseViewController

-(instancetype)initWithVerb:(JobsYTKDemoVerb)verb;

@end

@interface JobsYTKVerbDemoVC ()

Prop_assign()JobsYTKDemoVerb verb;
Prop_strong()UIScrollView *contentScrollView;
Prop_strong()UIStackView *form;
Prop_strong()UILabel *endpointLabel;
Prop_strong()UIButton *relayButton;
Prop_strong()UIButton *parallelButton;
Prop_strong()UILabel *statusLabel;
Prop_strong()UITextView *outputTextView;
Prop_strong(nullable)JobsYTKDemoRun *activeRun;
Prop_assign()BOOL requesting;
Prop_assign()NSUInteger requestGeneration;

-(jobsByBOOLBlock _Nonnull)executeParallel;
-(jobsByVoidBlock _Nonnull)cancelRequest;

@end

@implementation JobsYTKVerbDemoVC

-(instancetype)initWithVerb:(JobsYTKDemoVerb)verb{
    if (self = [super initWithNibName:nil bundle:nil]) {
        _verb = verb;
    }
    return self;
}

-(void)viewDidLoad{
    [super viewDidLoad];
    self.view.byBgColor(JobsSystemBackgroundColor);
    self.viewModel.textModel.byText(JobsYTKDemoVerbName(self.verb));
    self.makeNavByAlpha(1);
    self.form.byAddArrangedSubview(self.endpointLabel)
        .byAddArrangedSubview(self.relayButton)
        .byAddArrangedSubview(self.parallelButton)
        .byAddArrangedSubview(self.statusLabel)
        .byAddArrangedSubview(self.outputTextView);
    [self.relayButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_greaterThanOrEqualTo(48);
    }];
    [self.parallelButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_greaterThanOrEqualTo(48);
    }];
    [self.outputTextView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(320);
    }];
}

-(void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
    if (self.isMovingFromParentViewController || self.isBeingDismissed || self.navigationController.isBeingDismissed) {
        self.cancelRequest();
    }
}

-(jobsByVoidBlock _Nonnull)cancelRequest{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || !self.requesting) return;
        self.requestGeneration += 1;
        JobsYTKDemoRun *run = self.activeRun;
        self.activeRun = nil;
        if (run) run.cancel();
        self.setBusy(NO);
        self.statusLabel.byText(@"请求已取消".jobsTr());
    };
}

-(jobsByBOOLBlock _Nonnull)setBusy{
    @jobs_weakify(self)
    return ^(BOOL busy){
        @jobs_strongify(self)
        if (!self) return;
        self.requesting = busy;
        self.relayButton.byEnabled(!busy);
        self.parallelButton.byEnabled(!busy);
        if (busy) {
            self.showLoadingIndicatorBy(self.view);
        } else {
            self.hideLoadingIndicator();
        }
    };
}

-(jobsByBOOLBlock _Nonnull)executeParallel{
    @jobs_weakify(self)
    return ^(BOOL parallel){
        @jobs_strongify(self)
        if (!self || self.requesting) return;
        self.setBusy(YES);
        NSUInteger generation = ++self->_requestGeneration;
        NSString *flow = parallel ? @"并发请求".jobsTr() : @"链式请求".jobsTr();
        self.statusLabel.byText([NSString stringWithFormat:@"%@ · %@", flow, @"请求中".jobsTr()]);
        self.outputTextView.byText(@"");
        void (^completion)(NSArray<NSDictionary<NSString *, id> *> *, NSError *) =
        ^(NSArray<NSDictionary<NSString *, id> *> *results, NSError *error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                @jobs_strongify(self)
                if (!self || self.requestGeneration != generation) return;
                self.activeRun = nil;
                self.setBusy(NO);
                NSData *json = [NSJSONSerialization dataWithJSONObject:results ?: @[]
                                                               options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys
                                                                 error:NULL];
                NSString *details = json ? [[NSString alloc] initWithData:json encoding:NSUTF8StringEncoding] : @"";
                self.statusLabel.byText(error ? @"请求失败".jobsTr() : @"请求完成".jobsTr());
                self.outputTextView.byText(error ? [NSString stringWithFormat:@"%@\n\n%@", error.localizedDescription, details ?: @""] : details);
                [self.outputTextView setContentOffset:CGPointZero animated:NO];
            });
        };
        self.activeRun = parallel
            ? [JobsYTKDemoService runParallelForVerb:self.verb completion:completion]
            : [JobsYTKDemoService runRelayForVerb:self.verb completion:completion];
    };
}

-(UIScrollView *)contentScrollView{
    if (!_contentScrollView) {
        _contentScrollView = jobsMakeScrollView(^(UIScrollView *scrollView) {
            scrollView.byAlwaysBounceVertical(YES)
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom);
                    make.left.right.equalTo(self.view);
                    make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
                });
        });
    }
    return _contentScrollView;
}

-(UIStackView *)form{
    if (!_form) {
        _form = jobsMakeStackView(^(UIStackView *stack) {
            stack.byAxis(UILayoutConstraintAxisVertical)
                .bySpacing(12)
                .addOn(self.contentScrollView)
                .byAdd(^(MASConstraintMaker *make) {
                    make.edges.equalTo(self.contentScrollView).insets(UIEdgeInsetsMake(16, 16, 24, 16));
                    make.width.equalTo(self.contentScrollView).offset(-32);
                });
        });
    }
    return _form;
}

-(UILabel *)endpointLabel{
    if (!_endpointLabel) {
        _endpointLabel = jobsMakeLabel(^(UILabel *label) {
            label.byText(JobsYTKDemoEndpointDescription(self.verb))
                .byTextCor(JobsSecondaryLabelColor)
                .byFont(UIFontWeightRegularSize(14))
                .byNumberOfLines(0);
        });
    }
    return _endpointLabel;
}

-(UIButton *)relayButton{
    if (!_relayButton) {
        @jobs_weakify(self)
        _relayButton = self.makeRequestButton(@"链式请求".jobsTr());
        _relayButton.onClickBy(^(UIButton *button) {
            @jobs_strongify(self)
            if (self) self.executeParallel(NO);
        }).byAccessibilityIdentifier(@"jobs.ytk.relay");
    }
    return _relayButton;
}

-(UIButton *)parallelButton{
    if (!_parallelButton) {
        @jobs_weakify(self)
        _parallelButton = self.makeRequestButton(@"并发请求".jobsTr());
        _parallelButton.onClickBy(^(UIButton *button) {
            @jobs_strongify(self)
            if (self) self.executeParallel(YES);
        }).byAccessibilityIdentifier(@"jobs.ytk.parallel");
    }
    return _parallelButton;
}

-(JobsRetBtnByStringBlock _Nonnull)makeRequestButton{
    return ^UIButton *(NSString *title){
        return jobsMakeButton(^(UIButton *button) {
            button.jobsResetBtnTitle(title)
                .jobsResetBtnTitleFont(UIFontWeightSemiboldSize(16))
                .jobsResetBtnTitleCor(JobsLabelColor)
                .jobsResetBtnBgCor(JobsSecondarySystemBackgroundColor);
            button.layer.byCornerRadius(10);
        });
    };
}

-(UILabel *)statusLabel{
    if (!_statusLabel) {
        _statusLabel = jobsMakeLabel(^(UILabel *label) {
            label.byText(@"暂无数据".jobsTr())
                .byTextCor(JobsLabelColor)
                .byFont(UIFontWeightSemiboldSize(15))
                .byNumberOfLines(0)
                .byAccessibilityIdentifier(@"jobs.ytk.status");
        });
    }
    return _statusLabel;
}

-(UITextView *)outputTextView{
    if (!_outputTextView) {
        _outputTextView = jobsMakeTextView(^(UITextView *textView) {
            textView.byEditable(NO)
                .bySelectable(YES)
                .byTextCor(JobsLabelColor)
                .byFont([UIFont monospacedSystemFontOfSize:12 weight:UIFontWeightRegular])
                .byTextContainerInset(UIEdgeInsetsMake(10, 10, 10, 10))
                .byBgColor(JobsSecondarySystemBackgroundColor)
                .byAccessibilityIdentifier(@"jobs.ytk.result");
            textView.layer.byCornerRadius(10);
        });
    }
    return _outputTextView;
}

@end

@interface YTKNetworkStudyVC () <UITableViewDataSource, UITableViewDelegate>

Prop_strong()UITableView *methodTableView;

@end

@implementation YTKNetworkStudyVC

-(void)viewDidLoad{
    [super viewDidLoad];
    self.view.byBgColor(JobsSystemBackgroundColor);
    self.viewModel.textModel.byText(@"YTKNetwork");
    self.makeNavByAlpha(1);
    (void)self.methodTableView;
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return sizeof(JobsYTKStudyVerbs) / sizeof(JobsYTKStudyVerbs[0]);
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"JobsYTKMethod" forIndexPath:indexPath];
    NSString *method = JobsYTKDemoVerbName(JobsYTKStudyVerbs[indexPath.row]);
    return cell.byTextLabel(^(UILabel *label) {
        label.byText(method).byFont(UIFontWeightSemiboldSize(16)).byTextCor(JobsLabelColor);
    })
        .byAccessoryType(UITableViewCellAccessoryDisclosureIndicator)
        .byBgColor(JobsSecondarySystemBackgroundColor)
        .byAccessibilityIdentifier([@"jobs.ytk.open." stringByAppendingString:method]);
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    JobsYTKVerbDemoVC *controller = [JobsYTKVerbDemoVC.alloc initWithVerb:JobsYTKStudyVerbs[indexPath.row]];
    [self.navigationController pushViewController:controller animated:YES];
}

-(UITableView *)methodTableView{
    if (!_methodTableView) {
        _methodTableView = jobsMakeTableViewByPlain(^(UITableView *tableView) {
            [tableView registerClass:UITableViewCell.class forCellReuseIdentifier:@"JobsYTKMethod"];
            tableView.byDataSource(self)
                .byDelegate(self)
                .byRowHeight(64)
                .bySeparatorColor(JobsSeparatorColor)
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .byBgColor(JobsSystemBackgroundColor)
                .byAccessibilityIdentifier(@"jobs.ytk.methods")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom);
                    make.left.right.equalTo(self.view);
                    make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
                });
        });
    }
    return _methodTableView;
}

@end
