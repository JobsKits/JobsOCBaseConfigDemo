//
//  JobsOCCountryCodeCtrl.m
//  JobsOCCountryCodeCtrl
//
//  Created by Jobs on 2026年6月24日，星期三.
//

#import "JobsOCCountryCodeCtrl.h"

@interface JobsOCCountryCodeCtrl ()

Prop_strong()UITableView *tableView;
Prop_strong()NSDictionary *sortedNameDict;
Prop_strong()NSArray *indexArray;
Prop_strong()NSMutableArray *results;

+(JobsRetStrByStrBlock _Nonnull)jobs_cleanCountryName;
+(JobsRetStrByStrBlock _Nonnull)jobs_cleanCountryCode;
+(JobsRetStrByStrBlock _Nonnull)jobs_flagEmojiByISOCode;
+(JobsRetBOOLByStrBlock _Nonnull)jobs_isTaiwanCountryName;
+(JobsRetImageByStrBlock _Nonnull)jobs_countryFlagImageByCountryName;
+(JobsRetImageByVoidBlock _Nonnull)jobs_taiwanFlagImage;
+(NSAttributedString *)jobs_countryAttributedTextByCountryName:(NSString *)countryName
                                                          text:(NSString *)text
                                                          font:(UIFont *)font
                                                     textColor:(UIColor *)textColor;
-(jobsByVoidBlock _Nonnull)jobs_applyTheme;
-(JobsRetUIStatusBarStyleByVoidBlock _Nonnull)jobs_statusBarStyle;

@end

JobsKey(JobsJobsOCCountryCodeCtrlModernTraitsRegistrationKey)

@implementation JobsOCCountryCodeCtrl

-(JobsRetJobsOCCountryCodeCtrlByCountryCodeBlock _Nonnull)byCountryCodeBlock{
    @jobs_weakify(self)
    return ^__kindof JobsOCCountryCodeCtrl *_Nullable(jobsByOCCountryCodeBlock _Nullable block){
        @jobs_strongify(self)
        if (!self) return nil;
        [self setCountryCodeBlock:block];
        return self;
    };
}

#pragma mark —— system
- (void)viewDidLoad {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCountryCodeCtrl.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        if (@available(iOS 17.0, tvOS 17.0, *)) {
            if (!Jobs_getAssociatedObjectByTarget(self, JobsJobsOCCountryCodeCtrlModernTraitsRegistrationKey)) {
                Jobs_setAssociatedRETAIN_NONATOMICByTarget(self, JobsJobsOCCountryCodeCtrlModernTraitsRegistrationKey, @YES)
                NSArray<UITrait> *traits = [UITraitCollection.systemTraitsAffectingColorAppearance arrayByAddingObjectsFromArray:@[
                    UITraitDisplayScale.class,
                    UITraitPreferredContentSizeCategory.class,
                    UITraitHorizontalSizeClass.class,
                    UITraitVerticalSizeClass.class,
                    UITraitLayoutDirection.class
                ]];
                [self registerForTraitChanges:traits
                                 withHandler:^(__kindof id<UITraitEnvironment> environment,
                                               UITraitCollection *previousTraitCollection) {
                    JobsOCCountryCodeCtrl *target = (JobsOCCountryCodeCtrl *)environment;
                    jobsByUITraitCollectionBlock action = ((jobsByUITraitCollectionBlock (*)(__typeof__(target), SEL))JobsBlockInstanceMethodIMP(JobsOCCountryCodeCtrl.class, @selector(jobsTraitCollectionDidChange)))(target, @selector(jobsTraitCollectionDidChange));
                    if (action) {
                        action(previousTraitCollection);
                    }
                }];
            }
        }
        [super viewDidLoad];
        self.byTitle(@"国家 / 地区代码".jobsTr());
        self.jobs_applyTheme();
        self.tableView.byAlpha(1);
    };
}

