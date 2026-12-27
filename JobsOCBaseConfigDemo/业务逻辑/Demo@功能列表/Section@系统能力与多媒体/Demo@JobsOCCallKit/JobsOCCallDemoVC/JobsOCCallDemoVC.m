//
//  JobsOCCallDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月25日，星期五.
//

#import "JobsOCCallDemoVC.h"

@interface JobsOCCallDemoVC () <JobsOCCallHost>
Prop_strong(nullable) JobsOCCallCenter *callCenter;
Prop_copy(nullable) NSUUID *callID;
Prop_assign() BOOL answered;
Prop_strong() UIButton *payloadButton;
Prop_strong() UIButton *expiredButton;
@end

@implementation JobsOCCallDemoVC

- (JobsRetStrByVoidBlock _Nonnull)demoNavigationTitle {
    return ^NSString *{
        return @"CallKit · PushKit";
    };
}

- (JobsRetStrByVoidBlock _Nonnull)demoIconName {
    return ^NSString *{
        return @"phone.arrow.down.left.fill";
    };
}

- (JobsRetStrByVoidBlock _Nonnull)demoDescription {
    return ^NSString *{
        return @"仅模拟本机来电，30 秒后自动结束。不注册推送，不采集音频。".jobsTr();
    };
}

- (JobsRetStrByVoidBlock _Nonnull)primaryActionTitle {
    return ^NSString *{
        return @"模拟系统来电".jobsTr();
    };
}

- (jobsByVoidBlock _Nonnull)configureDemo {
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        self.callCenter = [[JobsOCCallCenter alloc] initWithHost:self registerForVoIP:NO];
        self.previewImageView.byHidden(YES);
        [self.previewView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.introLab.mas_bottom).offset(JobsWidth(14));
            make.left.right.equalTo(self.contentView).inset(JobsWidth(18));
        }];
        [self.previewTitleLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.equalTo(self.previewView).inset(JobsWidth(14));
        }];
        self.payloadButton = [self pushButtonWithTitle:@"模拟 VoIP 载荷".jobsTr() expired:NO];
        self.expiredButton = [self pushButtonWithTitle:@"测试过期载荷".jobsTr() expired:YES];
        self.payloadButton.addOn(self.previewView).byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.previewTitleLab.mas_bottom).offset(JobsWidth(12));
            make.left.right.equalTo(self.previewView).inset(JobsWidth(14));
            make.height.mas_greaterThanOrEqualTo([UIFontMetrics.defaultMetrics scaledValueForValue:48]);
        });
        self.expiredButton.addOn(self.previewView).byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.payloadButton.mas_bottom).offset(JobsWidth(10));
            make.left.right.bottom.equalTo(self.previewView).inset(JobsWidth(14));
            make.height.mas_greaterThanOrEqualTo([UIFontMetrics.defaultMetrics scaledValueForValue:48]);
        });
    };
}

- (UIButton *)pushButtonWithTitle:(NSString *)title
                         expired:(BOOL)expired {
    @jobs_weakify(self)
    return jobsMakeButton(^(__kindof UIButton *button) {
        button.jobsResetBtnTitle(title)
            .jobsResetBtnTitleFont([UIFontMetrics.defaultMetrics scaledFontForFont:UIFontWeightSemiboldSize(16)])
            .makeNewLineShows(YES)
            .jobsResetBtnTitleCor(UIColor.labelColor)
            .jobsResetBtnBgCor(UIColor.tertiarySystemFillColor)
            .jobsResetBtnCornerRadiusValue(JobsWidth(10))
            .onClickBy(^(__kindof UIButton *sender) {
                @jobs_strongify(self)
                if (self) {
                    self.simulatePush(expired);
                }
            })
            .byAccessibilityIdentifier(expired ? @"jobs.voip.expired" : @"jobs.voip.payload");
    });
}

- (jobsByBOOLBlock _Nonnull)simulatePush {
    @jobs_weakify(self)
    return ^(BOOL expired) {
        @jobs_strongify(self)
        if (!self || self.callID || !self.callCenter) {
            return;
        }
        // 本地测试使用真实宿主的同步解码入口，不构造或冒充系统推送。
        NSDictionary *payload = @{
            @"type": @"call.invite",
            @"callId": NSUUID.UUID.UUIDString,
            @"expiresAt": @(NSDate.date.timeIntervalSince1970 + (expired ? -30 : 30))
        };
        JobsOCIncomingCall *call = [self callCenter:self.callCenter decodePush:payload];
        if (!call) {
            self.previewTitleLab.byText(@"载荷已过期或格式无效".jobsTr());
            self.updateStatus(@"载荷已过期或格式无效");
            return;
        }
        self.previewTitleLab.byText(@"本地载荷解码成功".jobsTr());
        [self reportCall:call center:self.callCenter];
    };
}

