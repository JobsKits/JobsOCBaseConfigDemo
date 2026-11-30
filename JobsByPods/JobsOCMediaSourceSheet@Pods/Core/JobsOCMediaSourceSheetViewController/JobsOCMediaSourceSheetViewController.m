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
@property (nonatomic, copy) NSString *cancelTitle;
@property (nonatomic, copy) void (^selection)(JobsOCMediaSource source);
@property (nonatomic, strong) UIControl *backdrop;
@property (nonatomic, strong) UIStackView *panel;

@end

@implementation JobsOCMediaSourceSheetViewController

+ (BOOL)presentFrom:(UIViewController *)presenter
       libraryTitle:(NSString *)libraryTitle
        cameraTitle:(NSString *)cameraTitle
        cancelTitle:(NSString *)cancelTitle
          selection:(void (^)(JobsOCMediaSource source))selection {
    if (!presenter.viewIfLoaded.window || presenter.presentedViewController) {
        return NO;
    }
    JobsOCMediaSourceSheetViewController *sheet = [[self alloc] init];
    sheet.libraryTitle = libraryTitle;
    sheet.cameraTitle = cameraTitle;
    sheet.cancelTitle = cancelTitle;
    sheet.selection = selection;
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    sheet.modalTransitionStyle = UIAccessibilityIsReduceMotionEnabled()
        ? UIModalTransitionStyleCrossDissolve : UIModalTransitionStyleCoverVertical;
    [presenter presentViewController:sheet animated:YES completion:nil];
    return YES;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    self.view.accessibilityViewIsModal = YES;
    [self.view addSubview:self.backdrop];
    [self.view addSubview:self.panel];
    [self.backdrop mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    [self.panel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.left.greaterThanOrEqualTo(self.view.mas_safeAreaLayoutGuideLeft).offset(16);
        make.right.lessThanOrEqualTo(self.view.mas_safeAreaLayoutGuideRight).offset(-16);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-12);
        make.width.lessThanOrEqualTo(@460);
        make.width.equalTo(self.view).offset(-32).priorityHigh();
    }];
}

- (UIControl *)backdrop {
    if (!_backdrop) {
        _backdrop = [[UIControl alloc] init];
        _backdrop.backgroundColor = [UIColor.blackColor colorWithAlphaComponent:0.44];
        _backdrop.accessibilityElementsHidden = YES;
        [_backdrop addTarget:self action:@selector(cancel) forControlEvents:UIControlEventTouchUpInside];
    }
    return _backdrop;
}

- (UIStackView *)panel {
    if (!_panel) {
        UIButton *library = [self buttonWithTitle:self.libraryTitle symbol:@"photo.on.rectangle"
                                           source:JobsOCMediaSourceLibrary identifier:@"jobs.mediaSource.library"];
        UIButton *camera = [self buttonWithTitle:self.cameraTitle symbol:@"camera"
                                          source:JobsOCMediaSourceCamera identifier:@"jobs.mediaSource.camera"];
        UIButton *cancel = [self buttonWithTitle:self.cancelTitle symbol:nil
                                          source:JobsOCMediaSourceCancel identifier:@"jobs.mediaSource.cancel"];
        UIView *separator = [[UIView alloc] init];
        separator.backgroundColor = UIColor.separatorColor;
        [separator mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(1 / UIScreen.mainScreen.scale);
        }];
        UIStackView *sources = [[UIStackView alloc] initWithArrangedSubviews:@[library, separator, camera]];
        sources.axis = UILayoutConstraintAxisVertical;
        sources.backgroundColor = UIColor.secondarySystemGroupedBackgroundColor;
        sources.layer.cornerRadius = 18;
        sources.clipsToBounds = YES;

        _panel = [[UIStackView alloc] initWithArrangedSubviews:@[sources, cancel]];
        _panel.axis = UILayoutConstraintAxisVertical;
        _panel.spacing = 10;
        _panel.accessibilityIdentifier = @"jobs.mediaSource.sheet";
    }
    return _panel;
}

- (UIButton *)buttonWithTitle:(NSString *)title
                       symbol:(nullable NSString *)symbol
                       source:(JobsOCMediaSource)source
                   identifier:(NSString *)identifier {
    BOOL isCancel = source == JobsOCMediaSourceCancel;
    UIButtonConfiguration *configuration = isCancel
        ? UIButtonConfiguration.filledButtonConfiguration : UIButtonConfiguration.plainButtonConfiguration;
    configuration.cornerStyle = UIButtonConfigurationCornerStyleLarge;
    configuration.title = title;
    configuration.titleLineBreakMode = NSLineBreakByWordWrapping;
    configuration.contentInsets = NSDirectionalEdgeInsetsMake(16, 20, 16, 20);
    configuration.baseForegroundColor = isCancel ? UIColor.whiteColor : UIColor.labelColor;
    if (isCancel) {
        configuration.baseBackgroundColor = [UIColor colorWithRed:0.72 green:0.11 blue:0.18 alpha:1];
    } else {
        configuration.image = [UIImage systemImageNamed:symbol];
        configuration.imagePadding = 14;
    }

    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.configuration = configuration;
    button.contentHorizontalAlignment = isCancel ? UIControlContentHorizontalAlignmentCenter
                                                  : UIControlContentHorizontalAlignmentLeading;
    button.tag = source;
    button.accessibilityIdentifier = identifier;
    [button addTarget:self action:@selector(selectSource:) forControlEvents:UIControlEventTouchUpInside];
    return button;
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
    [self dismissViewControllerAnimated:YES completion:^{
        selection(source);
    }];
}

@end
