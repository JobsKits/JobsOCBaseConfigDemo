//
//  ViewController@1.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import <UIKit/UIKit.h>
#import "Demos.h"
#import "JobsUserInfoVC.h"
#import "JobsARKitDemoVC.h"
#import "JobsMicroAppDemoVC.h"
#import "JobsMicroSessionDemoVC.h"
#import "JobsMicroPlatformDemoVC.h"
#import "JobsMicroSandboxDemoVC.h"
#import "JobsMicroPWADemoVC.h"
#import "JobsOCRootFoldTableCell.h"
#import "JobsOCRecentDemosVC.h"
#import "JobsOCWorldClockVC.h"
#import "CoreDataVC.h"
#import "JobsMobileDBDemoVC.h"
#import "JobsRemoteDemoVC.h"
#import "JobsWCDBDemoVC.h"
#import "JobsObjectBoxDemoVC.h"
#import "JobsRustOCRDemoVC.h"

#if DEBUG
#import "JobsDebugPanelDemoVC.h"
#endif

#if __has_include(<JobsBaseUI/JobsBaseUI.h>)
#import <JobsBaseUI/JobsBaseUI.h>
#else
#import "JobsBaseUI.h"
#endif

#if __has_include(<JobsByOCPods/JobsByOCPods.h>)
#import <JobsByOCPods/JobsByOCPods.h>
#else
#import "JobsByOCPods.h"
#endif

#if __has_include(<JobsFuseAnimation/JobsFuseAnimation.h>)
#import <JobsFuseAnimation/JobsFuseAnimation.h>
#else
#import "JobsFuseAnimation.h"
#endif

#if __has_include(<JobsLanMgr/JobsLanMgr.h>)
#import <JobsLanMgr/JobsLanMgr.h>
#else
#import "JobsLanMgr.h"
#endif

#if __has_include(<JobsMakes/JobsMakes.h>)
#import <JobsMakes/JobsMakes.h>
#else
#import "JobsMakes.h"
#endif

#if __has_include(<JobsOCDSL/JobsOCDSL.h>)
#import <JobsOCDSL/JobsOCDSL.h>
#else
#import "JobsOCDSL.h"
#endif

#if __has_include(<JobsOCTimerMgr/JobsOCTimerMgr.h>)
#import <JobsOCTimerMgr/JobsOCTimerMgr.h>
#else
#import "JobsOCTimerMgr.h"
#endif

#if __has_include(<JobsRichTextUtils/JobsRichTextUtils.h>)
#import <JobsRichTextUtils/JobsRichTextUtils.h>
#else
#import "JobsRichTextUtils.h"
#endif

#if __has_include(<JobsSuspend/JobsSuspend.h>)
#import <JobsSuspend/JobsSuspend.h>
#else
#import "JobsSuspend.h"
#endif

#if __has_include(<JobsTimeUtils/JobsTimeUtils.h>)
#import <JobsTimeUtils/JobsTimeUtils.h>
#else
#import "JobsTimeUtils.h"
#endif

#if __has_include(<JobsViewPush/JobsViewPush.h>)
#import <JobsViewPush/JobsViewPush.h>
#else
#import "JobsViewPush.h"
#endif

#if __has_include(<JobsOCSearcher/JobsOCSearcher.h>)
#import <JobsOCSearcher/JobsOCSearcher.h>
#else
#import "JobsOCSearcher.h"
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

@interface ViewController_1 : BaseViewController <UITableViewDelegate,UITableViewDataSource>

-(void)jobsSetHomeSplashVisible:(BOOL)visible;

@end

NS_ASSUME_NONNULL_END
