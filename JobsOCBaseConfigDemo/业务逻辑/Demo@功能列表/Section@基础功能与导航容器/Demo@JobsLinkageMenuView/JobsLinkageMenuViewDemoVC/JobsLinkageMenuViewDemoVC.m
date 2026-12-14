//
//  JobsLinkageMenuViewDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年6月27日，星期六.
//

#import "JobsLinkageMenuViewDemoVC.h"

static UIColor *JobsLinkageAccentColor(void) {
    return JobsThemeCenter.shared.isDarkMode ? HEXCOLOR(0xFFC58E) : HEXCOLOR(0x853C00);
}

static UIColor *JobsLinkageSelectionColor(void) {
    return JobsThemeCenter.shared.isDarkMode ? HEXCOLOR(0x482D1B) : HEXCOLOR(0xFFF1DF);
}

@interface JobsLinkageMenuDemoContentView : UIView

-(instancetype)initWithSectionTitle:(NSString *)sectionTitle
                          menuTitle:(NSString *)menuTitle;

@end

@implementation JobsLinkageMenuDemoContentView{

    NSString *_sectionTitle;
    NSString *_menuTitle;
}

-(instancetype)initWithSectionTitle:(NSString *)sectionTitle
                          menuTitle:(NSString *)menuTitle{
    if ((self = [super initWithFrame:CGRectZero])) {
        _sectionTitle = sectionTitle;
        _menuTitle = menuTitle;
        self.byBgColor(JobsSecondarySystemBackgroundColor);
        UIScrollView *scrollView = jobsMakeScrollView(^(__kindof UIScrollView *scroll) {
            scroll.byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .addOn(self);
        });
        [scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];
        UIStackView *stack = jobsMakeStackView(^(UIStackView *cards) {
            cards.byAxis(UILayoutConstraintAxisVertical)
                .bySpacing(10)
                .addOn(scrollView);
        });
        [stack mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(scrollView).insets(UIEdgeInsetsMake(12, 12, 12, 12));
            make.width.equalTo(scrollView.mas_width).offset(-24);
        }];
        for (NSInteger index = 0; index < 5; index++) {
            stack.byAddArrangedSubview(self.cardAtIndex(index));
        }
    }
    return self;
}

-(JobsRetViewByNSIntegerBlock _Nonnull)cardAtIndex{
    @jobs_weakify(self)
    return ^UIView *(NSInteger index){
        @jobs_strongify(self)
        if (!self) return nil;
        BOOL dark = JobsThemeCenter.shared.isDarkMode;
        UIView *card = jobsMakeView(^(__kindof UIView *view) {
            view.byBgColor(dark ? HEXCOLOR(0x302639) : HEXCOLOR(0xF4ECFA))
                .byLayer(^(__kindof CALayer *layer) {
                    layer.byCornerRadius(16);
                });
        });
        UILabel *iconLabel = jobsMakeLabel(^(__kindof UILabel *label) {
            label.byText(@"✉")
                .byTextCor(JobsLinkageAccentColor())
                .byFont(UIFontBoldSystemFontOfSize(20))
                .byTextAlignment(NSTextAlignmentCenter)
                .byBgColor(JobsLinkageSelectionColor())
                .byLayer(^(__kindof CALayer *layer) {
                    layer.byCornerRadius(9)
                        .byMasksToBounds(YES);
                })
                .addOn(card);
        });
        UILabel *titleLabel = jobsMakeLabel(^(__kindof UILabel *label) {
            label.byText([NSString stringWithFormat:@"%@ - %@ %@ %ld", self->_sectionTitle, self->_menuTitle,
                          @"活动".jobsTr(), (long)index + 1])
                .byTextCor(JobsLabelColor)
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleHeadline])
                .byAdjustsFontForContentSizeCategory(YES)
                .byNumberOfLines(0)
                .byLineBreakMode(NSLineBreakByWordWrapping);
        });
        UILabel *subtitleLabel = jobsMakeLabel(^(__kindof UILabel *label) {
            label.byText(@"神秘彩金等你来拿".jobsTr())
                .byTextCor(dark ? HEXCOLOR(0xD0C4D8) : HEXCOLOR(0x594B65))
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleSubheadline])
                .byAdjustsFontForContentSizeCategory(YES)
                .byNumberOfLines(0)
                .byLineBreakMode(NSLineBreakByWordWrapping);
        });
        UIStackView *labels = jobsMakeStackView(^(UIStackView *stack) {
            stack.byAxis(UILayoutConstraintAxisVertical)
                .bySpacing(5)
                .byAddArrangedSubview(titleLabel)
                .byAddArrangedSubview(subtitleLabel)
                .addOn(card);
        });
        [iconLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.leading.equalTo(card).offset(12);
            make.centerY.equalTo(card);
            make.size.mas_equalTo(CGSizeMake(36, 36));
        }];
        [labels mas_makeConstraints:^(MASConstraintMaker *make) {
            make.leading.equalTo(iconLabel.mas_trailing).offset(10);
            make.trailing.equalTo(card).inset(12);
            make.top.bottom.equalTo(card).inset(12);
        }];
        return card;
    };
}

