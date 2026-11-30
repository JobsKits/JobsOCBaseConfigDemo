//
//  JobsAppDoorContentView.h
//  JobsAppDoor
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#ifndef JOBS_HEADER_GUARD_JOBSAPPDOORCONTENTVIEW_5F125A14FE
#define JOBS_HEADER_GUARD_JOBSAPPDOORCONTENTVIEW_5F125A14FE

#import <UIKit/UIKit.h>

#if __has_include(<JobsBlock/JobsBlock.h>)
#import <JobsBlock/JobsBlock.h>
#else
#import "JobsBlock.h"
#endif
#import <JobsOCTools/JobsOCTools.h>
#import <JobsAppDoor/BaseContentView.h>
#import <JobsAppDoor/JobsAppDoorConfig.h>
#import <JobsAppDoor/JobsAppDoorInputViewBaseStyle.h>

#if __has_include(<JobsOCProtocols/JobsBaseProtocolHeader.h>)
#import <JobsOCProtocols/JobsBaseProtocolHeader.h>
#else
#import "JobsBaseProtocolHeader.h"
#endif

#if __has_include(<JobsLanMgr/JobsLanMgr.h>)
#import <JobsLanMgr/JobsLanMgr.h>
#else
#import "JobsLanMgr.h"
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

#if __has_include(<JobsOCDefs/JobsDefines.h>)
#import <JobsOCDefs/JobsDefines.h>
#else
#import "JobsDefines.h"
#endif

#if __has_include(<JobsOCDSL/JobsOCDSL.h>)
#import <JobsOCDSL/JobsOCDSL.h>
#else
#import "JobsOCDSL.h"
#endif

NS_ASSUME_NONNULL_BEGIN

@interface JobsAppDoorContentView : BaseContentView

Prop_strong()NSMutableArray <JobsAppDoorInputViewBaseStyle *>*loginDoorInputViewBaseStyleMutArr;
Prop_strong()NSMutableArray <JobsAppDoorInputViewBaseStyle *>*registerDoorInputViewBaseStyleMutArr;
Prop_strong()JobsAppDoorModel *appDoorModel;/// 网络请求的传入参数
Prop_strong()JobsAppDoorConfig *configuration;
-(JobsRetJobsAppDoorContentViewByInputViewsBlock _Nonnull)byLoginDoorInputViewBaseStyleMutArr;
-(JobsRetJobsAppDoorContentViewByInputViewsBlock _Nonnull)byRegisterDoorInputViewBaseStyleMutArr;
-(JobsRetJobsAppDoorContentViewByModelBlock _Nonnull)byAppDoorModel;
-(JobsRetJobsAppDoorContentViewByConfigBlock _Nonnull)byConfiguration;
/// 获取存储按钮
-(JobsRetBtnByVoidBlock _Nonnull)getStoreCodeBtn;
/// 去登录【外部调用】
-(jobsByVoidBlock _Nonnull)animationToLogin;
/// 去注册【外部调用】
-(jobsByVoidBlock _Nonnull)animationToRegister;

// JOBS_PROPERTY_DSL_DECLARATION_AUTOGEN_BEGIN JobsAppDoorContentView
-(JobsRetJobsAppDoorContentViewByRACCompoundDisposableBlock _Nonnull)bySendBtnEnableDisposable;
-(JobsRetJobsAppDoorContentViewByRACDisposableBlock _Nonnull)byVerificationCodeBtnEnableDisposable;
// JOBS_PROPERTY_DSL_DECLARATION_AUTOGEN_END JobsAppDoorContentView
@end

typedef NS_ENUM(NSInteger, JobsAuthCardMode) {
    JobsAuthCardModeLogin,
    JobsAuthCardModeRegister,
    JobsAuthCardModeRecovery,
};

/// Local form shared by authentication hosts. Account operations are supplied by the host.
API_AVAILABLE(ios(13.0))
@interface JobsAuthCardView : UIView

@property (nonatomic) JobsAuthCardMode mode;
@property (nonatomic) NSUInteger minimumRegistrationPasswordLength;
@property (nonatomic, copy, nullable) NSString *suggestedUsername;
@property (nonatomic, getter=isRememberPasswordSelected) BOOL rememberPasswordSelected;
@property (nonatomic, readonly, nullable) UITextField *focusedField;
@property (nonatomic, copy, nullable) void (^onSubmit)(
    JobsAuthCardMode mode, NSString *username, NSString *password, BOOL rememberPassword);
@property (nonatomic, copy, nullable) void (^onRememberChanged)(BOOL rememberPassword);

- (void)showFeedback:(nullable NSString *)message isError:(BOOL)isError;

@end

NS_ASSUME_NONNULL_END
#endif /* JOBS_HEADER_GUARD_JOBSAPPDOORCONTENTVIEW_5F125A14FE */
