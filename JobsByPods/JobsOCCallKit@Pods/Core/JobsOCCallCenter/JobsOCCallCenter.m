//
//  JobsOCCallCenter.m
//  JobsOCCallKit
//
//  Created by Jobs on 2026年12月25日，星期五.
//

#import "JobsOCCallCenter.h"
#import <CallKit/CallKit.h>
#import <PushKit/PushKit.h>

static CXCallEndedReason JobsSystemEndReason(JobsOCCallEndReason reason) {
    switch (reason) {
        case JobsOCCallEndReasonRemoteEnded: // 远端已挂断
            return CXCallEndedReasonRemoteEnded;
        case JobsOCCallEndReasonUnanswered: // 振铃超时
            return CXCallEndedReasonUnanswered;
        case JobsOCCallEndReasonAnsweredElsewhere: // 已在其他设备接听
            return CXCallEndedReasonAnsweredElsewhere;
        case JobsOCCallEndReasonDeclinedElsewhere: // 已在其他设备拒接
            return CXCallEndedReasonDeclinedElsewhere;
        case JobsOCCallEndReasonFailed: // 本机异常
            return CXCallEndedReasonFailed;
    }
    return CXCallEndedReasonFailed;
}

@interface JobsOCCallCenter () <CXProviderDelegate, PKPushRegistryDelegate>
Prop_weak(nullable) id<JobsOCCallHost> host;
Prop_strong() CXProvider *provider;
Prop_strong(nullable) PKPushRegistry *registry;
Prop_strong(nullable) JobsOCIncomingCall *current;
Prop_strong() NSMutableOrderedSet<NSUUID *> *retired;
Prop_strong() NSMutableDictionary<NSUUID *, NSNumber *> *reasons;
Prop_strong(nullable) CXCallAction *pending;
Prop_assign() BOOL reported;
Prop_assign() BOOL answered;
Prop_assign() BOOL stopped;
@end

@implementation JobsOCCallCenter

- (instancetype)initWithHost:(id<JobsOCCallHost>)host
             registerForVoIP:(BOOL)registerForVoIP {
    NSParameterAssert(NSThread.isMainThread);
    CXProviderConfiguration *configuration = CXProviderConfiguration.new;
    configuration.supportsVideo = YES;
    configuration.maximumCallGroups = 1;
    configuration.maximumCallsPerCallGroup = 1;
    configuration.supportedHandleTypes = [NSSet setWithObject:@(CXHandleTypeGeneric)];
    configuration.includesCallsInRecents = NO;
    CXProvider *provider = [[CXProvider alloc] initWithConfiguration:configuration];
    self = [self initWithHost:host provider:provider];
    if (self && registerForVoIP) {
        _registry = [[PKPushRegistry alloc] initWithQueue:dispatch_get_main_queue()];
        _registry.delegate = self;
        _registry.desiredPushTypes = [NSSet setWithObject:PKPushTypeVoIP];
    }
    return self;
}

- (instancetype)initWithHost:(id<JobsOCCallHost>)host
                    provider:(CXProvider *)provider {
    self = [super init];
    if (self) {
        _host = host;
        _retired = NSMutableOrderedSet.new;
        _reasons = NSMutableDictionary.new;
        _provider = provider;
        [_provider setDelegate:self queue:dispatch_get_main_queue()];
    }
    return self;
}

- (void)dealloc {
    _registry.delegate = nil;
    [_pending fail];
    [_provider invalidate];
}

- (jobsByVoidBlock _Nonnull)stopCallCenter {
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        NSParameterAssert(NSThread.isMainThread);
        if (!self || self.stopped) {
            return;
        }
        self.stopped = YES;
        if (self.registry) {
            self.registry.desiredPushTypes = [NSSet set];
            self.registry.delegate = nil;
            self.registry = nil;
            [self.host callCenter:self didChangeToken:nil];
        }
        [self finishCurrentWithReason:CXCallEndedReasonFailed notifySystem:YES];
        [self.provider invalidate];
        self.host = nil;
    };
}