@end

@interface JobsLinkageMenuViewDemoVC ()

Prop_strong()UISegmentedControl *modeControl;
Prop_strong()UILabel *callbackLabel;
Prop_strong()JobsLinkageMenuView *linkageView;
Prop_strong()NSArray<NSString *> *menuTitles;

@end

// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_BEGIN JobsLinkageMenuViewDemoVC
@interface JobsLinkageMenuViewDemoVC (JobsPropertyDSLSetterAutogen_4f1218bb7f)
-(void)setLinkageView:(JobsLinkageMenuView * _Nullable)data;
@end
// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_END JobsLinkageMenuViewDemoVC

@implementation JobsLinkageMenuViewDemoVC

-(void)dealloc{
    JobsRemoveNotification(self);
}

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsLinkageMenuViewDemoVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
            if(self.viewModel.pushOrPresent != ComingStyle_Unknown){
                self.byPushOrPresent(self.viewModel.pushOrPresent);
            }
        }
        self.viewModel
            .byBackBtnTitleModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"返回".jobsTr());
            })
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data
                    .byText(@"首页联动切换子页面".jobsTr())
                    .byFont(UIFontWeightRegularSize(18));
            })
            .byBgCor(JobsSystemBackgroundColor)
            .byNavBgCor(JobsSystemBackgroundColor);
    };
}

-(void)viewDidLoad{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsLinkageMenuViewDemoVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLoad];
        self.makeNavByAlpha(1);
        self.view.byBgColor(JobsSystemBackgroundColor);
        self.modeControl.byAlpha(1);
        self.callbackLabel.byAlpha(1);
        self.rebuildLinkageView();
        @jobs_weakify(self)
        [self addNotificationName:JobsThemeDidChangeNotification
                            block:^(id _Nullable weakSelf,
                                    id _Nullable arg) {
            @jobs_strongify(self)
            self.rebuildLinkageView();
        }];
    };
}

-(jobsByVoidBlock _Nonnull)rebuildLinkageView{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        if (self.linkageView) {
            self.linkageView.byRemove();
        }
        self.byLinkageView(nil);
        JobsLinkageMenuViewConfig *config = JobsLinkageMenuViewConfig.new;
        config.byDEFAULT_MENU_ITEM_HEIGHT(JobsWidth(78));
        config.byMENU_ITEM_HEIGHT_MAP(@{@4: @(JobsWidth(96))});
        config.byMENU_ITEM_CORNER_RADIUS(0);
        config.byBOTTOMVIEW_WIDTH(JobsWidth(4));
        config.byBOTTOMVIEW_HEIGHT(JobsWidth(56));
        config.byLINEVIEW_WIDTH(1);
        config.byANIMATION_TIME(0.22);
        CGFloat availableWidth = CGRectGetWidth(self.view.bounds);
        if (self.modeControl.jobs_selectedSegmentIndex() == 0) {
            config.byMENU_WIDTH(JobsWidth(96));
        } else if (self.modeControl.jobs_selectedSegmentIndex() == 1) {
            config.byCONTENT_WIDTH(MIN(JobsWidth(260), MAX(JobsWidth(120), availableWidth - 89)));
        } else {
            config.byMENU_RATIO(availableWidth > 176 ? MAX(0.26, 88 / availableWidth) : 0.26);
        }
        @jobs_weakify(self)
        config.noContentClickBlock = ^(id payloadObj) {
            @jobs_strongify(self)
            NSDictionary *payload = [payloadObj isKindOfClass:NSDictionary.class] ? payloadObj : @{};
            NSString *title = payload[@"title"] ?: @"未命名菜单";
            self.callbackLabel.byText([NSString stringWithFormat:@"点击了没有内容区的菜单：%@", title]);
            toastBy(self.callbackLabel.text);
        };
        config.menuClickBlock = ^(id payloadObj) {
            @jobs_strongify(self)
            NSDictionary *payload = [payloadObj isKindOfClass:NSDictionary.class] ? payloadObj : @{};
            NSString *title = payload[@"title"] ?: @"";
            if (title.length) self.callbackLabel.byText([NSString stringWithFormat:@"当前菜单：%@", title]);
        };
        self.linkageView = [[JobsLinkageMenuView alloc] initWithFrame:CGRectZero
                                                            btnConfig:self.buttonModel
                                                linkageMenuViewConfig:config];
        self.linkageView
            .bySelectTextColor(JobsLinkageAccentColor())
            .bySelectViewColor(JobsLinkageAccentColor())
            .byBgColor(JobsSecondarySystemBackgroundColor)
            .addOn(self.view);
        [self.linkageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.equalTo(self.callbackLabel.mas_bottom).offset(JobsWidth(8));
        }];
        self.linkageView.jobsRichViewByModel(nil);
    };
}

