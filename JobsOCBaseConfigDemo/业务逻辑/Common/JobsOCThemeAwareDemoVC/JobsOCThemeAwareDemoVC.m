//
//  JobsOCThemeAwareDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCThemeAwareDemoVC.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

void JobsOCBindAsyncDemoLabelColor(JobsAsyncUIKitLabel *label) {
    /// Core Text uses the palette color captured for each render pass.
    [JobsThemeCenter.shared bindObject:label slot:@"asyncDemo.textColor" apply:^(JobsAsyncUIKitLabel *label, JobsThemeCenter *center) {
        UIColor *color = center.resolvedColorForKey(JobsThemeColorKeyTextPrimary);
        if (![label.textColor isEqual:color]) {
            label.textColor = color;
        }
    }];
}

@implementation JobsOCThemeAwareDemoVC

- (void)viewDidLoad {
    [self jobs_applyEffectiveAppearance];
    [super viewDidLoad];
    self.view.byBgColor(JobsSystemGroupedBackgroundColor);
    [NSNotificationCenter.defaultCenter addObserver:self
                                           selector:@selector(jobs_updateEffectiveAppearance:)
                                               name:JobsThemeDidChangeNotification
                                             object:nil];
}

- (void)jobs_updateEffectiveAppearance:(NSNotification *)notification {
    [self jobs_applyEffectiveAppearance];
}

- (void)jobs_applyEffectiveAppearance {
    JobsThemeCenter *theme = JobsThemeCenter.shared;
    // 系统控件和异步绘制按当前页面的实际外观重新解析色值。
    self.overrideUserInterfaceStyle = theme.isFollowingSystem
        ? UIUserInterfaceStyleUnspecified
        : (theme.isDarkMode ? UIUserInterfaceStyleDark : UIUserInterfaceStyleLight);
}

- (void)presentViewController:(UIViewController *)viewControllerToPresent
                     animated:(BOOL)animated
                   completion:(void (^ _Nullable)(void))completion {
    if (viewControllerToPresent.overrideUserInterfaceStyle == UIUserInterfaceStyleUnspecified) {
        viewControllerToPresent.overrideUserInterfaceStyle = self.overrideUserInterfaceStyle;
    }
    [super presentViewController:viewControllerToPresent animated:animated completion:completion];
}

@end