- (void)reportIncomingCall:(JobsOCIncomingCall *)call
                completion:(void (^)(NSError *))completion {
    NSParameterAssert(NSThread.isMainThread);
    if (self.stopped || !self.host || !call || self.current || [self.retired containsObject:call.callID]) {
        completion([NSError errorWithDomain:@"JobsOCCallKit" code:1 userInfo:nil]);
        return;
    }
    [self submit:call completion:completion];
}

- (void)endCall:(NSUUID *)callID
         reason:(JobsOCCallEndReason)endReason {
    CXCallEndedReason reason = JobsSystemEndReason(endReason);
    NSParameterAssert(NSThread.isMainThread);
    if ([self.current.callID isEqual:callID]) {
        [self finishCurrentWithReason:reason notifySystem:YES];
    } else if (!self.stopped && callID) {
        // 终止信令可能先于系统推送到达。
        [self remember:callID reason:reason];
    }
}

- (void)remember:(NSUUID *)callID
          reason:(CXCallEndedReason)reason {
    self.reasons[callID] = @(reason);
    [self.retired addObject:callID];
    if (self.retired.count > 128) {
        [self.reasons removeObjectForKey:self.retired.firstObject];
        [self.retired removeObjectAtIndex:0];
    }
}

- (void)finishCurrentWithReason:(CXCallEndedReason)reason
                   notifySystem:(BOOL)notifySystem {
    NSUUID *callID = self.current.callID;
    if (!callID) {
        return;
    }
    [self remember:callID reason:reason];
    BOOL reported = self.reported;
    self.current = nil;
    self.reported = NO;
    self.answered = NO;
    [self.pending fail];
    self.pending = nil;
    if (notifySystem && reported) {
        [self.provider reportCallWithUUID:callID endedAtDate:nil reason:reason];
    }
    [self.host callCenter:self didTerminate:callID];
}

- (void)submit:(JobsOCIncomingCall * _Nullable)call
    completion:(void (^)(NSError * _Nullable))completion {
    NSUUID *callID = call.callID ?: NSUUID.UUID;
    BOOL admissible = !self.stopped && self.host && call && ![self.retired containsObject:callID];
    BOOL first = admissible && !self.current;
    if (first) {
        self.current = call;
    }
    JobsOCIncomingCall *expected = [self.current.callID isEqual:callID] ? self.current : nil;
    CXCallUpdate *update = CXCallUpdate.new;
    NSString *name = expected.name.length ? expected.name : @"VoIP";
    update.remoteHandle = [[CXHandle alloc] initWithType:CXHandleTypeGeneric value:name];
    update.localizedCallerName = name;
    update.hasVideo = expected.video;
    update.supportsGrouping = NO;
    update.supportsUngrouping = NO;
    update.supportsHolding = NO;
    update.supportsDTMF = NO;

    // 必报推送必须在本次回调内提交。重复上报不再触发第二次业务响铃。
    [self.provider reportNewIncomingCallWithUUID:callID update:update completion:^(NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (!expected || self.current != expected || self.stopped) {
                if (!error) {
                    NSNumber *reason = self.reasons[callID];
                    [self.provider reportCallWithUUID:callID
                                          endedAtDate:nil
                                               reason:reason ? reason.integerValue : CXCallEndedReasonFailed];
                }
                completion(error ?: [NSError errorWithDomain:@"JobsOCCallKit" code:2 userInfo:nil]);
                return;
            }
            if (!self.reported && (!error || first)) {
                self.reported = !error;
                if (error) {
                    [self finishCurrentWithReason:CXCallEndedReasonFailed notifySystem:NO];
                }
                [self.host callCenter:self didReport:expected error:error];
            }
            completion(error);
        });
    }];
}

- (void)handlePayload:(NSDictionary *)payload
           mustReport:(BOOL)mustReport
           completion:(jobsByVoidBlock)completion {
    if (!mustReport) {
        completion();
        return;
    }
    JobsOCIncomingCall *call = self.stopped ? nil : [self.host callCenter:self decodePush:payload];
    [self submit:call completion:^(NSError *error) {
        completion();
    }];
}