-(UIButtonModel *)buttonModel{
    NSArray<UIImage *> *normalImages = self.imageArrayWithColor(JobsLabelColor);
    NSArray<UIImage *> *normalBackgrounds = self.imageArrayWithColor(JobsTertiarySystemBackgroundColor);
    NSArray<UIImage *> *selectedBackgrounds = self.imageArrayWithColor(JobsLinkageSelectionColor());
    NSMutableArray<UIView *> *contents = NSMutableArray.array;
    for (NSInteger i = 0; i < self.menuTitles.count - 1; i++) {
        [contents addObject:[[JobsLinkageMenuDemoContentView alloc] initWithSectionTitle:@"活动".jobsTr()
                                                                               menuTitle:self.menuTitles[i]]];
    };return jobsMakeButtonModel(^(__kindof UIButtonModel * _Nullable data) {
        data.byNormal_titles(self.menuTitles)
            .byNormal_images(normalImages)
            .byNormal_backgroundImages(normalBackgrounds)
            .bySelected_backgroundImages(selectedBackgrounds)
            .byImagePaddings(@[@4, @4, @4, @4, @4, @4, @4, @4])
            .byTitleCor(JobsLabelColor)
            .bySelectedTitleCor(JobsLinkageAccentColor())
            .byData(contents)
            .byImagePlacement(NSDirectionalRectEdgeTop);
    });
}

-(JobsRetNSArrayUIImageByUIColorBlock _Nonnull)imageArrayWithColor{
    @jobs_weakify(self)
    return ^NSArray<UIImage *> *(UIColor * color){
        @jobs_strongify(self)
        if (!self) return nil;
        UIImage *image = self.imageWithColor(color);
        return @[image, image, image, image, image, image, image, image];
    };
}

-(UIImage *)imageWithColor:(UIColor *)color{
    return ((((JobsRetImageByCorBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsLinkageMenuViewDemoVC.class, @selector(imageWithColor)))(self, @selector(imageWithColor))))(color);
}
-(JobsRetImageByCorBlock _Nonnull)imageWithColor{
    @jobs_weakify(self)
    return ^UIImage *(UIColor * color){
        @jobs_strongify(self)
        if (!self) return nil;
        CGSize size = CGSizeMake(1, 1);
        UIImage *image = JobsRenderImage(size, NO, 0, ^(CGContextRef jobsDrawingContext) {
            [color setFill];
            UIRectFill(CGRectMake(0, 0, size.width, size.height));
        });
        return image ?: jobsMakeImage(^(UIImage *object){});
    };
}
#pragma mark —— Action
-(jobsBySegmentedControlBlock _Nonnull)modeChanged{
    @jobs_weakify(self)
    return ^(UISegmentedControl * sender){
        @jobs_strongify(self)
        if (!self) return;
        self.rebuildLinkageView();
    };
}
#pragma mark —— LazyLoad
-(UISegmentedControl *)modeControl{
    if (!_modeControl) {
        @jobs_weakify(self)
        _modeControl = jobsMakeSegmentedControl(@[@"菜单固定", @"内容固定", @"比例"], ^(__kindof UISegmentedControl * _Nullable segmentedControl) {
            segmentedControl
                .bySelectedSegmentIndex(0)
                .onJobsChange(^(__kindof UIControl * _Nullable control) {
                    weak_self.modeChanged((UISegmentedControl *)control);
                })
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.left.right.equalTo(self.view).inset(JobsWidth(16));
                    make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(JobsWidth(12));
                    make.height.mas_equalTo(JobsWidth(34));
                });
        });
    };return _modeControl;
}

-(UILabel *)callbackLabel{
    if (!_callbackLabel) {
        _callbackLabel = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label
                .byText(@"当前菜单：日常.1".jobsTr())
                .byTextCor(JobsLabelColor)
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleSubheadline])
                .byAdjustsFontForContentSizeCategory(YES)
                .byNumberOfLines(0)
                .byLineBreakMode(NSLineBreakByWordWrapping)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.left.right.equalTo(self.view).inset(JobsWidth(16));
                    make.top.equalTo(self.modeControl.mas_bottom).offset(JobsWidth(8));
                });
        });
    };return _callbackLabel;
}

-(NSArray<NSString *> *)menuTitles{
    if (!_menuTitles) {
        _menuTitles = @[@"日常.1", @"新人.1", @"电子.1", @"体育.1", @"棋牌.1", @"真人.1", @"捕鱼.1", @"钱包教程.1"];
    };return _menuTitles;
}

// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_BEGIN JobsLinkageMenuViewDemoVC
-(JobsRetJobsLinkageMenuViewDemoVCByJobsLinkageMenuViewBlock _Nonnull)byLinkageView{
    @jobs_weakify(self)
    return ^__kindof JobsLinkageMenuViewDemoVC * _Nullable(JobsLinkageMenuView * _Nullable data){
        @jobs_strongify(self)
        [self setLinkageView:data];
        return self;
    };
}
// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_END JobsLinkageMenuViewDemoVC

@end
