//
//  PicToStrStoreSubVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "PicToStrStoreSubVC.h"
#import "../../../../../../Common/App工具类/测试支持/JobsOCCoverageGestureProbe/JobsOCCoverageGestureProbe.h"

static NSUInteger const JobsPicToStrSaltIndex = 50;
static NSUInteger const JobsPicToStrPreviewLength = 1000;

static NSData *JobsPicToStrBase85Data(NSString *encoding) {
    NSUInteger length = encoding.length;
    if (!length || length % 5 == 1) {
        return nil;
    }

    NSMutableData *data = [NSMutableData dataWithCapacity:length / 5 * 4 + 3];
    for (NSUInteger offset = 0; offset < length; offset += 5) {
        NSUInteger count = MIN(5, length - offset);
        uint64_t value = 0;
        // 尾组补最大数字，且只读回编码字符数减一对应的原始字节。
        for (NSUInteger index = 0; index < 5; index++) {
            unichar character = index < count ? [encoding characterAtIndex:offset + index] : 'u';
            if (character < '!' || character > 'u') {
                return nil;
            }
            value = value * 85 + character - '!';
        }
        if (value > UINT32_MAX) {
            return nil;
        }
        uint32_t bytes = CFSwapInt32HostToBig((uint32_t)value);
        [data appendBytes:&bytes length:count - 1];
    }
    return data;
}

static NSString *JobsPicToStrEncode(UIImage *image, PicToStrStyle style) {
    NSString *encoding = nil;
    switch (style) {
        /// 十六进制。
        case PicToStrStyle_Hexadecimal:
            encoding = UIImage.hexStringByImage(image);
            break;
        /// Base16。
        case PicToStrStyle_Base16:
            encoding = UIImage.base16StringByImage(image);
            break;
        /// Base32。
        case PicToStrStyle_Base32:
            encoding = UIImage.base32StringByImage(image);
            break;
        /// Base64。
        case PicToStrStyle_Base64:
            encoding = UIImage.base64StringByImage(image);
            break;
        /// Base85。
        case PicToStrStyle_Base85:
            encoding = UIImage.base85StringByImage(image);
            break;
        /// MIME。
        case PicToStrStyle_MIME:
            encoding = UIImage.MIMEStringByImage(image);
            break;
    }
    if (!encoding.length) {
        return nil;
    }
    NSMutableString *salted = encoding.mutableCopy;
    [salted insertString:PicSalt atIndex:MIN(JobsPicToStrSaltIndex, salted.length)];
    return salted.copy;
}

static UIImage *JobsPicToStrDecode(NSString *salted, PicToStrStyle style) {
    if (salted.length <= PicSalt.length) {
        return nil;
    }
    NSUInteger saltIndex = MIN(JobsPicToStrSaltIndex, salted.length - PicSalt.length);
    NSRange saltRange = NSMakeRange(saltIndex, PicSalt.length);
    if (![[salted substringWithRange:saltRange] isEqualToString:PicSalt]) {
        return nil;
    }
    NSString *encoding = [salted stringByReplacingCharactersInRange:saltRange withString:@""];
    switch (style) {
        /// 十六进制。
        case PicToStrStyle_Hexadecimal:
            return UIImage.imageByHexString(encoding);
        /// Base16。
        case PicToStrStyle_Base16:
            return UIImage.imageByBase16String(encoding);
        /// Base32。
        case PicToStrStyle_Base32:
            return UIImage.imageByBase32String(encoding);
        /// Base64。
        case PicToStrStyle_Base64:
            return UIImage.imageByBase64String(encoding);
        /// Base85。
        case PicToStrStyle_Base85:
            {
            NSData *data = JobsPicToStrBase85Data(encoding);
            return data ? [UIImage imageWithData:data] : nil;
        }
        /// MIME。
        case PicToStrStyle_MIME:
            return UIImage.imageByMIMEString(encoding);
    }
    return nil;
}

static UIImage *JobsPicToStrThumbnail(UIImage *image) {
    CGSize size = image.size;
    CGFloat largestSide = MAX(size.width, size.height);
    if (largestSide <= 42) {
        return image;
    }
    CGFloat scale = 42 / largestSide;
    CGSize targetSize = CGSizeMake(MAX(1, round(size.width * scale)), MAX(1, round(size.height * scale)));
    return image.dw_RescaleImageToSize(targetSize);
}

@interface PicToStrStoreSubVC () <PHPickerViewControllerDelegate>

Prop_strong()BaseButton *btn_1;
Prop_strong()BaseButton *btn_2;
Prop_strong()NSMutableArray<UIImage *> *photosImageMutArr;
Prop_copy()NSString *encodedImageString;
Prop_assign()BOOL processingImage;

