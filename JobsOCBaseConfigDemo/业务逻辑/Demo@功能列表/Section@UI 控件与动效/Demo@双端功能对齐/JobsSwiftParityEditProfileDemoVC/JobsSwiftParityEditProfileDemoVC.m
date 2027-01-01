//
//  JobsSwiftParityEditProfileDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月23日，星期四.
//

#import "JobsSwiftParityEditProfileDemoVC.h"
#import <ImageIO/ImageIO.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

static NSString *const JobsOCEditProfileDefaultsKey = @"JobsSwiftParityEditProfileDemoVC.ProfileValues";
static NSInteger const JobsOCEditProfileAvatarMaxPixelSize = 512;

/// 平板按点布局，避免头像和单行选项随整屏宽度放大。
static CGFloat JobsOCProfileLength(UITableView *table, CGFloat points) {
    return table.traitCollection.userInterfaceIdiom == UIUserInterfaceIdiomPad ? points : JobsWidth(points);
}

static NSURL *JobsOCEditProfileAvatarURL(void) {
    NSURL *support = [NSFileManager.defaultManager URLsForDirectory:NSApplicationSupportDirectory inDomains:NSUserDomainMask].firstObject;
    return [[support URLByAppendingPathComponent:@"JobsEditProfile" isDirectory:YES]
        URLByAppendingPathComponent:@"avatar.png" isDirectory:NO];
}

static UIImage *JobsOCEditProfileSaveAvatar(UIImage *image) {
    CGFloat largestSide = MAX(image.size.width, image.size.height);
    if (!isfinite(largestSide) || largestSide <= 0) {
        return nil;
    }
    CGFloat scale = MIN(1, JobsOCEditProfileAvatarMaxPixelSize / largestSide);
    CGSize size = CGSizeMake(MAX(1, round(image.size.width * scale)), MAX(1, round(image.size.height * scale)));
    UIGraphicsImageRendererFormat *format = UIGraphicsImageRendererFormat.defaultFormat;
    format.scale = 1;
    UIGraphicsImageRenderer *renderer = [UIGraphicsImageRenderer.alloc initWithSize:size format:format];
    UIImage *avatar = [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
        [image drawInRect:(CGRect){CGPointZero, size}];
    }];
    NSData *data = UIImagePNGRepresentation(avatar);
    NSURL *url = JobsOCEditProfileAvatarURL();
    if (!data.length || !url) {
        return nil;
    }
    if (![NSFileManager.defaultManager createDirectoryAtURL:url.URLByDeletingLastPathComponent
                              withIntermediateDirectories:YES
                                               attributes:nil
                                                    error:nil]) {
        return nil;
    }
    return [data writeToURL:url options:NSDataWritingAtomic error:nil] ? avatar : nil;
}

static UIImage *JobsOCEditProfileAvatarThumbnail(NSURL *url) {
    if (!url) {
        return nil;
    }
    NSDictionary *sourceOptions = @{
        (__bridge NSString *)kCGImageSourceShouldCache: @NO,
    };
    CGImageSourceRef source = CGImageSourceCreateWithURL((__bridge CFURLRef)url,
                                                       (__bridge CFDictionaryRef)sourceOptions);
    if (!source) {
        return nil;
    }
    NSDictionary *thumbnailOptions = @{
        (__bridge NSString *)kCGImageSourceCreateThumbnailFromImageAlways: @YES,
        (__bridge NSString *)kCGImageSourceCreateThumbnailWithTransform: @YES,
        (__bridge NSString *)kCGImageSourceThumbnailMaxPixelSize: @(JobsOCEditProfileAvatarMaxPixelSize),
    };
    CGImageRef thumbnail = CGImageSourceCreateThumbnailAtIndex(source, 0, (__bridge CFDictionaryRef)thumbnailOptions);
    CFRelease(source);
    if (!thumbnail) {
        return nil;
    }
    UIImage *image = [UIImage imageWithCGImage:thumbnail];
    CGImageRelease(thumbnail);
    return image;
}

