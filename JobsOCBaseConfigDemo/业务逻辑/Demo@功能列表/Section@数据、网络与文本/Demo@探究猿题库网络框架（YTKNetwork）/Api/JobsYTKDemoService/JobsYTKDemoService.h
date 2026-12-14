//
//  JobsYTKDemoService.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月24日，星期二.
//

#import <Foundation/Foundation.h>
#import <Network/Network.h>
#import <Network/NSURLSession+Network.h>

#if __has_include(<JobsBlock/JobsBlock.h>)
#import <JobsBlock/JobsBlock.h>
#else
#import "JobsBlock.h"
#endif

#if __has_include(<YTKNetwork/YTKNetwork.h>)
#import <YTKNetwork/YTKNetwork.h>
#else
#import "YTKNetwork.h"
#endif

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, JobsYTKDemoVerb) {
    JobsYTKDemoVerbGET,
    JobsYTKDemoVerbPOST,
    JobsYTKDemoVerbPUT,
    JobsYTKDemoVerbDELETE,
    JobsYTKDemoVerbPATCH,
    JobsYTKDemoVerbHEAD,
    JobsYTKDemoVerbOPTIONS,
    JobsYTKDemoVerbCONNECT,
    JobsYTKDemoVerbTRACE
};

FOUNDATION_EXPORT NSString *JobsYTKDemoVerbName(JobsYTKDemoVerb verb);
FOUNDATION_EXPORT NSString *JobsYTKDemoEndpointDescription(JobsYTKDemoVerb verb);
FOUNDATION_EXPORT void JobsYTKDemoInstallConnectTransport(NSURLSessionConfiguration *configuration);

typedef void (^JobsYTKDemoCompletion)(NSArray<NSDictionary<NSString *, id> *> *results,
                                     NSError * _Nullable error);

@interface JobsYTKDemoRun : NSObject

/// 主线程取消任务。取消后不会再调用完成回调。
-(jobsByVoidBlock)cancel;

@end

@interface JobsYTKDemoService : NSObject

/// 在主线程启动两步接力。第二步参数来自第一步的响应。
+(JobsYTKDemoRun *)runRelayForVerb:(JobsYTKDemoVerb)verb
                       completion:(JobsYTKDemoCompletion)completion;

/// 在主线程启动两个独立请求。两个结果按请求顺序返回。
+(JobsYTKDemoRun *)runParallelForVerb:(JobsYTKDemoVerb)verb
                          completion:(JobsYTKDemoCompletion)completion;

@end

NS_ASSUME_NONNULL_END