-(jobsByVoidBlock _Nonnull)choosePhoto;
-(jobsByVoidBlock _Nonnull)decodeImage;
-(JobsRetButtonByClickBlocks _Nonnull)makeActionButton;

@end

// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_BEGIN PicToStrStoreSubVC
@interface PicToStrStoreSubVC (JobsPropertyDSLSetterAutogen_dbddd7dc27)
-(void)setPhotosImageMutArr:(NSMutableArray <UIImage *>* _Nullable)data;
@end
// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_END PicToStrStoreSubVC

@implementation PicToStrStoreSubVC

- (void)dealloc{
    JobsRemoveNotification(self);
    JobsLog(@"%@",JobsLocalFunc);
}

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(PicToStrStoreSubVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byTextCor(JobsLabelColor).byText(data.attributedTitle.string);
            })
            .byBgCor(JobsSystemBackgroundColor)
            .byNavBgCor(JobsSystemBackgroundColor)
            .byNavBgImage(nil);
    };
}

- (void)viewDidLoad {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(PicToStrStoreSubVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        [super viewDidLoad];
        self.view.byBgColor(JobsSystemBackgroundColor);
        self.makeNavByAlpha(1);
        self.btn_1.byAlpha(1);
        self.btn_2.byAlpha(1);
        self.textView.byAlpha(1);
    };
}

-(jobsByVoidBlock _Nonnull)choosePhoto{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || self.presentedViewController || self.processingImage) {
            return;
        }
        PHPickerConfiguration *configuration = [PHPickerConfiguration.alloc init];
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
    if (![provider canLoadObjectOfClass:UIImage.class]) {
        @"图片加载失败".jobsTr().toast();
        return;
    }

    self.processingImage = YES;
    self.btn_1.byEnabled(NO);
    self.btn_2.byEnabled(NO);
    PicToStrStyle style = [self.viewModel.requestParams integerValue];
    @jobs_weakify(self)
    [provider loadObjectOfClass:UIImage.class completionHandler:^(id<NSItemProviderReading> object, NSError *error) {
        dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
            UIImage *image = [object isKindOfClass:UIImage.class] ? (UIImage *)object : nil;
            NSString *encoded = image ? JobsPicToStrEncode(image, style) : nil;
            dispatch_async(dispatch_get_main_queue(), ^{
                @jobs_strongify(self)
                if (!self) {
                    return;
                }
                self.processingImage = NO;
                self.btn_1.byEnabled(YES);
                self.btn_2.byEnabled(YES);
                if (!self.view.window) {
                    return;
                }
                if (!encoded.length) {
                    @"图片加载失败".jobsTr().toast();
                    return;
                }

                self.encodedImageString = encoded;
                self.btn_1.jobsResetBtnImage(JobsPicToStrThumbnail(image));
                self.btn_2.jobsResetBtnImage(@"photo".sys_img);
                NSUInteger count = MIN(JobsPicToStrPreviewLength, encoded.length);
                NSString *preview = [encoded substringToIndex:count];
                self.textView.byText([NSString stringWithFormat:@"%@\n%@%@", @"结果".jobsTr(), preview, count < encoded.length ? @"…" : @""]);
            });
        });
    }];
}

-(jobsByVoidBlock _Nonnull)decodeImage{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || self.processingImage) {
            return;
        }
        NSString *encoded = self.encodedImageString;
        if (!encoded.length) {
            @"请先编码图片".jobsTr().toast();
            return;
        }

        self.processingImage = YES;
        self.btn_1.byEnabled(NO);
        self.btn_2.byEnabled(NO);
        PicToStrStyle style = [self.viewModel.requestParams integerValue];
        dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
            UIImage *image = JobsPicToStrDecode(encoded, style);
            dispatch_async(dispatch_get_main_queue(), ^{
                @jobs_strongify(self)
                if (!self) {
                    return;
                }
                self.processingImage = NO;
                self.btn_1.byEnabled(YES);
                self.btn_2.byEnabled(YES);
                if (!self.view.window) {
                    return;
                }
                if (image) {
                    self.btn_2.jobsResetBtnImage(JobsPicToStrThumbnail(image));
                } else {
                    @"字符串解码转换失败".jobsTr().toast();
                }
            });
        });
    };
}

#pragma mark —— lazyLoad