static void JobsOCEditProfileLoadAvatar(NSItemProvider *provider, void (^completion)(UIImage *)) {
    dispatch_block_t loadImageObject = ^{
        if (![provider canLoadObjectOfClass:UIImage.class]) {
            completion(nil);
            return;
        }
        [provider loadObjectOfClass:UIImage.class completionHandler:^(id<NSItemProviderReading> object, NSError *error) {
            UIImage *image = [object isKindOfClass:UIImage.class] ? (UIImage *)object : nil;
            completion(image);
        }];
    };
    for (NSString *identifier in provider.registeredTypeIdentifiers) {
        if (![[UTType typeWithIdentifier:identifier] conformsToType:UTTypeImage]) {
            continue;
        }
        [provider loadFileRepresentationForTypeIdentifier:identifier completionHandler:^(NSURL *url, NSError *error) {
            UIImage *image = JobsOCEditProfileAvatarThumbnail(url);
            if (image) {
                completion(image);
            } else {
                loadImageObject();
            }
        }];
        return;
    }
    loadImageObject();
}

@interface JobsSwiftParityEditProfileDemoVC ()
<
UITableViewDataSource,
UITableViewDelegate,
PHPickerViewControllerDelegate
>

Prop_strong()UITableView *profileTableView;
Prop_strong()NSMutableDictionary<NSString *, NSString *> *profileValueMutDic;
Prop_copy()NSArray<NSArray<NSString *> *> *profileSectionArr;
Prop_strong()UIImage *profileAvatar;
Prop_strong()NSDateFormatter *birthdayFormatter;
Prop_strong()BRDatePickerView *birthdayPicker;
Prop_assign()NSUInteger avatarSelectionGeneration;

-(void)presentChoices:(NSArray<NSString *> *)choices
               forKey:(NSString *)key
           atIndexPath:(NSIndexPath *)indexPath;
-(jobsByStrBlock _Nonnull)presentTextEditorForKey;
-(jobsByVoidBlock _Nonnull)saveProfileValues;
-(jobsByVoidBlock _Nonnull)pickProfileAvatar;
-(jobsByVoidBlock _Nonnull)showBirthdayPicker;

@end

@implementation JobsSwiftParityEditProfileDemoVC

-(JobsRetStrByVoidBlock _Nonnull)demoNavigationTitle{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"编辑个人资料".jobsTr();
    };
}

-(jobsByVoidBlock _Nonnull)configureDemo{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.parityScrollView.byRemove();
        NSDictionary *savedValues = [NSUserDefaults.standardUserDefaults dictionaryForKey:JobsOCEditProfileDefaultsKey];
        if (savedValues.count) [self.profileValueMutDic addEntriesFromDictionary:savedValues];
        NSString *avatarPath = JobsOCEditProfileAvatarURL().path;
        self.profileAvatar = avatarPath.length ? [UIImage imageWithContentsOfFile:avatarPath] : nil;
        self.profileTableView.byHidden(NO);
        [self.profileTableView reloadData];
    };
}

-(jobsByVoidBlock _Nonnull)saveProfileValues{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [NSUserDefaults.standardUserDefaults setObject:self.profileValueMutDic.copy
                                               forKey:JobsOCEditProfileDefaultsKey];
        [NSUserDefaults.standardUserDefaults synchronize];
    };
}

-(void)presentChoices:(NSArray<NSString *> *)choices
               forKey:(NSString *)key
           atIndexPath:(NSIndexPath *)indexPath{
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:key.jobsTr()
                                                                              message:nil
                                                                       preferredStyle:UIAlertControllerStyleActionSheet];
    for (NSString *choice in choices) {
        @jobs_weakify(self)
        [alertController addAction:[UIAlertAction actionWithTitle:choice.jobsTr()
                                                           style:UIAlertActionStyleDefault
                                                         handler:^(__unused UIAlertAction *action) {
            @jobs_strongify(self)
            self.profileValueMutDic[key] = choice;
            self.saveProfileValues();
            [self.profileTableView reloadData];
        }]];
    }
    [alertController addAction:[UIAlertAction actionWithTitle:@"取消".jobsTr()
                                                        style:UIAlertActionStyleCancel
                                                      handler:nil]];
    UIPopoverPresentationController *popover = alertController.popoverPresentationController;
    if (popover) {
        UITableView *table = self.profileTableView;
        popover.sourceView = table;
        popover.sourceRect = [table rectForRowAtIndexPath:indexPath];
    }
    [self presentViewController:alertController
                       animated:YES
                     completion:nil];
}

