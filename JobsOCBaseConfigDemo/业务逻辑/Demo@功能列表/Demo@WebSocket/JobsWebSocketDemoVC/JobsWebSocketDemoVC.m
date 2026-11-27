//
//  JobsWebSocketDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月24日，星期五.
//

#import "JobsWebSocketDemoVC.h"

static NSString *const JobsWebSocketDemoEndpoint = @"ws://192.168.1.15:8765";

@interface JobsWebSocketDemoVC ()

Prop_strong()UILabel *endpointLabel;
Prop_strong()UIButton *connectBtn;
Prop_strong()UIButton *disconnectBtn;
Prop_strong()UITextField *messageTF;
Prop_strong()UIButton *sendBtn;
Prop_strong()UIButton *helpBtn;
Prop_strong()UILabel *statusLab;
Prop_strong()UITextView *logTextView;
Prop_strong()NSDateFormatter *timeFormatter;
Prop_strong()JobsOCWebSocketClient *client;

@end

@implementation JobsWebSocketDemoVC {
    JobsOCWebSocketState _connectionState;
    BOOL _disconnecting;
}

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsWebSocketDemoVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsLoadView{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super loadView];
        if ([self.requestParams isKindOfClass:UIViewModel.class]) {
            self.byViewModel((UIViewModel *)self.requestParams);
            if(self.viewModel.pushOrPresent != ComingStyle_Unknown){
                self.byPushOrPresent(self.viewModel.pushOrPresent);
            }
        }
        self.viewModel
            .byBackBtnTitleModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"返回".jobsTr());
            })
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data
                    .byText(@"WebSocket 双向通信".jobsTr())
                    .byFont(UIFontWeightRegularSize(18));
            })
            .byBgCor(JobsThemeColor(JobsThemeColorKeyBackgroundPrimary))
            .byNavBgCor(JobsThemeColor(JobsThemeColorKeyBackgroundPrimary));
    };
}

-(void)viewDidLoad{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsWebSocketDemoVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLoad];
        self.makeNavByAlpha(1);
        self.endpointLabel.byVisible(YES);
        self.connectBtn.byVisible(YES);
        self.disconnectBtn.byVisible(YES);
        self.messageTF.byVisible(YES);
        self.sendBtn.byVisible(YES);
        self.helpBtn.byVisible(YES);
        self.statusLab.byVisible(YES);
        self.logTextView.byVisible(YES);
        @jobs_weakify(self)
        jobsByCtrlBlock refreshButtons = ^(__kindof UIControl * _Nullable control) {
            @jobs_strongify(self)
            if (self) {
                self.refreshActionButtons();
            }
        };
        self.messageTF.onJobsEvent(UIControlEventEditingChanged, refreshButtons);
        self.updateConnectionStatus(@"未连接".jobsTr());
        [JobsThemeCenter.shared bindObject:self
                                     slot:@"webSocketAppearance"
                                    apply:^(__kindof NSObject *object, JobsThemeCenter *center) {
            JobsWebSocketDemoVC *controller = (JobsWebSocketDemoVC *)object;
            UIColor *background = center.resolvedColorForKey(JobsThemeColorKeyBackgroundPrimary);
            UIColor *surface = center.resolvedColorForKey(JobsThemeColorKeyBackgroundSecondary);
            UIColor *foreground = center.resolvedColorForKey(JobsThemeColorKeyTextPrimary);
            UIColor *secondary = [center.resolvedColorForKey(JobsThemeColorKeyTextSecondary) colorWithAlphaComponent:1];
            UIColor *link = center.isDarkMode ? HEXCOLOR(0x66B5FF) : HEXCOLOR(0x1457B8);
            controller.view.byBgColor(background);
            controller.endpointLabel
                .byTextCor(foreground)
                .byBgColor(surface);
            controller.messageTF
                .byTextCor(foreground)
                .byPlaceholderColor(secondary)
                .byKeyboardAppearance(center.isDarkMode ? UIKeyboardAppearanceDark : UIKeyboardAppearanceLight)
                .byTintColor(link)
                .byBgColor(surface);
            controller.statusLab.byTextCor(secondary);
            controller.helpBtn.jobsResetBtnTitleCor(link);
            controller.logTextView
                .byTextCor(foreground)
                .byBgColor(surface);
            controller.refreshActionButtons();
        }];
    };
}