-(JobsRetButtonByClickBlocks _Nonnull)makeActionButton{
    return ^UIButton *(jobsByBtnBlock action) {
        return BaseButton.jobsInit()
            .jobsResetBtnTitle(@"点击按钮".jobsTr())
            .jobsResetBtnTitleCor(JobsLabelColor)
            .jobsResetBtnTitleFont([UIFontMetrics.defaultMetrics scaledFontForFont:UIFontWeightSemiboldSize(17)])
            .jobsResetBtnSubTitleCor(JobsSecondaryLabelColor)
            .jobsResetBtnSubTitleFont([UIFontMetrics.defaultMetrics scaledFontForFont:UIFontWeightRegularSize(14)])
            .jobsResetBtnBgCor(JobsSecondarySystemBackgroundColor)
            .jobsResetImagePlacement(NSDirectionalRectEdgeLeading)
            .jobsResetImagePadding(12)
            .jobsResetTitlePadding(4)
            .jobsResetBtnCornerRadiusValue(12)
            .jobsUpdateButtonConfigurationBy(^(UIButtonConfiguration *configuration) {
                configuration.bySubtitleLineBreakMode(NSLineBreakByWordWrapping)
                    .byContentInsets(NSDirectionalEdgeInsetsMake(8, 16, 8, 16));
            })
            .onClickBy(action)
            .onLongPressGestureBy(^(id data) {
                JobsOCCoverageLongPressDelivered(data);
            });
    };
}

-(BaseButton *)btn_1{
    if (!_btn_1) {
        @jobs_weakify(self)
        _btn_1 = (BaseButton *)self.makeActionButton(^(UIButton *button) {
            @jobs_strongify(self)
            if (self.objBlock) {
                self.objBlock(button);
            }
            self.choosePhoto();
        })
            .jobsResetBtnImage(@"photo.on.rectangle".sys_img)
            .jobsResetBtnSubTitle(@"选取相册图片".jobsTr())
            .byAccessibilityIdentifier(@"jobs.imageString.choose")
            .addOn(self.view)
            .byAdd(^(MASConstraintMaker *make) {
                make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(12);
                make.left.equalTo(self.view.mas_safeAreaLayoutGuideLeft).offset(16);
                make.right.equalTo(self.view.mas_safeAreaLayoutGuideRight).offset(-16);
                make.height.mas_greaterThanOrEqualTo(64);
            });
    }
    JobsOCCoveragePrepareLongPressButton(_btn_1, @"jobs.coverage.longPress.PicToStrStoreSubVC.btn_1");
    return _btn_1;
}

-(BaseButton *)btn_2{
    if (!_btn_2) {
        @jobs_weakify(self)
        _btn_2 = (BaseButton *)self.makeActionButton(^(UIButton *button) {
            @jobs_strongify(self)
            if (self.objBlock) {
                self.objBlock(button);
            }
            self.decodeImage();
        })
            .jobsResetBtnImage(@"photo".sys_img)
            .jobsResetBtnSubTitle(@"编码转译成图片".jobsTr())
            .byAccessibilityIdentifier(@"jobs.imageString.decode")
            .addOn(self.view)
            .byAdd(^(MASConstraintMaker *make) {
                make.top.equalTo(self.btn_1.mas_bottom).offset(8);
                make.left.right.equalTo(self.btn_1);
                make.height.mas_greaterThanOrEqualTo(64);
            });
    }
    JobsOCCoveragePrepareLongPressButton(_btn_2, @"jobs.coverage.longPress.PicToStrStoreSubVC.btn_2");
    return _btn_2;
}

@synthesize textView = _textView;
-(UITextView *)textView{
    if (!_textView) {
        @jobs_weakify(self)
        _textView = jobsMakeTextView(^(UITextView *textView) {
            @jobs_strongify(self)
            textView.byText(@"暂无编码数据！！！".jobsTr())
                .byTextColor(JobsLabelColor)
                .byFont([UIFontMetrics.defaultMetrics scaledFontForFont:[UIFont monospacedSystemFontOfSize:13 weight:UIFontWeightRegular]])
                .byEditable(NO)
                .byBgColor(JobsSecondarySystemBackgroundColor)
                .byAccessibilityIdentifier(@"jobs.imageString.result")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.btn_2.mas_bottom).offset(12);
                    make.left.right.equalTo(self.btn_2);
                    make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-12);
                });
        });
    }
    return _textView;
}

// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_BEGIN PicToStrStoreSubVC
-(JobsRetPicToStrStoreSubVCByNSMutableArrayUIImageBlock _Nonnull)byPhotosImageMutArr{
    @jobs_weakify(self)
    return ^__kindof PicToStrStoreSubVC * _Nullable(NSMutableArray <UIImage *>* _Nullable data){
        @jobs_strongify(self)
        [self setPhotosImageMutArr:data];
        return self;
    };
}
// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_END PicToStrStoreSubVC

@end