-(jobsByStrBlock _Nonnull)presentTextEditorForKey{
    @jobs_weakify(self)
    return ^(NSString * key){
        @jobs_strongify(self)
        if (!self) return;
        UIAlertController *alertController = [UIAlertController alertControllerWithTitle:key.jobsTr()
                                                                                  message:nil
                                                                           preferredStyle:UIAlertControllerStyleAlert];
        [alertController addTextFieldWithConfigurationHandler:^(UITextField *textField) {
            textField
                .byText(self.profileValueMutDic[key])
                .byTextCor(JobsLabelColor)
                .byPlaceholder([NSString stringWithFormat:@"请输入%@",key].jobsTr());
            if ([key isEqualToString:@"昵称"]) {
                textField.byAutocorrectionType(UITextAutocorrectionTypeNo)
                    .byAutocapitalizationType(UITextAutocapitalizationTypeNone);
            }
        }];
        @jobs_weakify(self)
        [alertController addAction:[UIAlertAction actionWithTitle:@"取消".jobsTr()
                                                            style:UIAlertActionStyleCancel
                                                          handler:nil]];
        [alertController addAction:[UIAlertAction actionWithTitle:@"完成".jobsTr()
                                                            style:UIAlertActionStyleDefault
                                                          handler:^(__unused UIAlertAction *action) {
            @jobs_strongify(self)
            NSString *text = alertController.textFields.firstObject.text;
            text = [text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
            if (!text.length) return;
            if ([key isEqualToString:@"昵称"] && text.length > 12) {
                text = [text substringToIndex:12];
            }
            self.profileValueMutDic[key] = text;
            self.saveProfileValues();
            [self.profileTableView reloadData];
        }]];
        [self presentViewController:alertController
                           animated:YES
                         completion:nil];
    };
}

-(jobsByVoidBlock _Nonnull)pickProfileAvatar{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || self.presentedViewController) {
            return;
        }
        self.avatarSelectionGeneration += 1;
        PHPickerConfiguration *configuration = PHPickerConfiguration.new;
        configuration.filter = PHPickerFilter.imagesFilter;
        configuration.selectionLimit = 1;
        PHPickerViewController *picker = [PHPickerViewController.alloc initWithConfiguration:configuration];
        picker.delegate = self;
        [self presentViewController:picker animated:YES completion:nil];
    };
}

-(void)picker:(PHPickerViewController *)picker didFinishPicking:(NSArray<PHPickerResult *> *)results{
    [picker dismissViewControllerAnimated:YES completion:nil];
    NSItemProvider *provider = results.firstObject.itemProvider;
    if (!provider) {
        return;
    }
    NSUInteger generation = self.avatarSelectionGeneration;
    @jobs_weakify(self)
    JobsOCEditProfileLoadAvatar(provider, ^(UIImage *image) {
        dispatch_async(dispatch_get_main_queue(), ^{
            @jobs_strongify(self)
            if (!self || generation != self.avatarSelectionGeneration) {
                return;
            }
            if (!image) {
                @"图片加载失败".jobsTr().toast();
                return;
            }
            UIImage *avatar = JobsOCEditProfileSaveAvatar(image);
            if (!avatar) {
                @"保存失败".jobsTr().toast();
                return;
            }
            self.profileAvatar = avatar;
            NSIndexPath *indexPath = [NSIndexPath indexPathForRow:0 inSection:0];
            [self.profileTableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
        });
    });
}

-(jobsByVoidBlock _Nonnull)showBirthdayPicker{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || self.birthdayPicker.superview || self.presentedViewController) {
            return;
        }
        NSDate *now = NSDate.date;
        BRDatePickerView *picker = self.birthdayPicker;
        picker.maxDate = now;
        picker.minDate = [self.birthdayFormatter.calendar dateByAddingUnit:NSCalendarUnitYear value:-80 toDate:now options:0];
        picker.selectDate = [self.birthdayFormatter dateFromString:self.profileValueMutDic[@"生日"]] ?: now;
        [picker show];
    };
}

#pragma mark —— UITableViewDataSource
-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    JobsRetNSIntegerByUITableViewBlock action = ((JobsRetNSIntegerByUITableViewBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsSwiftParityEditProfileDemoVC.class, @selector(jobsNumberOfSectionsInTableView)))(self, @selector(jobsNumberOfSectionsInTableView));
    return action ? action(tableView) : (NSInteger){0};
}

-(JobsRetNSIntegerByUITableViewBlock _Nonnull)jobsNumberOfSectionsInTableView{
    @jobs_weakify(self)
    return ^NSInteger(UITableView * tableView){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        return self.profileSectionArr.count;
    };
}