-(void)viewWillDisappear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsWebSocketDemoVC.class, @selector(jobsViewWillDisappear)))(self, @selector(jobsViewWillDisappear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewWillDisappear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewWillDisappear:animated];
        self.disconnectWebSocket();
    };
}
#pragma mark —— Actions
-(void)showConnectionGuide{
    if (self.presentedViewController) {
        return;
    }
    NSString *guide = [@[
        @"1、Mac 和 iPhone 连入同一个可互访的 Wi-Fi。在工程根目录打开 tools，进入【MacOS】websocket_chat.command 文件夹，双击里面的同名脚本。回车启动并保持终端打开。".jobsTr(),
        @"2、脚本会检查 Dart。缺少可用 SDK 时，按提示输入大写 YES 才会下载并安装。默认端口是 8765。".jobsTr(),
        [NSString stringWithFormat:@"3、确认终端打印的 Wi-Fi 地址为 %@，再点「连接」。首次提示本地网络权限时选「允许」，等待状态变为「已连接」。".jobsTr(), JobsWebSocketDemoEndpoint],
        @"4、手机填写文本后点「发送」，Mac 终端应显示「[手机]」和该文本。然后在终端输入另一段文字并回车，本页日志应显示「←」和收到的文本。".jobsTr(),
        @"5、手机点「断开」结束连接。关闭运行终端或按 Ctrl+C 结束服务。连不上时核对 Wi-Fi 地址、端口和 iOS 本地网络授权。".jobsTr()
    ] componentsJoinedByString:@"\n\n"];
    UIAlertController *alert = JobsMakeAlertControllerBy(jobsMakeAlertModel(^(JobsAlertModel *model) {
        model
            .byAlertControllerTitle(@"WebSocket 联调说明".jobsTr())
            .byMessage(guide)
            .byPreferredStyle(UIAlertControllerStyleAlert);
    }));
    alert.add(JobsMakeAlertActionBy(jobsMakeAlertModel(^(JobsAlertModel *model) {
        model
            .byAlertActionTitle(@"确定".jobsTr())
            .byAlertActionStyle(UIAlertActionStyleDefault);
    })));
    [self presentViewController:alert animated:YES completion:nil];
}

-(jobsByVoidBlock _Nonnull)connectWebSocket{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || !self.connectBtn.jobs_isEnabled) {
            return;
        }
        NSURL *URL = [NSURL URLWithString:JobsWebSocketDemoEndpoint];
        self->_connectionState = JobsOCWebSocketStateConnecting;
        self.updateConnectionStatus(self.titleByWebSocketState(self->_connectionState));
        self.appendLog([NSString stringWithFormat:@"开始连接：%@", URL.absoluteString]);
        self.client.connectWithURL(URL);
    };
}

-(jobsByVoidBlock _Nonnull)disconnectWebSocket{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || !self.disconnectBtn.jobs_isEnabled) {
            return;
        }
        self->_disconnecting = YES;
        self.updateConnectionStatus(@"断开中…".jobsTr());
        self.client.disconnect();
        self.appendLog(@"主动断开连接");
    };
}

-(jobsByVoidBlock _Nonnull)sendMessage{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self || !self.sendBtn.jobs_isEnabled) {
            return;
        }
        NSString *message = self.messageText();
        if (!message.length) {
            return;
        }
        NSError *error = nil;
        if ([self.client sendText:message error:&error]) {
            self.appendLog([NSString stringWithFormat:@"→ %@",message]);
        } else {
            self.appendLog([NSString stringWithFormat:@"发送失败：%@",
                             error.localizedDescription ?: @"未知错误"]);
        }
    };
}
#pragma mark —— JobsOCWebSocketClientDelegate
-(void)webSocketClient:(JobsOCWebSocketClient *)client
        didChangeState:(JobsOCWebSocketState)state
                 error:(nullable NSError *)error{
    if (_disconnecting && state != JobsOCWebSocketStateDisconnected) {
        return;
    }
    _disconnecting = NO;
    _connectionState = state;
    NSString *status = self.titleByWebSocketState(state);
    self.updateConnectionStatus(status);
    self.appendLog([NSString stringWithFormat:@"状态：%@",status]);
    if (error) {
        self.appendLog([NSString stringWithFormat:@"原因：%@",
                         error.localizedDescription]);
    }
}