-(void)traitCollectionDidChange:(UITraitCollection *)previousTraitCollection{
    if (@available(iOS 17.0, tvOS 17.0, *)) {
        return;
    }
    jobsByUITraitCollectionBlock action = ((jobsByUITraitCollectionBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCountryCodeCtrl.class, @selector(jobsTraitCollectionDidChange)))(self, @selector(jobsTraitCollectionDidChange));
    if (action) action(previousTraitCollection);
}

-(jobsByUITraitCollectionBlock _Nonnull)jobsTraitCollectionDidChange{
    @jobs_weakify(self)
    return ^(UITraitCollection * previousTraitCollection){
        @jobs_strongify(self)
        if (!self) return;
        if (@available(iOS 17.0, tvOS 17.0, *)) {
            // 现代注册回调只执行业务刷新，旧系统保留父类通知。
        } else {
            SuppressWdeprecatedDeclarationsWarning([super traitCollectionDidChange:previousTraitCollection];);
        }
        if (@available(iOS 13.0, *)) {
            if ([self.traitCollection hasDifferentColorAppearanceComparedToTraitCollection:previousTraitCollection]) {
                self.jobs_applyTheme();
            }
        }
    };
}

-(UIStatusBarStyle)preferredStatusBarStyle{
    JobsRetUIStatusBarStyleByVoidBlock action = ((JobsRetUIStatusBarStyleByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCountryCodeCtrl.class, @selector(jobsPreferredStatusBarStyle)))(self, @selector(jobsPreferredStatusBarStyle));
    return action ? action() : (UIStatusBarStyle){0};
}

-(JobsRetUIStatusBarStyleByVoidBlock _Nonnull)jobsPreferredStatusBarStyle{
    @jobs_weakify(self)
    return ^UIStatusBarStyle{
        @jobs_strongify(self)
        if (!self) return (UIStatusBarStyle){0};
        return self.jobs_statusBarStyle();
    };
}
#pragma mark —— public
+(JobsRetStrByStrBlock _Nonnull)jobs_countryFlagByCountryName{
    return ^NSString *(NSString * countryName){
        NSString *cleanCountryName = self.jobs_cleanCountryName(countryName);
        if (self.jobs_isTaiwanCountryName(cleanCountryName)) return @"";
        NSDictionary <NSString *,NSString *>*specialISOCodeByCountryName = @{
            @"中国":@"CN",
            @"中國":@"CN",
            @"China":@"CN",
            @"中国香港":@"HK",
            @"中國香港":@"HK",
            @"香港":@"HK",
            @"Hong Kong":@"HK",
            @"Hong Kong SAR China":@"HK",
            @"中国澳门":@"MO",
            @"中國澳門":@"MO",
            @"澳门":@"MO",
            @"澳門":@"MO",
            @"Macao":@"MO",
            @"Macau":@"MO",
            @"Macao SAR China":@"MO",
            @"中国台湾":@"TW",
            @"中國台灣":@"TW",
            @"中國臺灣":@"TW",
            @"台湾":@"TW",
            @"台灣":@"TW",
            @"臺灣":@"TW",
            @"Taiwan":@"TW",
            @"Taiwan, China":@"TW",
            @"China Taiwan":@"TW"
        };
        NSString *ISOCode = specialISOCodeByCountryName[cleanCountryName];
        if (ISOCode.length) return self.jobs_flagEmojiByISOCode(ISOCode);
        NSArray <NSLocale *>*locales = @[
            NSLocale.currentLocale,
            [NSLocale localeWithLocaleIdentifier:@"zh_Hans_CN"],
            [NSLocale localeWithLocaleIdentifier:@"en_US"]
        ];
        for (NSString *countryCode in NSLocale.ISOCountryCodes) {
            for (NSLocale *locale in locales) {
                NSString *displayName = [locale displayNameForKey:NSLocaleCountryCode value:countryCode];
                if ([cleanCountryName isEqualToString:displayName]) return self.jobs_flagEmojiByISOCode(countryCode);
            }
        };return @"🌐";
    };
}

