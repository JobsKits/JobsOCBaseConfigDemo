//
//  JobsOCMediaSourceSheetViewController.m
//  JobsOCMediaSourceSheet
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCMediaSourceSheetViewController.h"

#if __has_include(<Masonry/Masonry.h>)
#import <Masonry/Masonry.h>
#else
#import "Masonry.h"
#endif

@interface JobsOCMediaSourceSheetViewController ()

@property (nonatomic, copy) NSString *libraryTitle;
@property (nonatomic, copy) NSString *cameraTitle;
@property (nonatomic, copy, nullable) NSString *cameraSubtitle;
@property (nonatomic, copy) NSString *cancelTitle;
@property (nonatomic, copy) void (^selection)(JobsOCMediaSource source);
@property (nonatomic, strong) UIControl *backdrop;
@property (nonatomic, strong) UIView *sheetSurface;
@property (nonatomic, strong) UIStackView *panel;

@end

@implementation JobsOCMediaSourceSheetViewController

+ (BOOL)presentFrom:(UIViewController *)presenter
       libraryTitle:(NSString *)libraryTitle
        cameraTitle:(NSString *)cameraTitle
        cancelTitle:(NSString *)cancelTitle
          selection:(void (^)(JobsOCMediaSource source))selection {
    return [self presentFrom:presenter
                libraryTitle:libraryTitle
                 cameraTitle:cameraTitle
              cameraSubtitle:nil
                 cancelTitle:cancelTitle
                   selection:selection];
}

+ (BOOL)presentFrom:(UIViewController *)presenter
       libraryTitle:(NSString *)libraryTitle
        cameraTitle:(NSString *)cameraTitle
     cameraSubtitle:(NSString * _Nullable)cameraSubtitle
        cancelTitle:(NSString *)cancelTitle
          selection:(void (^)(JobsOCMediaSource source))selection {
    if (!presenter.viewIfLoaded.window || presenter.presentedViewController) {
        return NO;
    }
    JobsOCMediaSourceSheetViewController *sheet = [[self alloc] init];
    sheet.libraryTitle = libraryTitle;
    sheet.cameraTitle = cameraTitle;
    sheet.cameraSubtitle = cameraSubtitle;
    sheet.cancelTitle = cancelTitle;
    sheet.selection = selection;
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    [presenter presentViewController:sheet animated:NO completion:nil];
    return YES;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    self.view.accessibilityViewIsModal = YES;
    [self.view addSubview:self.backdrop];
    // 面板与底部安全区作为同一表面移动，遮罩固定在全屏容器内。
    self.sheetSurface = [[UIView alloc] init];
    self.sheetSurface.alpha = 0;
    [self.view addSubview:self.sheetSurface];
    UIView *bottomFill = [[UIView alloc] init];
    bottomFill.backgroundColor = [self rowColor];
    [self.sheetSurface addSubview:bottomFill];
    [self.sheetSurface addSubview:self.panel];
    [self.backdrop mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    [self.sheetSurface mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
    }];
    [self.panel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.sheetSurface);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];
    [bottomFill mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.sheetSurface);
        make.top.equalTo(self.panel.mas_bottom);
    }];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if (!self.selection) {
        return;
    }
    [self.view layoutIfNeeded];
    BOOL reduceMotion = UIAccessibilityIsReduceMotionEnabled();
    if (!reduceMotion) {
        self.sheetSurface.transform = [self offscreenTransform];
    }
    [UIView animateWithDuration:reduceMotion ? 0 : 0.24
                          delay:0
                        options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionCurveEaseInOut
                     animations:^{
        self.backdrop.alpha = 1;
        self.sheetSurface.alpha = 1;
        self.sheetSurface.transform = CGAffineTransformIdentity;
    } completion:^(BOOL finished) {
        if (finished && self.selection) {
            UIAccessibilityPostNotification(UIAccessibilityScreenChangedNotification, nil);
        }
    }];
}

- (CGAffineTransform)offscreenTransform {
    return CGAffineTransformMakeTranslation(0, CGRectGetHeight(self.sheetSurface.bounds));
}

- (UIControl *)backdrop {
    if (!_backdrop) {
        _backdrop = [[UIControl alloc] init];
        _backdrop.backgroundColor = [UIColor.blackColor colorWithAlphaComponent:0.48];
        _backdrop.alpha = 0;
        _backdrop.accessibilityElementsHidden = YES;
        [_backdrop addTarget:self action:@selector(cancel) forControlEvents:UIControlEventTouchUpInside];
    }
    return _backdrop;
}

