//
//  UIViewController+BaseNavigationBar.h
//  JobsBaseUI
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#ifndef JOBS_HEADER_GUARD_UIVIEWCONTROLLER_BASENAVIGATIONBAR_BE6E5E2007
#define JOBS_HEADER_GUARD_UIVIEWCONTROLLER_BASENAVIGATIONBAR_BE6E5E2007

#pragma once

#import <objc/runtime.h>

#if __has_include(<JobsBlock/JobsBlock.h>)
#import <JobsBlock/JobsBlock.h>
#else
#import "JobsBlock.h"
#endif
#import <UIKit/UIKit.h>

#if __has_include(<GKNavigationBar/GKNavigationBar.h>)
#import <GKNavigationBar/GKNavigationBar.h>
#else
#import "GKNavigationBar.h"
#endif

#if __has_include(<JobsOCDefs/JobsDefines.h>)
#import <JobsOCDefs/JobsDefines.h>
#else
#import "JobsDefines.h"
#endif

NS_ASSUME_NONNULL_BEGIN

@interface UIViewController (BaseNavigationBar)

Prop_assign()BOOL isHiddenNavigationBar;

/// 独立设置页可以覆盖此属性以隐藏右侧快捷菜单，同时沿用导航栏主题。
Prop_assign(readonly)BOOL jobs_hidesDemoNavigationMenu;
/// Demo 子页面右侧的快捷菜单可合并主题及其它业务动作。
-(jobsByVoidBlock _Nonnull)jobs_ensureDemoThemeButton;
/// 显示 Demo 导航的主题选择菜单。
-(instancetype)jobs_presentThemeSelection;

@end

NS_ASSUME_NONNULL_END
#endif /* JOBS_HEADER_GUARD_UIVIEWCONTROLLER_BASENAVIGATIONBAR_BE6E5E2007 */
