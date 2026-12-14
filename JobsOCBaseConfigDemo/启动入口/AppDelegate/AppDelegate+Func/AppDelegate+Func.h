//
//  AppDelegate+Func.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#if DEBUG
#import "JobsDebugPanelDemoVC.h"
#if __has_include(<JobsDebugPanel/JobsDebugPanel.h>)
#import <JobsDebugPanel/JobsDebugPanel.h>
#else
#import "JobsDebugPanel.h"
#endif
#endif

#import "AppDelegate.h"
#import "JobsYTKDemoService.h"
#import "AppDelegate+TabBarCtr.h"
#import "ViewController@1.h"
#import "JobsOCDeviceGuardLaunchGate.h"
//#import "SceneDelegate.h"
#import "NSObject+UserInfo.h"
@import CocoaLumberjack;
#if DEBUG
//#if __has_include(<DoraemonManager/DoraemonManager.h>)
//#import <DoraemonKit/DoraemonManager.h>
//#else
//#import "DoraemonManager.h"
//#endif
#endif
/// 检查联网情况

#if __has_include(<GKNavigationBar/GKNavigationBar.h>)
#import <GKNavigationBar/GKNavigationBar.h>
#else
#import "GKNavigationBar.h"
#endif

#if __has_include(<IQKeyboardManager/IQKeyboardManager.h>)
#import <IQKeyboardManager/IQKeyboardManager.h>
#else
#import "IQKeyboardManager.h"
#endif

#if __has_include(<KTVHTTPCache/KTVHTTPCache.h>)
#import <KTVHTTPCache/KTVHTTPCache.h>
#else
#import "KTVHTTPCache.h"
#endif

#if __has_include(<Reachability/Reachability.h>)
#import <Reachability/Reachability.h>
#else
#import "Reachability.h"
#endif

#if __has_include(<TABAnimated/TABAnimated.h>)
#import <TABAnimated/TABAnimated.h>
#else
#import "TABAnimated.h"
#endif

#if __has_include(<JobsByOCPods/JobsByOCPods.h>)
#import <JobsByOCPods/JobsByOCPods.h>
#else
#import "JobsByOCPods.h"
#endif

#if __has_include(<JobsMakes/JobsMakes.h>)
#import <JobsMakes/JobsMakes.h>
#else
#import "JobsMakes.h"
#endif

#if __has_include(<JobsNavBar/JobsNavBarHeader.h>)
#import <JobsNavBar/JobsNavBarHeader.h>
#else
#import "JobsNavBarHeader.h"
#endif

#if __has_include(<JobsOCDSL/JobsOCDSL.h>)
#import <JobsOCDSL/JobsOCDSL.h>
#else
#import "JobsOCDSL.h"
#endif

#if __has_include(<JobsOCKeyboardMgr/JobsOCKeyboardMgr.h>)
#import <JobsOCKeyboardMgr/JobsOCKeyboardMgr.h>
#else
#import "JobsOCKeyboardMgr.h"
#endif

#if __has_include(<JobsOCSplash/JobsOCSplash.h>)
#import <JobsOCSplash/JobsOCSplash.h>
#else
#import "JobsOCSplash.h"
#endif

#if __has_include(<JobsOCTools/JobsOCTools.h>)
#import <JobsOCTools/JobsOCTools.h>
#else
#import "JobsOCTools.h"
#endif

#if __has_include(<ReachabilityExtra/ReachabilityExtra.h>)
#import <ReachabilityExtra/ReachabilityExtra.h>
#else
#import "ReachabilityExtra.h"
#endif

#if __has_include(<JobsBlock/JobsBlock.h>)
#import <JobsBlock/JobsBlock.h>
#else
#import "JobsBlock.h"
#endif

#if __has_include(<JobsOCDefs/JobsDefines.h>)
#import <JobsOCDefs/JobsDefines.h>
#else
#import "JobsDefines.h"
#endif

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSURL * _Nullable JobsOCSplashBundledVideoURL(void);

@interface AppDelegate (Func)
<
UNUserNotificationCenterDelegate
>

#pragma mark —— 启动调用功能
+(jobsByVoidBlock _Nonnull)launchFunc1;
-(jobsByVoidBlock _Nonnull)launchFunc2;
#pragma mark —— 开屏广告
/// 配置当前 Scene 的启动窗口，开屏结束或未开启时安装首页。
-(jobsByWindowBlock _Nonnull)makeJobsLaunchAdConfig;
#pragma mark —— YTKNetworkConfig
-(jobsByVoidBlock _Nonnull)YTKNetworkConfig;
#pragma mark —— 欢迎引导页面
-(jobsByVoidBlock _Nonnull)guide;
#pragma mark —— 存取用户信息Demo
-(jobsByVoidBlock _Nonnull)saveAndReadUserInfoDemo;
#pragma mark —— 读取Plist配置文件
-(jobsByVoidBlock _Nonnull)readPlistConfig;
#pragma mark —— 全局配置 TABAnimated
-(jobsByVoidBlock _Nonnull)makeTABAnimatedConfig;
#pragma mark —— 全局配置键盘
-(jobsByVoidBlock _Nonnull)makeJobsOCKeyboardMgrConfig;
-(jobsByVoidBlock _Nonnull)makeIQKeyboardManagerConfig;
#pragma mark —— 全局配置GKNavigationBar
-(jobsByVoidBlock _Nonnull)makeGKNavigationBarConfig;
#pragma mark —— 本地推送通知
-(jobsByVoidBlock _Nonnull)localNotifications;
#pragma mark —— 网络环境监测
-(jobsByVoidBlock _Nonnull)makeReachabilityConfig;

@end

NS_ASSUME_NONNULL_END
