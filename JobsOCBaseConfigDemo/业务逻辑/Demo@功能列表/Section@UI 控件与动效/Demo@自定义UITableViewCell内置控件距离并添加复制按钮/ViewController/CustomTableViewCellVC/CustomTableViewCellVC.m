//
//  CustomTableViewCellVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "CustomTableViewCellVC.h"
#import "../../../../../Commons/App工具类/测试支持/JobsOCCoverageGestureProbe/JobsOCCoverageGestureProbe.h"

static NSString *const JobsTransferInfoCellReuseIdentifier = @"JobsTransferInfoCell";

@interface JobsTransferInfoCell : UITableViewCell

Prop_strong()UILabel *fieldLabel;
Prop_strong()UILabel *valueLabel;
Prop_strong()UIButton *transferCopyButton;
Prop_copy()NSString *transferValue;

-(void)configureWithField:(NSString *)field
                    value:(NSString *)value
                      row:(NSInteger)row;

@end

@implementation JobsTransferInfoCell

-(instancetype)initWithStyle:(UITableViewCellStyle)style
              reuseIdentifier:(NSString *)reuseIdentifier{
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.accessoryType = UITableViewCellAccessoryNone;
        self.byBgColor(JobsSystemBackgroundColor);

        self.fieldLabel = jobsMakeLabel(^(UILabel *label) {
            label.byTextCor(JobsSecondaryLabelColor)
                .byFont([UIFontMetrics.defaultMetrics scaledFontForFont:UIFontWeightRegularSize(13)])
                .byAdjustsFontForContentSizeCategory(YES)
                .byNumberOfLines(0);
        });
        self.valueLabel = jobsMakeLabel(^(UILabel *label) {
            label.byTextCor(JobsLabelColor)
                .byFont([UIFontMetrics.defaultMetrics scaledFontForFont:UIFontWeightMediumSize(16)])
                .byAdjustsFontForContentSizeCategory(YES)
                .byNumberOfLines(0);
        });
        @jobs_weakify(self)
        self.transferCopyButton = UIButton.jobsInit();
        self.transferCopyButton
            .jobsResetBtnTitle(JobsSpace.add(@"复制".jobsTr()).add(JobsSpace))
            .jobsResetBtnTitleFont(UIFontWeightMediumSize(14))
            .jobsResetBtnTitleCor(JobsLabelColor)
            .jobsResetBtnCornerRadiusValue(12);
        self.transferCopyButton
            .onClickBy(^(UIButton *button) {
                @jobs_strongify(self)
                self.transferValue.pasteboard();
            })
            .onLongPressGestureBy(^(id data) {
                JobsOCCoverageLongPressDelivered(data);
            });
        self.transferCopyButton.byBgColor(JobsSecondarySystemBackgroundColor).addOn(self.contentView);
        [self.transferCopyButton setContentHuggingPriority:UILayoutPriorityDefaultHigh
                                           forAxis:UILayoutConstraintAxisHorizontal];
        [self.transferCopyButton setContentCompressionResistancePriority:UILayoutPriorityRequired
                                                        forAxis:UILayoutConstraintAxisHorizontal];
        [self.transferCopyButton mas_makeConstraints:^(MASConstraintMaker *make) {
            make.trailing.equalTo(self.contentView).offset(-16);
            make.centerY.equalTo(self.contentView);
            make.top.greaterThanOrEqualTo(self.contentView).offset(8);
            make.bottom.lessThanOrEqualTo(self.contentView).offset(-8);
            make.width.mas_greaterThanOrEqualTo(56);
            make.height.mas_greaterThanOrEqualTo(44);
        }];

        jobsMakeStackView(^(UIStackView *stackView) {
            stackView.byAxis(UILayoutConstraintAxisVertical)
                .bySpacing(4)
                .byAddArrangedSubview(self.fieldLabel)
                .byAddArrangedSubview(self.valueLabel)
                .addOn(self.contentView)
                .byAdd(^(MASConstraintMaker *make) {
                    make.leading.equalTo(self.contentView).offset(16);
                    make.trailing.equalTo(self.transferCopyButton.mas_leading).offset(-16);
                    make.top.equalTo(self.contentView).offset(14);
                    make.bottom.equalTo(self.contentView).offset(-14);
                });
        });
    }
    return self;
}