- (jobsByVoidBlock _Nonnull)performPrimaryAction {
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || !self.callCenter) {
            return;
        }
        if (self.callID) {
            [self.callCenter endCall:self.callID reason:JobsOCCallEndReasonRemoteEnded];
            return;
        }
        self.previewTitleLab.byText(self.demoNavigationTitle());
        JobsOCIncomingCall *call = [[JobsOCIncomingCall alloc] initWithID:NSUUID.UUID
                                                                    name:@"Jobs · CallKit"
                                                                   video:NO];
        [self reportCall:call center:self.callCenter];
    };
}

- (void)reportCall:(JobsOCIncomingCall *)call
            center:(JobsOCCallCenter *)center {
    NSUUID *callID = call.callID;
    self.callID = callID;
    self.answered = NO;
    self.payloadButton.enabled = NO;
    self.expiredButton.enabled = NO;
    self.primaryActionBtn.jobsResetBtnTitle(@"结束模拟".jobsTr());
    self.updateStatus(@"请求系统来电");
    @jobs_weakify(self)
    [center reportIncomingCall:call completion:^(NSError *error) {
        @jobs_strongify(self)
        if (self && error && (!self.callID || [self.callID isEqual:callID])) {
            self.resetDemo();
            self.updateStatus(error.localizedDescription);
        }
    }];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 30 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
        @jobs_strongify(self)
        if ([self.callID isEqual:callID]) {
            JobsOCCallEndReason reason = self.answered ? JobsOCCallEndReasonRemoteEnded : JobsOCCallEndReasonUnanswered;
            [self.callCenter endCall:callID reason:reason];
        }
    });
}

- (jobsByVoidBlock _Nonnull)resetDemo {
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        self.callID = nil;
        self.payloadButton.enabled = YES;
        self.expiredButton.enabled = YES;
        self.primaryActionBtn.jobsResetBtnTitle(self.primaryActionTitle());
    };
}

- (void)viewDidDisappear:(BOOL)animated {
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsOCCallDemoVC.class, @selector(jobsViewDidDisappear)))(self, @selector(jobsViewDidDisappear));
    if (action) {
        action(animated);
    }
}

- (jobsByBOOLBlock _Nonnull)jobsViewDidDisappear {
    @jobs_weakify(self)
    return ^(BOOL animated) {
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        [super viewDidDisappear:animated];
        if (self.isMovingFromParentViewController || self.isBeingDismissed || self.navigationController.isBeingDismissed) {
            JobsOCCallCenter *center = self.callCenter;
            if (center) {
                center.stopCallCenter();
                self.callCenter = nil;
            }
        }
    };
}

- (JobsOCIncomingCall *)callCenter:(JobsOCCallCenter *)center
                       decodePush:(NSDictionary *)payload {
    NSNumber *expiresAt = payload[@"expiresAt"];
    if (![@"call.invite" isEqual:payload[@"type"]] || ![expiresAt isKindOfClass:NSNumber.class] ||
        !(expiresAt.doubleValue > NSDate.date.timeIntervalSince1970)) {
        return nil;
    }
    NSString *rawID = payload[@"callId"];
    NSUUID *uuid = [rawID isKindOfClass:NSString.class] ? [[NSUUID alloc] initWithUUIDString:rawID] : nil;
    if (!uuid) {
        return nil;
    }
    return [[JobsOCIncomingCall alloc] initWithID:uuid name:@"Jobs · VoIP" video:NO];
}

- (void)callCenter:(JobsOCCallCenter *)center didChangeToken:(NSData *)token {
    // 示例不向任何服务上传令牌。
}

- (void)callCenter:(JobsOCCallCenter *)center
         didReport:(JobsOCIncomingCall *)call
             error:(NSError *)error {
    if (!error && [self.callID isEqual:call.callID]) {
        self.updateStatus(@"等待接听");
    }
}

- (void)callCenter:(JobsOCCallCenter *)center
            answer:(NSUUID *)callID
        completion:(jobsByBOOLBlock)completion {
    BOOL current = [self.callID isEqual:callID];
    if (current) {
        self.answered = YES;
        self.updateStatus(@"已接听模拟来电");
    }
    completion(current);
}

- (void)callCenter:(JobsOCCallCenter *)center
               end:(NSUUID *)callID
        completion:(jobsByBOOLBlock)completion {
    completion([self.callID isEqual:callID]);
}

- (void)callCenter:(JobsOCCallCenter *)center
      audioSession:(AVAudioSession *)session
            active:(BOOL)active {
    if (active && self.callID) {
        self.updateStatus(@"系统音频会话已激活");
    }
}

- (void)callCenter:(JobsOCCallCenter *)center didTerminate:(NSUUID *)callID {
    if ([self.callID isEqual:callID]) {
        self.resetDemo();
        self.updateStatus(@"模拟已结束");
    }
}

@end
