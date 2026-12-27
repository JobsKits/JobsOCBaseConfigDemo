//
//  JobsOCIncomingCall.h
//  JobsOCCallKit
//
//  Created by Jobs on 2026年12月25日，星期五.
//

#import <Foundation/Foundation.h>
#if __has_include(<JobsOCDefs/JobsDefines.h>)
#import <JobsOCDefs/JobsDefines.h>
#else
#import "JobsDefines.h"
#endif

NS_ASSUME_NONNULL_BEGIN

/// UUID 来自业务信令，前台提示与 VoIP 推送使用同一个值。
@interface JobsOCIncomingCall : NSObject
Prop_copy(readonly) NSUUID *callID;
Prop_copy(readonly) NSString *name;
Prop_assign(readonly) BOOL video;

- (instancetype)initWithID:(NSUUID *)callID
                      name:(NSString *)name
                     video:(BOOL)video NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;
@end

NS_ASSUME_NONNULL_END
