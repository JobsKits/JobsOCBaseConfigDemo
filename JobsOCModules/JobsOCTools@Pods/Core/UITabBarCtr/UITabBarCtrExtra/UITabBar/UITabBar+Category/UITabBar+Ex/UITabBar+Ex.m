//
//  UITabBar+Ex.m
//  JobsOCTools
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "UITabBar+Ex.h"

@implementation UITabBar (Ex)

/// 移除系统的 UITabBarButton
-(jobsByVoidBlock _Nonnull)deleteUITabBarButton{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        for (UIView *childView in self.subviews) {
            if ([childView isKindOfClass:UIControl.class]) {//UITabBarButton
                [childView removeFromSuperview];
            }
        }
    };
}

-(LOTAnimationView *_Nullable)addLottieImage:(NSUInteger)index lottieName:(NSString *_Nullable)lottieName{
    // lottieName 存在才对LOTAnimationView及其相关控件进行创建
    LOTAnimationView *lottieView = nil;
    if (isValue(lottieName) && lottieName) {
#if defined(SWIFTPM_MODULE_BUNDLE)
        NSString *resourceName = [lottieName componentsSeparatedByString:@"."].firstObject;
        if ([SWIFTPM_MODULE_BUNDLE URLForResource:resourceName withExtension:@"json"]) {
            lottieView = [LOTAnimationView animationNamed:lottieName inBundle:SWIFTPM_MODULE_BUNDLE];
        }
#endif
        lottieView = lottieView ?: [LOTAnimationView animationNamed:lottieName];
        lottieView.addOn(self);
        lottieView.byUserInteractionEnabled(NO);
        lottieView.byContentMode(UIViewContentModeScaleAspectFit);
        lottieView.byTag(888 + index);
        lottieView.byBgColor(JobsYellowColor);
    };return lottieView;
}

-(jobsByNSIntegerBlock _Nonnull)animationLottieImageBy{
    @jobs_weakify(self)
    return ^(NSInteger index){
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        self.stopAnimationAllLottieView();
        LOTAnimationView *lottieView = [self viewWithTag:888 + index];
        if (lottieView && [lottieView isKindOfClass:LOTAnimationView.class]) {
            lottieView.animationProgress = 0;
            [lottieView play];
        }
    };
}

-(jobsByVoidBlock _Nonnull)stopAnimationAllLottieView{
    @jobs_weakify(self)
    return ^(){
        @jobs_strongify(self)
        for (int i = 0; i < self.items.count; i++) {
            LOTAnimationView *lottieView = [self viewWithTag:888 + i];
            if (lottieView && [lottieView isKindOfClass:LOTAnimationView.class]) {
                [lottieView stop];
            }
        }
    };
}

@end