-(void)webSocketClient:(JobsOCWebSocketClient *)client
willReconnectAtAttempt:(NSInteger)attempt
            afterDelay:(NSTimeInterval)delay{
    if (_disconnecting || _connectionState != JobsOCWebSocketStateReconnecting) {
        return;
    }
    NSString *status = [NSString stringWithFormat:
                        @"第 %ld 次重连将在 %.1f 秒后开始",
                        (long)attempt,
                        delay];
    self.updateConnectionStatus(status);
    self.appendLog(status);
}

-(void)webSocketClient:(JobsOCWebSocketClient *)client
        didReceiveText:(NSString *)text{
    (((jobsByStrBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsWebSocketDemoVC.class, @selector(appendLog)))(self, @selector(appendLog)))([NSString stringWithFormat:@"← %@",text]);
}

-(void)webSocketClient:(JobsOCWebSocketClient *)client
        didReceiveData:(NSData *)data{
    (((jobsByStrBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsWebSocketDemoVC.class, @selector(appendLog)))(self, @selector(appendLog)))([NSString stringWithFormat:
                     @"← 二进制数据：%lu bytes",
                     (unsigned long)data.length]);
}
#pragma mark —— UI State
-(JobsRetStrByVoidBlock _Nonnull)messageText{
    @jobs_weakify(self)
    return ^NSString *{
        @jobs_strongify(self)
        NSString *text = self.messageTF.text ?: @"";
        return text.byTrimmingCharactersInSet(NSCharacterSet.whitespaceAndNewlineCharacterSet);
    };
}

-(jobsByVoidBlock _Nonnull)refreshActionButtons{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        BOOL connected = self->_connectionState == JobsOCWebSocketStateConnected;
        BOOL active = connected ||
            self->_connectionState == JobsOCWebSocketStateConnecting ||
            self->_connectionState == JobsOCWebSocketStateReconnecting;
        [self styleButton:self.connectBtn
                  enabled:!self->_disconnecting && !active
                fillColor:HEXCOLOR(0x1457B8)];
        [self styleButton:self.disconnectBtn
                  enabled:!self->_disconnecting && active
                fillColor:HEXCOLOR(0xA2242B)];
        [self styleButton:self.sendBtn
                  enabled:!self->_disconnecting && connected && self.messageText().length > 0
                fillColor:HEXCOLOR(0x166B43)];
    };
}

-(void)styleButton:(UIButton *)button
           enabled:(BOOL)enabled
         fillColor:(UIColor *)fillColor{
    JobsThemeCenter *center = JobsThemeCenter.shared;
    UIColor *inactiveText = [center.resolvedColorForKey(JobsThemeColorKeyTextSecondary) colorWithAlphaComponent:1];
    UIColor *inactiveFill = center.resolvedColorForKey(JobsThemeColorKeyBackgroundSecondary);
    button.byEnabled(enabled);
    button
        .jobsResetBtnTitleCor(enabled ? UIColor.whiteColor : inactiveText)
        .jobsResetBtnBgCor(enabled ? fillColor : inactiveFill);
}

-(jobsByStrBlock _Nonnull)updateConnectionStatus{
    @jobs_weakify(self)
    return ^(NSString * status){
        @jobs_strongify(self)
        if (!self) return;
        self.statusLab.byText([NSString stringWithFormat:@"状态：%@",status]);
        self.refreshActionButtons();
    };
}

-(JobsRetNSStringByJobsOCWebSocketStateBlock _Nonnull)titleByWebSocketState{
    @jobs_weakify(self)
    return ^NSString *(JobsOCWebSocketState state){
        @jobs_strongify(self)
        if (!self) return nil;
        switch (state) {
            /// 尚未发起连接
            case JobsOCWebSocketStateIdle:
                return @"未连接";
            /// 正在握手
            case JobsOCWebSocketStateConnecting:
                return @"连接中…";
            /// 已建立双向连接
            case JobsOCWebSocketStateConnected:
                return @"已连接";
            /// 正在等待自动重连
            case JobsOCWebSocketStateReconnecting:
                return @"等待自动重连…";
            /// 已主动断开
            case JobsOCWebSocketStateDisconnected:
                return @"已断开";
            /// 连接失败或重连次数耗尽
            case JobsOCWebSocketStateFailed:
                return @"连接失败";
        }
    };
}