+(JobsRetStrByStrBlock _Nonnull)jobs_countryNameTextByCountryName{
    return ^NSString *(NSString * countryName){
        NSString *cleanCountryName = self.jobs_cleanCountryName(countryName);
        NSString *countryFlag = self.jobs_countryFlagByCountryName(cleanCountryName);
        return countryFlag.length ? [NSString stringWithFormat:@"%@ %@",countryFlag,cleanCountryName] : cleanCountryName;
    };
}

+(NSString *)jobs_countryCodeTextByCountryName:(NSString *)countryName code:(NSString *)code{
    NSString *cleanCountryName = self.jobs_cleanCountryName(countryName);
    NSString *cleanCode = self.jobs_cleanCountryCode(code);
    NSString *codeText = [cleanCode hasPrefix:@"+"] ? cleanCode : [NSString stringWithFormat:@"+%@",cleanCode];
    NSString *countryFlag = self.jobs_countryFlagByCountryName(cleanCountryName);
    if (countryFlag.length) {
        return [NSString stringWithFormat:@"%@ %@ %@",countryFlag,cleanCountryName,codeText];
    };return [NSString stringWithFormat:@"%@ %@",cleanCountryName,codeText];
}

+(NSAttributedString *)jobs_countryNameAttributedTextByCountryName:(NSString *)countryName
                                                              font:(UIFont *)font
                                                         textColor:(UIColor *)textColor{
    NSString *cleanCountryName = self.jobs_cleanCountryName(countryName);
    return [self jobs_countryAttributedTextByCountryName:cleanCountryName
                                                   text:cleanCountryName
                                                   font:font
                                              textColor:textColor];
}