-(void)configureWithField:(NSString *)field
                    value:(NSString *)value
                      row:(NSInteger)row{
    self.fieldLabel.byText(field);
    self.valueLabel.byText(value);
    self.transferValue = value;
    self.accessibilityIdentifier = [NSString stringWithFormat:@"jobs.transfer.row.%ld", (long)row];
#if DEBUG
    if (JobsOCCoverageGestureProbeEnabled()) {
        NSString *identifier = [NSString stringWithFormat:@"jobs.coverage.longPress.BaiShaETProjOrderDetailsCVCell.copy.%ld", (long)row];
        JobsOCCoveragePrepareLongPressButton(self.transferCopyButton, identifier);
        return;
    }
#endif
    self.transferCopyButton.accessibilityIdentifier = [NSString stringWithFormat:@"jobs.transfer.copy.%ld", (long)row];
}

@end

@interface CustomTableViewCellVC ()

Prop_strong()NSArray<NSArray<NSString *> *> *transferFields;

@end

@implementation CustomTableViewCellVC

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(CustomTableViewCellVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsLoadView{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super loadView];
        if ([self.requestParams isKindOfClass:UIViewModel.class]) {
            UIViewModel *request = self.requestParams;
            if (request.pushOrPresent != ComingStyle_Unknown) {
                self.byPushOrPresent(request.pushOrPresent);
            }
        }
        self.byViewModel(jobsMakeViewModel(^(UIViewModel *model) {
            model.byBackBtnTitleModelBlock(^(UITextModel *data) {
                data.byText(@"返回".jobsTr());
            })
            .byTextModelBlock(^(UITextModel *data) {
                data.byText(@"自定义表格单元格".jobsTr())
                    .byTextCor(JobsLabelColor)
                    .byFont(UIFontWeightSemiboldSize(17));
            })
            .bySubTextModelBlock(^(UITextModel *data) {
                data.byText(@"转账信息".jobsTr())
                    .byTextCor(JobsSecondaryLabelColor)
                    .byFont(UIFontWeightRegularSize(11));
            })
            .byBgCor(JobsSystemBackgroundColor)
            .byNavBgCor(JobsSystemBackgroundColor);
        }));
    };
}

-(void)viewDidLoad{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(CustomTableViewCellVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLoad];
        self.transferFields = @[
            @[@"存款金额".jobsTr(), @"10,000.00"],
            @[@"存款方式".jobsTr(), @"虛擬幣充值".jobsTr()],
            @[@"訂單編號".jobsTr(), @"YSF2025022302644565964"],
            @[@"轉賬姓名".jobsTr(), @"張三 ".jobsTr()],
            @[@"銀行賬號".jobsTr(), @"6230 5822 0031 5762 430"],
            @[@"轉賬地址".jobsTr(), @"中國平安銀行".jobsTr()]
        ];
        self.byTitle(self.viewModel.textModel.text);
        self.makeNavByAlpha(1);
        self.gk_navTitleViewBy(self.viewModel);
        self.tableView.byShow(self);
    };
}

-(NSInteger)tableView:(UITableView *)tableView
 numberOfRowsInSection:(NSInteger)section{
    return self.transferFields.count;
}

-(UITableViewCell *)tableView:(UITableView *)tableView
       cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    JobsTransferInfoCell *cell = [tableView dequeueReusableCellWithIdentifier:JobsTransferInfoCellReuseIdentifier
                                                                forIndexPath:indexPath];
    NSArray<NSString *> *field = self.transferFields[indexPath.row];
    [cell configureWithField:field[0] value:field[1] row:indexPath.row];
    return cell;
}

@synthesize tableView = _tableView;
-(UITableView *)tableView{
    if (!_tableView) {
        _tableView = jobsMakeTableViewByPlain(^(UITableView *tableView) {
            [tableView registerClass:JobsTransferInfoCell.class
              forCellReuseIdentifier:JobsTransferInfoCellReuseIdentifier];
            tableView.byDataSource(self)
                .byRowHeight(UITableViewAutomaticDimension)
                .byEstimatedRowHeight(70)
                .bySeparatorInset(UIEdgeInsetsMake(0, 16, 0, 16))
                .byBgColor(JobsSystemBackgroundColor)
                .byAccessibilityIdentifier(@"jobs.transfer.table")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom);
                    make.left.right.bottom.equalTo(self.view);
                });
        });
    }
    return _tableView;
}

@end