-(jobsByStrBlock _Nonnull)appendLog{
    @jobs_weakify(self)
    return ^(NSString * message){
        @jobs_strongify(self)
        if (!self) return;
        @jobs_weakify(self)
        dispatch_main_async_safe((^{
            @jobs_strongify(self)
            NSString *oldText = self.logTextView.text ?: @"";
            NSString *prefix = oldText.length ? @"\n" : @"";
            NSString *text = [NSString stringWithFormat:@"%@%@[%@] %@",
                              oldText,
                              prefix,
                              [self.timeFormatter stringFromDate:NSDate.date],
                              message];
            self.logTextView
                .byText(text)
                .byScrollRangeToVisible(NSMakeRange(text.length ? text.length - 1 : 0,
                                                    text.length ? 1 : 0));
        }))
    };
}

-(UIButton *)buttonByTitle:(NSString *)title
                    action:(jobsByBtnBlock)action{
    return jobsMakeButton(^(__kindof UIButton * _Nullable button) {
        button
            .jobsResetBtnTitle(title.jobsTr())
            .jobsResetBtnTitleFont(UIFontWeightMediumSize(15))
            .jobsResetBtnCornerRadiusValue(JobsWidth(8))
            .onClickBy(action);
    });
}
#pragma mark —— LazyLoad
-(UILabel *)endpointLabel{
    if (!_endpointLabel) {
        @jobs_weakify(self)
        _endpointLabel = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label
                .byText(JobsWebSocketDemoEndpoint)
                .byFont(UIFontWeightRegularSize(14))
                .byTextAlignment(NSTextAlignmentCenter)
                .byAdjustsFontSizeToFitWidth(YES)
                .byLayer(^(__kindof CALayer * _Nullable layer) {
                    layer
                        .byCornerRadius(JobsWidth(6))
                        .byMasksToBounds(YES);
                })
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    @jobs_strongify(self)
                    make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(JobsWidth(64));
                    make.left.right.equalTo(self.view).inset(JobsWidth(16));
                    make.height.mas_equalTo(JobsWidth(44));
                });
        });
    }
    return _endpointLabel;
}

-(UIButton *)connectBtn{
    if (!_connectBtn) {
        @jobs_weakify(self)
        _connectBtn = [self buttonByTitle:@"连接"
                                   action:^(__kindof UIButton * _Nullable button) {
            @jobs_strongify(self)
            if (self) {
                self.connectWebSocket();
            }
        }];
        _connectBtn.addOn(self.view);
        [_connectBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            @jobs_strongify(self)
            make.top.equalTo(self.endpointLabel.mas_bottom).offset(JobsWidth(10));
            make.left.equalTo(self.endpointLabel);
            make.height.mas_equalTo(JobsWidth(42));
        }];
    }
    return _connectBtn;
}

-(UIButton *)disconnectBtn{
    if (!_disconnectBtn) {
        @jobs_weakify(self)
        _disconnectBtn = [self buttonByTitle:@"断开"
                                      action:^(__kindof UIButton * _Nullable button) {
            @jobs_strongify(self)
            if (self) {
                self.disconnectWebSocket();
            }
        }];
        _disconnectBtn.addOn(self.view);
        [_disconnectBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            @jobs_strongify(self)
            make.top.width.height.equalTo(self.connectBtn);
            make.left.equalTo(self.connectBtn.mas_right).offset(JobsWidth(10));
        }];
    }
    return _disconnectBtn;
}

-(UIButton *)sendBtn{
    if (!_sendBtn) {
        @jobs_weakify(self)
        _sendBtn = [self buttonByTitle:@"发送"
                                action:^(__kindof UIButton * _Nullable button) {
            @jobs_strongify(self)
            if (self) {
                self.sendMessage();
            }
        }];
        _sendBtn.addOn(self.view);
        [_sendBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            @jobs_strongify(self)
            make.top.width.height.equalTo(self.connectBtn);
            make.left.equalTo(self.disconnectBtn.mas_right).offset(JobsWidth(10));
            make.right.equalTo(self.endpointLabel);
            make.width.equalTo(self.disconnectBtn);
        }];
    }
    return _sendBtn;
}