+(NSAttributedString *)jobs_countryCodeAttributedTextByCountryName:(NSString *)countryName
                                                              code:(NSString *)code
                                                              font:(UIFont *)font
                                                         textColor:(UIColor *)textColor{
    NSString *cleanCountryName = self.jobs_cleanCountryName(countryName);
    NSString *cleanCode = self.jobs_cleanCountryCode(code);
    NSString *codeText = [cleanCode hasPrefix:@"+"] ? cleanCode : [NSString stringWithFormat:@"+%@",cleanCode];
    return [self jobs_countryAttributedTextByCountryName:cleanCountryName
                                                   text:[NSString stringWithFormat:@"%@ %@",cleanCountryName,codeText]
                                                   font:font
                                              textColor:textColor];
}
#pragma mark —— private
+(JobsRetStrByStrBlock _Nonnull)jobs_cleanCountryName{
    return ^NSString *(NSString * countryName){
        NSString *cleanCountryName = [countryName stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
        return cleanCountryName.length ? cleanCountryName : @"中国";
    };
}

+(JobsRetStrByStrBlock _Nonnull)jobs_cleanCountryCode{
    return ^NSString *(NSString * code){
        NSString *cleanCode = [code stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
        return cleanCode.length ? cleanCode : @"86";
    };
}

+(JobsRetStrByStrBlock _Nonnull)jobs_flagEmojiByISOCode{
    return ^NSString *(NSString * ISOCode){
        NSString *uppercaseISOCode = ISOCode.uppercaseString;
        if (uppercaseISOCode.length != 2) return @"🌐";
        uint32_t base = 0x1F1E6;
        uint32_t scalars[2] = {
            base + [uppercaseISOCode characterAtIndex:0] - 'A',
            base + [uppercaseISOCode characterAtIndex:1] - 'A'
        };
        NSData *data = [NSData dataWithBytes:scalars length:sizeof(scalars)];
        NSString *flag = [NSString.alloc initWithData:data encoding:NSUTF32LittleEndianStringEncoding];
        return flag.length ? flag : @"🌐";
    };
}

+(JobsRetBOOLByStrBlock _Nonnull)jobs_isTaiwanCountryName{
    return ^BOOL(NSString * countryName){
        NSString *cleanCountryName = self.jobs_cleanCountryName(countryName);
        NSSet <NSString *>*taiwanNames = [NSSet setWithArray:@[
            @"中国台湾",
            @"中國台灣",
            @"中國臺灣",
            @"台湾",
            @"台灣",
            @"臺灣",
            @"Taiwan",
            @"Taiwan, China",
            @"China Taiwan"
        ]];
        return [taiwanNames containsObject:cleanCountryName];
    };
}

+(JobsRetImageByStrBlock _Nonnull)jobs_countryFlagImageByCountryName{
    return ^UIImage *(NSString * countryName){
        return self.jobs_isTaiwanCountryName(countryName) ? self.jobs_taiwanFlagImage() : nil;
    };
}

+(JobsRetImageByVoidBlock _Nonnull)jobs_taiwanFlagImage{
    return ^UIImage *_Nullable{
        static UIImage *taiwanFlagImage = nil;
        static dispatch_once_t onceToken;
        dispatch_once(&onceToken, ^{
            NSArray <NSString *>*imageNames = @[
                @"JobsOCCountryCodeCtrlTaiwanBlueSkyWhiteSun",
                @"AppDoorTaiwanBlueSkyWhiteSun"
            ];
            NSArray <NSBundle *>*bundles = @[
#if defined(SWIFTPM_MODULE_BUNDLE)
                SWIFTPM_MODULE_BUNDLE,
#endif
                [NSBundle bundleForClass:self.class],
                NSBundle.mainBundle
            ];
            for (NSString *imageName in imageNames) {
                for (NSBundle *bundle in bundles) {
                    taiwanFlagImage = [UIImage imageNamed:imageName
                                                 inBundle:bundle
                            compatibleWithTraitCollection:nil];
                    if (taiwanFlagImage) break;
                    NSString *imagePath = [bundle pathForResource:imageName ofType:@"png"];
                    if (!imagePath.length) {
                        imagePath = [bundle pathForResource:imageName
                                                     ofType:@"png"
                                                inDirectory:@"JobsOCCountryCodeCtrl"];
                    }
                    if (imagePath.length) {
                        taiwanFlagImage = [UIImage imageWithContentsOfFile:imagePath];
                        break;
                    }
                }
                if (taiwanFlagImage) break;
            }
        });return taiwanFlagImage;
    };
}

+(NSAttributedString *)jobs_countryAttributedTextByCountryName:(NSString *)countryName
                                                          text:(NSString *)text
                                                          font:(UIFont *)font
                                                     textColor:(UIColor *)textColor{
    NSString *cleanCountryName = self.jobs_cleanCountryName(countryName);
    UIFont *textFont = font ?: UIFontWeightRegularSize(14.0);
    UIColor *foregroundColor = textColor ?: UIColor.blackColor;
    NSDictionary <NSAttributedStringKey,id>*attributes = @{
        NSFontAttributeName:textFont,
        NSForegroundColorAttributeName:foregroundColor
    };
    NSMutableAttributedString *attributedText = NSMutableAttributedString.new;
    UIImage *flagImage = self.jobs_countryFlagImageByCountryName(cleanCountryName);
    if (flagImage) {
        CGFloat flagHeight = ceil(textFont.lineHeight * 0.88);
        CGFloat flagWidth = flagHeight * flagImage.size.width / flagImage.size.height;
        NSTextAttachment *attachment = NSTextAttachment.new
            .byImage(flagImage)
            .byBounds(CGRectMake(0,
                                 (textFont.capHeight - flagHeight) / 2.0,
                                 flagWidth,
                                 flagHeight));
        [attributedText appendAttributedString:[NSAttributedString attributedStringWithAttachment:attachment]];
        [attributedText appendAttributedString:[NSAttributedString.alloc initWithString:@" " attributes:attributes]];
    }else{
        NSString *countryFlag = self.jobs_countryFlagByCountryName(cleanCountryName);
        if (countryFlag.length) {
            NSAttributedString *flagText = [NSAttributedString.alloc initWithString:countryFlag.add(@" ")
                                                                         attributes:attributes];
            [attributedText appendAttributedString:flagText];
        }
    }
    [attributedText appendAttributedString:[NSAttributedString.alloc initWithString:text ?: @"" attributes:attributes]];
    return attributedText;
}

-(NSString *)showCodeStringIndex:(NSIndexPath *)indexPath jieQue:(BOOL)jieQu {
    NSString *showCodeSting;
    if (self.indexArray.count > indexPath.section) {
        NSArray *sectionArray = [self.sortedNameDict valueForKey:self.indexArray[indexPath.section]];
        if (sectionArray.count > indexPath.row) {
            showCodeSting = sectionArray[indexPath.row];
            NSArray *array = [showCodeSting componentsSeparatedByString:@"+"];
            if (array.count > 1) {
                NSString *showText = jieQu ? array[0] : array[1];
                showCodeSting = [showText stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
            }
        }
    };return [showCodeSting stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
}

-(JobsRetStrByStrBlock _Nonnull)jobs_countryCodePlistPathByName{
    @jobs_weakify(self)
    return ^NSString *(NSString * plistName){
        @jobs_strongify(self)
        if (!self) return nil;
        NSArray <NSBundle *>*bundles = @[
#if defined(SWIFTPM_MODULE_BUNDLE)
            SWIFTPM_MODULE_BUNDLE,
#endif
            [NSBundle bundleForClass:self.class],
            NSBundle.mainBundle
        ];
        for (NSBundle *bundle in bundles) {
            NSString *plistPath = [bundle pathForResource:plistName ofType:@"plist"];
            if (plistPath.length) return plistPath;
            plistPath = [bundle pathForResource:plistName
                                         ofType:@"plist"
                                    inDirectory:@"JobsOCCountryCodeCtrl@plist"];
            if (plistPath.length) return plistPath;
        };return nil;
    };
}

-(JobsRetStrByVoidBlock _Nonnull)jobs_countryCodePlistName{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        NSString *languageCode = LanMgr.languageCodeByAppLanguage(LanMgr.language);
        return [languageCode.lowercaseString hasPrefix:@"zh"] ? @"sortedNameCH" : @"sortedNameEN";
    };
}

-(jobsByVoidBlock _Nonnull)jobs_applyTheme{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.byGKStatusBarStyle(self.jobs_statusBarStyle())
            .byGKNavBackgroundColor(JobsSystemBackgroundColor)
            .byGKNavTitleColor(JobsLabelColor);
        self.view.byBgColor(JobsSystemBackgroundColor);
        self.tableView
            .bySeparatorColor(JobsSeparatorColor)
            .bySectionIndexColor(JobsSecondaryLabelColor)
            .bySectionIndexBackgroundColor(JobsClearColor)
            .byBgColor(JobsSystemBackgroundColor);
    };
}

-(JobsRetUIStatusBarStyleByVoidBlock _Nonnull)jobs_statusBarStyle{
    @jobs_weakify(self)
    return ^UIStatusBarStyle{
        @jobs_strongify(self)
        if (!self) return (UIStatusBarStyle){0};
        if (@available(iOS 13.0, *)) {
            return self.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark ? UIStatusBarStyleLightContent : UIStatusBarStyleDarkContent;
        };return UIStatusBarStyleDefault;
    };
}

-(jobsByIndexPathBlock _Nonnull)selectCodeIndex{
    @jobs_weakify(self)
    return ^(NSIndexPath * indexPath){
        @jobs_strongify(self)
        if (!self) return;
        NSString *countryName = [self showCodeStringIndex:indexPath jieQue:YES];
        NSString *code = [self showCodeStringIndex:indexPath jieQue:NO];
        if (self.countryCodeDelegate && [self.countryCodeDelegate respondsToSelector:@selector(returnCountryName:code:)]) {
            [self.countryCodeDelegate returnCountryName:countryName code:code];
        }
        if (self.countryCodeBlock) {
            self.countryCodeBlock(countryName,code);
        }
        if (self.navigationController) {
            [self.navigationController popViewControllerAnimated:YES];
        } else {
            [self.presentingViewController dismissViewControllerAnimated:YES completion:nil];
        }
    };
}
#pragma mark —— UISearchResultsUpdating
-(void)updateSearchResultsForSearchController:(UISearchController *)searchController {
    ((((jobsByUISearchControllerBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCountryCodeCtrl.class, @selector(updateSearchResultsForSearchController)))(self, @selector(updateSearchResultsForSearchController))))(searchController);
}
-(jobsByUISearchControllerBlock _Nonnull)updateSearchResultsForSearchController{
    @jobs_weakify(self)
    return ^(UISearchController * searchController){
        @jobs_strongify(self)
        if (!self) return;
        if (self.results.count) {
            [self.results removeAllObjects];
        }
        NSString *inputText = searchController.searchBar.text;
        @jobs_weakify(self)
        [self.sortedNameDict.allValues enumerateObjectsUsingBlock:^(NSArray * obj,
                                                                    NSUInteger idx,
                                                                    BOOL * _Nonnull stop) {
            @jobs_strongify(self)
            [obj enumerateObjectsUsingBlock:^(NSString * obj,
                                              NSUInteger idx,
                                              BOOL * _Nonnull stop) {
                @jobs_strongify(self)
                if ([obj containsString:inputText]) {
                    [self.results addObject:obj];
                }
            }];
        }];
        [self.tableView reloadData];
    };
}
#pragma mark —— UITableViewDelegate && UITableViewDataSource
-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    JobsRetNSIntegerByUITableViewBlock action = ((JobsRetNSIntegerByUITableViewBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCountryCodeCtrl.class, @selector(jobsNumberOfSectionsInTableView)))(self, @selector(jobsNumberOfSectionsInTableView));
    return action ? action(tableView) : (NSInteger){0};
}

-(JobsRetNSIntegerByUITableViewBlock _Nonnull)jobsNumberOfSectionsInTableView{
    @jobs_weakify(self)
    return ^NSInteger(UITableView * tableView){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        return self.sortedNameDict.allKeys.count;
    };
}

-(NSInteger)tableView:(UITableView *)tableView
numberOfRowsInSection:(NSInteger)section {
    if (self.indexArray.count > section) {
        NSArray *array = self.sortedNameDict[self.indexArray[section]];
        return array.count;
    };return 0;
}

- (__kindof UITableViewCell *)tableView:(UITableView *)tableView
                  cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *identifier = @"JobsOCCountryCodeCtrlCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = ((UITableViewCell *)[UITableViewCell.alloc initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:identifier])
            .byTextLabel(^(__kindof UILabel * _Nullable label) {
                label.byFont(UIFontWeightRegularSize(16.0))
                    .byTextCor(JobsLabelColor);
            })
            .byDetailTextLabel(^(__kindof UILabel * _Nullable label) {
                label.byFont(UIFontWeightRegularSize(12.0))
                    .byTextCor(JobsSecondaryLabelColor);
            })
            .bySelectionStyle(UITableViewCellSelectionStyleNone);
    }
