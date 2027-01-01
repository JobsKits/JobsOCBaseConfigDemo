//
//  JobsOCCallCenter.h
//  JobsOCCallKit
//
//  Created by Jobs on 2026年12月25日，星期五.
//

#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>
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
#import "JobsOCIncomingCall.h"

NS_ASSUME_NONNULL_BEGIN

@class JobsOCCallCenter;

typedef NS_ENUM(NSInteger, JobsOCCallEndReason) {
    JobsOCCallEndReasonFailed,
    JobsOCCallEndReasonRemoteEnded,
    JobsOCCallEndReasonUnanswered,
    JobsOCCallEndReasonAnsweredElsewhere,
    JobsOCCallEndReasonDeclinedElsewhere
};

/// 主线程回调。业务对象自行持有中心并处理授权、信令和音视频。
@protocol JobsOCCallHost <NSObject>

/// 只做同步本地解析。返回 nil 的必报通知会匿名上报并立即结束。
- (nullable JobsOCIncomingCall *)callCenter:(JobsOCCallCenter *)center
                                decodePush:(NSDictionary *)payload;
- (void)callCenter:(JobsOCCallCenter *)center
    didChangeToken:(nullable NSData *)token;
- (void)callCenter:(JobsOCCallCenter *)center
         didReport:(JobsOCIncomingCall *)call
             error:(nullable NSError *)error;
- (void)callCenter:(JobsOCCallCenter *)center
            answer:(NSUUID *)callID
        completion:(jobsByBOOLBlock)completion;
- (void)callCenter:(JobsOCCallCenter *)center
               end:(NSUUID *)callID
        completion:(jobsByBOOLBlock)completion;
- (void)callCenter:(JobsOCCallCenter *)center
      audioSession:(AVAudioSession *)session
            active:(BOOL)active;
- (void)callCenter:(JobsOCCallCenter *)center
      didTerminate:(NSUUID *)callID;

@end

/// 每个宿主保留一个实例。所有入口在主线程使用，业务动作可从任意线程回调。
@interface JobsOCCallCenter : NSObject

/// 在注册 PushKit 前就绪。仅已签名且提供真实来电服务的宿主启用 registerForVoIP。
- (instancetype)initWithHost:(id<JobsOCCallHost>)host
             registerForVoIP:(BOOL)registerForVoIP;
- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

/// 前台信令入口。重复、繁忙或已终止均返回错误，回调不表示已接听。
- (void)reportIncomingCall:(JobsOCIncomingCall *)call
                completion:(void (^)(NSError * _Nullable error))completion;
/// 远端结束、已在别端接听、撤权或无应答。
- (void)endCall:(NSUUID *)callID
         reason:(JobsOCCallEndReason)reason;
/// 终止宿主管理的实例。重新注册需新建实例。
- (jobsByVoidBlock _Nonnull)stopCallCenter;

@end

NS_ASSUME_NONNULL_END