-(NSInteger)tableView:(UITableView *)tableView
 numberOfRowsInSection:(NSInteger)section{
    return self.profileSectionArr[section].count;
}

-(__kindof UITableViewCell *)tableView:(UITableView *)tableView
                 cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    NSString *key = self.profileSectionArr[indexPath.section][indexPath.row];
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"JobsEditProfileCell"];
    if (!cell) {
        cell = [UITableViewCell.alloc initWithStyle:UITableViewCellStyleValue1
                                    reuseIdentifier:@"JobsEditProfileCell"];
    }
    [[cell.contentView viewWithTag:0x4A415641] removeFromSuperview];
    cell.bySelectionStyle(UITableViewCellSelectionStyleNone)
        .byAccessoryType(UITableViewCellAccessoryDisclosureIndicator)
        .byBgColor(JobsSecondarySystemGroupedBackgroundColor)
        .byAccessibilityIdentifier([@"jobs.profile.row." stringByAppendingString:
            [key isEqualToString:@"头像"] ? @"avatar" : ([key isEqualToString:@"生日"] ? @"birthday" : key)]);
    cell.textLabel
        .byText(key.jobsTr())
        .byTextCor(JobsLabelColor)
        .byFont(UIFontWeightRegularSize(16));
    cell.detailTextLabel
        .byText([key isEqualToString:@"头像"] ? @"" : self.profileValueMutDic[key])
        .byTextCor(JobsSecondaryLabelColor)
        .byFont(UIFontWeightRegularSize(14));
    if ([key isEqualToString:@"昵称"]) {
        NSString *detail = self.profileValueMutDic[key] ?: @"Eric";
        NSMutableAttributedString *attributedText = [NSMutableAttributedString.alloc
            initWithString:[NSString stringWithFormat:@"等级达到2级才能修改昵称 %@",detail]
                attributes:@{
                    NSFontAttributeName: UIFontWeightRegularSize(14),
                    NSForegroundColorAttributeName: JobsSystemRedColor
                }];
        [attributedText addAttribute:NSForegroundColorAttributeName
                              value:JobsSecondaryLabelColor
                              range:NSMakeRange(attributedText.length - detail.length, detail.length)];
        cell.detailTextLabel.byAttributedText(attributedText);
    }
    if ([key isEqualToString:@"头像"]) {
        CGFloat side = JobsOCProfileLength(tableView, 44);
        jobsMakeImageView(^(__kindof UIImageView * _Nullable imageView) {
            imageView
                .byImage(self.profileAvatar ?: @"Ani".img ?: @"person.crop.circle.fill".sys_img)
                .byTag(0x4A415641)
                .byContentMode(UIViewContentModeScaleAspectFill)
                .byBgColor(JobsTertiarySystemBackgroundColor)
                .byCornerRadius(side / 2)
                .byClipsToBounds(YES)
                .addOn(cell.contentView)
                .byAdd(^(MASConstraintMaker *make) {
                    make.right.equalTo(cell.contentView).offset(-JobsOCProfileLength(tableView, 16));
                    make.centerY.equalTo(cell.contentView);
                    make.size.mas_equalTo(CGSizeMake(side, side));
                });
        });
    };return cell;
}

#pragma mark —— UITableViewDelegate
-(CGFloat)tableView:(UITableView *)tableView
heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    NSString *key = self.profileSectionArr[indexPath.section][indexPath.row];
    return JobsOCProfileLength(tableView, [key isEqualToString:@"头像"] ? 72 : 52);
}

-(CGFloat)tableView:(UITableView *)tableView
heightForHeaderInSection:(NSInteger)section{
    return JobsOCProfileLength(tableView, section == 0 ? 4 : 8);
}

-(UIView *)tableView:(UITableView *)tableView
viewForHeaderInSection:(NSInteger)section{
    return jobsMakeView(^(__kindof UIView * _Nullable view) {
        view.byBgColor(JobsClearColor);
    });
}