#if DEBUG
    if ([NSProcessInfo.processInfo.arguments containsObject:@"--jobs-coverage-route"]) {
        NSString *code = [self showCodeStringIndex:indexPath jieQue:NO];
        cell.accessibilityIdentifier = [code isEqualToString:@"33"] ? @"jobs.coverage.country.row.33" : nil;
    }
#endif
    return cell
        .byTextLabel(^(__kindof UILabel * _Nullable label) {
            NSString *countryName = [self showCodeStringIndex:indexPath jieQue:YES];
            label.byTextCor(JobsLabelColor)
                .byAttributedText([self.class jobs_countryNameAttributedTextByCountryName:countryName
                                                                                      font:label.font
                                                                                 textColor:label.textColor]);
        })
        .byDetailTextLabel(^(__kindof UILabel * _Nullable label) {
            label.byTextCor(JobsSecondaryLabelColor)
                .byText(@"+".add([self showCodeStringIndex:indexPath jieQue:NO]));
        });
}

-(NSArray<NSString *> *)sectionIndexTitlesForTableView:(UITableView *)tableView {
    return ((((JobsRetNSArrayNSStringByUITableViewBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCountryCodeCtrl.class, @selector(sectionIndexTitlesForTableView)))(self, @selector(sectionIndexTitlesForTableView))))(tableView);
}
-(JobsRetNSArrayNSStringByUITableViewBlock _Nonnull)sectionIndexTitlesForTableView{
    @jobs_weakify(self)
    return ^NSArray<NSString *> *(UITableView * tableView){
        @jobs_strongify(self)
        if (!self) return nil;
        return tableView == self->_tableView ? self.indexArray : nil;
    };
}