- (void)pushRegistry:(PKPushRegistry *)registry
didReceiveIncomingPushWithPayload:(PKPushPayload *)payload
             forType:(PKPushType)type
withCompletionHandler:(void (^)(void))completion {
    [self handlePayload:payload.dictionaryPayload
             mustReport:[type isEqualToString:PKPushTypeVoIP]
             completion:completion];
}

#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 260400
- (void)pushRegistry:(PKPushRegistry *)registry
didReceiveIncomingVoIPPushWithPayload:(PKPushPayload *)payload
            metadata:(PKVoIPPushMetadata *)metadata
withCompletionHandler:(void (^)(void))completion API_AVAILABLE(ios(26.4)) {
    [self handlePayload:payload.dictionaryPayload
             mustReport:metadata.mustReport
             completion:completion];
}
#endif

- (void)pushRegistry:(PKPushRegistry *)registry
didUpdatePushCredentials:(PKPushCredentials *)credentials
             forType:(PKPushType)type {
    if (!self.stopped && registry == self.registry && [type isEqualToString:PKPushTypeVoIP]) {
        [self.host callCenter:self didChangeToken:credentials.token];
    }
}

- (void)pushRegistry:(PKPushRegistry *)registry
didInvalidatePushTokenForType:(PKPushType)type {
    if (!self.stopped && registry == self.registry && [type isEqualToString:PKPushTypeVoIP]) {
        [self.host callCenter:self didChangeToken:nil];
    }
}

- (void)provider:(CXProvider *)provider
performAnswerCallAction:(CXAnswerCallAction *)action {
    [self handleAction:action answering:YES];
}

- (void)provider:(CXProvider *)provider
performEndCallAction:(CXEndCallAction *)action {
    [self handleAction:action answering:NO];
}

- (void)handleAction:(CXCallAction *)action
           answering:(BOOL)answering {
    id<JobsOCCallHost> host = self.host;
    if (!host || self.stopped || ![self.current.callID isEqual:action.callUUID] ||
        (answering && (self.answered || self.pending)) || [self.pending isKindOfClass:CXEndCallAction.class]) {
        [action fail];
        return;
    }
    // 用户在接听过程中挂断，以挂断为准。迟到的接听结果不得重开媒体。
    [self.pending fail];
    self.pending = action;
    @jobs_weakify(self)
    jobsByBOOLBlock resolve = ^(BOOL success) {
        dispatch_async(dispatch_get_main_queue(), ^{
            @jobs_strongify(self)
            if (!self || self.pending != action || action.isComplete) {
                return;
            }
            self.pending = nil;
            if (success) {
                [action fulfill];
            } else {
                [action fail];
            }
            if (success && answering) {
                self.answered = YES;
            } else {
                [self finishCurrentWithReason:CXCallEndedReasonFailed notifySystem:!success];
            }
        });
    };
    if (answering) {
        [host callCenter:self answer:action.callUUID completion:resolve];
    } else {
        [host callCenter:self end:action.callUUID completion:resolve];
    }
}

- (void)provider:(CXProvider *)provider
 timedOutPerformingAction:(CXAction *)action {
    if (self.pending == action) {
        self.pending = nil;
        [self finishCurrentWithReason:CXCallEndedReasonFailed notifySystem:YES];
    }
}

- (void)providerDidReset:(CXProvider *)provider {
    [self finishCurrentWithReason:CXCallEndedReasonFailed notifySystem:NO];
}

- (void)provider:(CXProvider *)provider
didActivateAudioSession:(AVAudioSession *)session {
    if (!self.stopped && self.current) {
        [self.host callCenter:self audioSession:session active:YES];
    }
}

- (void)provider:(CXProvider *)provider
didDeactivateAudioSession:(AVAudioSession *)session {
    [self.host callCenter:self audioSession:session active:NO];
}

@end