-(void)tableView:(UITableView *)tableView
didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSString *key = self.profileSectionArr[indexPath.section][indexPath.row];
    if ([key isEqualToString:@"头像"]) {
        self.pickProfileAvatar();
    }else if ([key isEqualToString:@"性别"]){
        [self presentChoices:@[@"女",@"男",@"不想透露"]
                      forKey:key
                  atIndexPath:indexPath];
    }else if ([key isEqualToString:@"情感"]){
        [self presentChoices:@[@"已婚",@"单身",@"不想透露"]
                      forKey:key
                  atIndexPath:indexPath];
    }else if ([key isEqualToString:@"生日"]){
        self.showBirthdayPicker();
    }else{
        self.presentTextEditorForKey(key);
    }
}

#pragma mark —— LazyLoad
-(UITableView *)profileTableView{
    if (!_profileTableView) {
        @jobs_weakify(self)
        _profileTableView = jobsMakeTableViewByPlain(^(__kindof UITableView * _Nullable tableView) {
            @jobs_strongify(self)
            tableView
                .byDataSource(self)
                .byDelegate(self)
                .bySeparatorStyle(UITableViewCellSeparatorStyleSingleLine)
                .bySeparatorColor(JobsSeparatorColor)
                .byTableFooterView(jobsMakeView(^(UIView *object){}))
                .bySectionHeaderTopPadding(0)
                .byEstimatedSectionHeaderHeight(0)
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .byBgColor(self.traitCollection.userInterfaceIdiom == UIUserInterfaceIdiomPad ? JobsClearColor : JobsSystemGroupedBackgroundColor)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(JobsOCProfileLength(tableView, 5));
                    if (self.traitCollection.userInterfaceIdiom == UIUserInterfaceIdiomPad) {
                        make.centerX.equalTo(self.view);
                        make.left.greaterThanOrEqualTo(self.view.mas_safeAreaLayoutGuideLeft);
                        make.right.lessThanOrEqualTo(self.view.mas_safeAreaLayoutGuideRight);
                        make.width.mas_equalTo(760).priorityHigh();
                    }else{
                        make.left.right.equalTo(self.view);
                    }
                    make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
                });
        });
    };return _profileTableView;
}

-(NSDateFormatter *)birthdayFormatter{
    if (!_birthdayFormatter) {
        _birthdayFormatter = NSDateFormatter.new;
        _birthdayFormatter.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
        _birthdayFormatter.calendar = [NSCalendar calendarWithIdentifier:NSCalendarIdentifierGregorian];
        _birthdayFormatter.dateFormat = @"yyyy-MM-dd";
    }
    return _birthdayFormatter;
}

-(BRDatePickerView *)birthdayPicker{
    if (!_birthdayPicker) {
        @jobs_weakify(self)
        _birthdayPicker = jobsMakeBRDatePickerView(^(BRDatePickerView *picker) {
            picker.byTitle(@"选择年月日".jobsTr())
                .byAutoSelect(NO)
                .byPickerStyle(jobsMakeBRPickerStyle(^(BRPickerStyle *style) {
                    style.byPickerColor(JobsSecondarySystemGroupedBackgroundColor)
                        .byPickerTextColor(JobsLabelColor)
                        .bySeparatorColor(JobsSeparatorColor)
                        .byCancelBtnTitle(@"取消".jobsTr())
                        .byDoneBtnTitle(@"完成".jobsTr());
                }));
            picker.calendar = self.birthdayFormatter.calendar;
            picker.resultBlock = ^(NSDate *date, NSString *value) {
                @jobs_strongify(self)
                if (!self || !date) {
                    return;
                }
                self.profileValueMutDic[@"生日"] = [self.birthdayFormatter stringFromDate:date];
                self.saveProfileValues();
                NSIndexPath *indexPath = [NSIndexPath indexPathForRow:0 inSection:1];
                [self.profileTableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
            };
        });
    }
    return _birthdayPicker;
}

-(NSMutableDictionary<NSString *,NSString *> *)profileValueMutDic{
    if (!_profileValueMutDic) {
        _profileValueMutDic = @{
            @"昵称": @"Eric",
            @"性别": @"female",
            @"签名": @"This person left nothing behind",
            @"生日": @"2025-09-22",
            @"情感": @"secret",
            @"家乡": @"Mars",
            @"职业": @"product manager"
        }.mutableCopy;
    };return _profileValueMutDic;
}

-(NSArray<NSArray<NSString *> *> *)profileSectionArr{
    if (!_profileSectionArr) {
        _profileSectionArr = @[
            @[@"头像",@"昵称",@"性别",@"签名"],
            @[@"生日",@"情感",@"家乡",@"职业"]
        ];
    };return _profileSectionArr;
}

@end