-(NSInteger)tableView:(UITableView *)tableView
sectionForSectionIndexTitle:(NSString *)title
              atIndex:(NSInteger)index {
    return tableView == _tableView ? index : 0;
}

-(CGFloat)tableView:(UITableView *)tableView
heightForHeaderInSection:(NSInteger)section {
    if (tableView == _tableView) {
        if (section == 0) {
            return 0;
        };return 30;
    };return 0;
}

-(NSString *)tableView:(UITableView *)tableView
titleForHeaderInSection:(NSInteger)section {
    if (self.indexArray.count > section) {
        return self.indexArray[section];
    };return nil;
}

-(void)tableView:(UITableView *)tableView
didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    (((jobsByIndexPathBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCountryCodeCtrl.class, @selector(selectCodeIndex)))(self, @selector(selectCodeIndex)))(indexPath);
}
#pragma mark —— lazyLoad
-(UITableView *)tableView{
    if (!_tableView) {
        @jobs_weakify(self)
        _tableView = jobsMakeTableViewByGrouped(^(__kindof UITableView * _Nullable tableView) {
            @jobs_strongify(self)
            tableView.byDelegate(self)
                .byDataSource(self)
                .byRowHeight(44.0)
                .bySeparatorStyle(UITableViewCellSeparatorStyleSingleLine)
                .bySeparatorColor(JobsSeparatorColor)
                .bySectionIndexColor(JobsSecondaryLabelColor)
                .bySectionIndexBackgroundColor(JobsClearColor)
                .byShowsVerticalScrollIndicator(NO)
                .byShowsHorizontalScrollIndicator(NO)
                .byBgColor(JobsSystemBackgroundColor)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    @jobs_strongify(self)
                    make.left.right.bottom.equalTo(self.view);
                    make.top.equalTo(self.view).offset(isiPhoneX_series() ? 84 : 64);
                });
        });
    }
#if DEBUG
    if ([NSProcessInfo.processInfo.arguments containsObject:@"--jobs-coverage-route"]) {
        _tableView.accessibilityIdentifier = @"jobs.coverage.country.list";
    }
#endif
    return _tableView;
}

-(NSDictionary *)sortedNameDict{
    if (!_sortedNameDict) {
        _sortedNameDict = [NSDictionary dictionaryWithContentsOfFile:self.jobs_countryCodePlistPathByName(self.jobs_countryCodePlistName())];
    };return _sortedNameDict;
}

-(NSArray *)indexArray{
    if (!_indexArray) {
        _indexArray = [self.sortedNameDict.allKeys sortedArrayUsingComparator:^NSComparisonResult(id _Nonnull obj1,
                                                                                                  id _Nonnull obj2) {
            return [obj1 compare:obj2];
        }];
    };return _indexArray;
}

-(NSMutableArray *)results{
    if (!_results) {
        _results = [NSMutableArray arrayWithCapacity:1];
    };return _results;
}

@end