- (UIStackView *)panel {
    if (!_panel) {
        UIButton *camera = [self buttonWithTitle:[@"📷 " stringByAppendingString:self.cameraTitle]
                                        subtitle:self.cameraSubtitle
                                          source:JobsOCMediaSourceCamera
                                      identifier:@"jobs.mediaSource.camera"];
        UIButton *library = [self buttonWithTitle:self.libraryTitle
                                         subtitle:nil
                                           source:JobsOCMediaSourceLibrary
                                       identifier:@"jobs.mediaSource.library"];
        UIButton *cancel = [self buttonWithTitle:self.cancelTitle
                                        subtitle:nil
                                          source:JobsOCMediaSourceCancel
                                      identifier:@"jobs.mediaSource.cancel"];
        UIView *separator = [[UIView alloc] init];
        separator.backgroundColor = [self separatorColor];
        [separator mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(0.5);
        }];
        UIStackView *sources = [[UIStackView alloc] initWithArrangedSubviews:@[camera, separator, library]];
        sources.axis = UILayoutConstraintAxisVertical;

        _panel = [[UIStackView alloc] initWithArrangedSubviews:@[sources, cancel]];
        _panel.axis = UILayoutConstraintAxisVertical;
        _panel.spacing = 8;
        _panel.backgroundColor = [self separatorColor];
        _panel.layer.cornerRadius = 10;
        _panel.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
        _panel.clipsToBounds = YES;
        _panel.accessibilityIdentifier = @"jobs.mediaSource.sheet";
    }
    return _panel;
}

- (UIButton *)buttonWithTitle:(NSString *)title
                      subtitle:(nullable NSString *)subtitle
                        source:(JobsOCMediaSource)source
                    identifier:(NSString *)identifier {
    UIButtonConfiguration *configuration = UIButtonConfiguration.plainButtonConfiguration;
    configuration.title = title;
    configuration.subtitle = subtitle;
    configuration.titleAlignment = UIButtonConfigurationTitleAlignmentCenter;
    configuration.titleLineBreakMode = NSLineBreakByWordWrapping;
    configuration.subtitleLineBreakMode = NSLineBreakByWordWrapping;
    configuration.titlePadding = 3;
    configuration.contentInsets = NSDirectionalEdgeInsetsMake(10, 16, 10, 16);
    configuration.baseForegroundColor = UIColor.whiteColor;
    configuration.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *attributes) {
        NSMutableDictionary *updated = attributes.mutableCopy;
        updated[NSFontAttributeName] = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
        return updated;
    };
    configuration.subtitleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *attributes) {
        NSMutableDictionary *updated = attributes.mutableCopy;
        updated[NSFontAttributeName] = [UIFont preferredFontForTextStyle:UIFontTextStyleFootnote];
        updated[NSForegroundColorAttributeName] = [UIColor colorWithWhite:0.6 alpha:1];
        return updated;
    };
    UIBackgroundConfiguration *background = UIBackgroundConfiguration.clearConfiguration;
    background.backgroundColor = [self rowColor];
    configuration.background = background;

    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.configuration = configuration;
    button.contentHorizontalAlignment = UIControlContentHorizontalAlignmentCenter;
    button.accessibilityLabel = title;
    button.accessibilityValue = subtitle;
    button.tag = source;
    button.accessibilityIdentifier = identifier;
    [button addTarget:self action:@selector(selectSource:) forControlEvents:UIControlEventTouchUpInside];
    CGFloat minHeight = 55;
    if (source == JobsOCMediaSourceCancel) {
        minHeight = 60;
    } else if (subtitle.length) {
        minHeight = 65;
    }
    [button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@(minHeight));
    }];
    return button;
}

- (UIColor *)rowColor {
    return [UIColor colorWithWhite:42.0 / 255.0 alpha:1];
}

- (UIColor *)separatorColor {
    return [UIColor colorWithWhite:30.0 / 255.0 alpha:1];
}

- (void)selectSource:(UIButton *)button {
    [self finish:(JobsOCMediaSource)button.tag];
}

- (void)cancel {
    [self finish:JobsOCMediaSourceCancel];
}

- (BOOL)accessibilityPerformEscape {
    [self cancel];
    return YES;
}

- (void)finish:(JobsOCMediaSource)source {
    void (^selection)(JobsOCMediaSource) = self.selection;
    if (!selection) {
        return;
    }
    self.selection = nil;
    BOOL reduceMotion = UIAccessibilityIsReduceMotionEnabled();
    [UIView animateWithDuration:reduceMotion ? 0 : 0.22
                          delay:0
                        options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionCurveEaseInOut
                     animations:^{
        self.backdrop.alpha = 0;
        self.sheetSurface.alpha = 0;
        if (!reduceMotion) {
            self.sheetSurface.transform = [self offscreenTransform];
        }
    } completion:^(BOOL finished) {
        [self dismissViewControllerAnimated:NO completion:^{
            selection(source);
        }];
    }];
}

@end
