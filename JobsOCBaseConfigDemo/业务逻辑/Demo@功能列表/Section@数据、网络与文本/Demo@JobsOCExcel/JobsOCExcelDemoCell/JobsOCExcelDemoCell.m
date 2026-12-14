//
//  JobsOCExcelDemoCell.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月21日，星期二.
//

#import "JobsOCExcelDemoCell.h"

@interface JobsOCExcelDemoCell ()

Prop_strong()UILabel *titleLabel;
Prop_strong()JobsOCExcelView *excelView;

@end

@implementation JobsOCExcelDemoCell

-(instancetype)initWithStyle:(UITableViewCellStyle)style
             reuseIdentifier:(NSString *)reuseIdentifier{
    if (self = [super initWithStyle:style
                    reuseIdentifier:reuseIdentifier]) {
        self.bySelectionStyle(UITableViewCellSelectionStyleNone)
            .byBgColor(JobsClearColor);
        self.contentView.byBgColor(JobsClearColor);
        self.titleLabel.byAlpha(1);
        self.excelView.byAlpha(1);
    };return self;
}

-(instancetype)initWithCoder:(NSCoder *)coder{
    if (self = [super initWithCoder:coder]) {
        self.bySelectionStyle(UITableViewCellSelectionStyleNone);
        self.titleLabel.byAlpha(1);
        self.excelView.byAlpha(1);
    };return self;
}

-(void)prepareForReuse{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCExcelDemoCell.class, @selector(jobsPrepareForReuse)))(self, @selector(jobsPrepareForReuse));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsPrepareForReuse{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super prepareForReuse];
        [self.excelView.byDelegate(nil) setHorizontalContentOffset:0
                                                        animated:NO];
        [self.excelView setVerticalContentOffset:0 animated:NO];
    };
}

-(void)configureWithTitle:(NSString *)title
                  columns:(NSArray<JobsOCExcelColumn *> *)columns
                     rows:(NSArray<JobsOCExcelRow *> *)rows
      freezeThroughColumn:(NSInteger)freezeThroughColumn
         freezeThroughRow:(NSInteger)freezeThroughRow
                 delegate:(id<JobsOCExcelViewDelegate>)delegate{
    self.titleLabel.byText(title);
    [self.excelView.byDelegate(delegate) configureWithColumns:columns
                                                         rows:rows
                                          freezeThroughColumn:freezeThroughColumn
                                             freezeThroughRow:freezeThroughRow
                                                        style:self.excelView.style];
    [self.excelView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(JobsWidth(10));
        make.left.right.equalTo(self.contentView).inset(JobsWidth(16));
        make.bottom.equalTo(self.contentView).inset(JobsWidth(16)).priority(999);
        if (freezeThroughRow != NSNotFound) {
            make.height.mas_equalTo(self.excelView.style.headerHeight + self.excelView.style.rowHeight * 3);
        }
    }];
}

#pragma mark —— lazyLoad
-(UILabel *)titleLabel{
    if (!_titleLabel) {
        _titleLabel = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label.byFont(UIFontWeightSemiboldSize(17))
                .byTextCor(JobsLabelColor)
                .byNumberOfLines(0)
                .addOn(self.contentView)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.contentView).offset(JobsWidth(16));
                    make.left.right.equalTo(self.contentView).inset(JobsWidth(16));
                });
        });
    };return _titleLabel;
}

-(JobsOCExcelView *)excelView{
    if (!_excelView) {
        _excelView = JobsOCExcelView.new
            .byCornerRadius(JobsWidth(12))
            .byClipsToBounds(YES)
            .addOn(self.contentView);
        [JobsThemeCenter.shared bindObject:_excelView
                                      slot:@"JobsOCExcelDemoCell.grid"
                                     apply:^(__kindof JobsOCExcelView *excelView, JobsThemeCenter *center) {
            BOOL dark = center.isDarkMode;
            UIColor *primary = center.resolvedColorForKey(JobsThemeColorKeyTextPrimary);
            UIColor *secondary = center.resolvedColorForKey(JobsThemeColorKeyTextSecondary);
            excelView.style
                .byBodyBackgroundColor(center.resolvedColorForKey(JobsThemeColorKeyBackgroundPrimary))
                .byHeaderBackgroundColor(center.resolvedColorForKey(JobsThemeColorKeyBackgroundSecondary))
                .byFrozenColumnBackgroundColor(dark ? HEXCOLOR(0x242436) : HEXCOLOR(0xECEFFF))
                .byFrozenHeaderBackgroundColor(dark ? HEXCOLOR(0xB6BFFF) : HEXCOLOR(0x3740A9))
                .byFrozenHeaderTextColor(dark ? HEXCOLOR(0x151B52) : JobsWhiteColor)
                .byGridLineColor(dark ? HEXCOLOR(0x5A5A60) : HEXCOLOR(0xAEAEB8))
                .byHeaderTextColor(primary)
                .byPrimaryTextColor(primary)
                .bySecondaryTextColor([secondary colorWithAlphaComponent:1]);
            excelView.jobsReloadData();
        }];
    };return _excelView;
}

@end