-(UITextField *)messageTF{
    if (!_messageTF) {
        @jobs_weakify(self)
        _messageTF = jobsMakeTextField(^(__kindof UITextField * _Nullable textField) {
            textField
                .byText(@"Hello WebSocket")
                .byPlaceholder(@"输入要发送的文本消息".jobsTr())
                .byFont(UIFontWeightRegularSize(14))
                .byBorderStyle(UITextBorderStyleNone)
                .byLeftView(jobsMakeView(^(__kindof UIView * _Nullable inset) {
                    inset.bySize(CGSizeMake(JobsWidth(8), 1));
                }))
                .byLeftViewMode(UITextFieldViewModeAlways)
                .byClearButtonMode(UITextFieldViewModeWhileEditing)
                .byAutocorrectionType(UITextAutocorrectionTypeNo)
                .byAutocapitalizationType(UITextAutocapitalizationTypeNone)
                .byLayer(^(__kindof CALayer * _Nullable layer) {
                    layer
                        .byCornerRadius(JobsWidth(6))
                        .byMasksToBounds(YES);
                })
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    @jobs_strongify(self)
                    make.top.equalTo(self.connectBtn.mas_bottom).offset(JobsWidth(10));
                    make.left.right.equalTo(self.endpointLabel);
                    make.height.mas_equalTo(JobsWidth(44));
                });
        });
    };return _messageTF;
}

-(UIButton *)helpBtn{
    if (!_helpBtn) {
        @jobs_weakify(self)
        _helpBtn = [self buttonByTitle:@"联调说明"
                                 action:^(__kindof UIButton * _Nullable button) {
            @jobs_strongify(self)
            [self showConnectionGuide];
        }];
        _helpBtn
            .addOn(self.view)
            .byAdd(^(MASConstraintMaker *make) {
                @jobs_strongify(self)
                make.top.equalTo(self.messageTF.mas_bottom).offset(JobsWidth(4));
                make.right.equalTo(self.endpointLabel);
                make.width.height.greaterThanOrEqualTo(@44);
            });
    }
    return _helpBtn;
}

-(UILabel *)statusLab{
    if (!_statusLab) {
        @jobs_weakify(self)
        _statusLab = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label
                .byText(@"状态：未连接".jobsTr())
                .byFont(UIFontWeightMediumSize(14))
                .byNumberOfLines(0)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    @jobs_strongify(self)
                    make.top.equalTo(self.messageTF.mas_bottom).offset(JobsWidth(12));
                    make.left.equalTo(self.endpointLabel);
                    make.right.equalTo(self.helpBtn.mas_left).offset(-JobsWidth(12));
                });
        });
    };return _statusLab;
}

-(UITextView *)logTextView{
    if (!_logTextView) {
        @jobs_weakify(self)
        _logTextView = jobsMakeTextView(^(__kindof UITextView * _Nullable textView) {
            textView
                .byText(@"操作日志".jobsTr())
                .byEditable(NO)
                .byFont(UIFontMonospacedSystemWeightRegularSize(13))
                .byLayer(^(__kindof CALayer * _Nullable layer) {
                    layer
                        .byCornerRadius(JobsWidth(10))
                        .byMasksToBounds(YES);
                })
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    @jobs_strongify(self)
                    make.top.greaterThanOrEqualTo(self.statusLab.mas_bottom).offset(JobsWidth(10));
                    make.top.greaterThanOrEqualTo(self.helpBtn.mas_bottom).offset(JobsWidth(4));
                    make.top.equalTo(self.helpBtn.mas_bottom).offset(JobsWidth(4)).priorityHigh();
                    make.left.right.equalTo(self.endpointLabel);
                    make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-JobsWidth(12));
                });
        });
    };return _logTextView;
}

-(NSDateFormatter *)timeFormatter{
    if (!_timeFormatter) {
        _timeFormatter = jobsMakeDateFormatter(^(NSDateFormatter *object){});
        _timeFormatter.byDateFormat(@"HH:mm:ss");
    };return _timeFormatter;
}

-(JobsOCWebSocketClient *)client{
    if (!_client) {
        _client = JobsOCWebSocketClient.new.byDelegate(self);
    };return _client;
}

@end
