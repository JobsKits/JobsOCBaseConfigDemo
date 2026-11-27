//
//  JobsMicroAppDemoVC.m
//  JobsMicroAppLearning
//
//  Created by Jobs on 2026年10月19日，星期一.
//

#import "JobsMicroAppDemoVC.h"

/// 微应用源于 Hybrid：宿主提供导航/登录/网络，HTML+JS 承载可独立发布的业务。
/// 小程序通常再加受限 JS API、包管理与审核；一个 WKWebView 本身不等同完整小程序平台。
/// 用法：先允许调用 getHostInfo，再试 forbidden；网页草稿经 saveDraft 校验后写入固定逻辑沙箱。
/// 接入：把签名校验后的业务包加载到 WKWebView，按 appID 分配能力；禁止任意 selector/反射桥。
/// 生产需补包签名、版本回滚、origin 校验、用户授权和资源访问控制。
/// 参考：https://developer.apple.com/documentation/webkit/wkscriptmessagehandler
@interface JobsMicroAppDemoVC ()

Prop_strong()WKWebView *microWebView;
Prop_strong()NSURL *microEntryURL;
Prop_strong()JobsMicroSandboxStore *draftStore;

-(JobsRetStrByVoidBlock _Nonnull)learningTitle;
-(JobsRetStrByVoidBlock _Nonnull)learningIntroduction;
-(jobsByVoidBlock _Nonnull)buildLearningContent;
-(jobsByVoidBlock _Nonnull)reloadMicroPackage;

@end

@implementation JobsMicroAppDemoVC

-(JobsRetStrByVoidBlock _Nonnull)learningTitle{
    return ^NSString *{
        return @"微应用 / Native-JS Bridge".jobsTr();
    };
}

-(JobsRetStrByVoidBlock _Nonnull)learningIntroduction{
    return ^NSString *{
        return [@[
            @"直接联调｜点「getHostInfo」查看宿主回包，再点「forbidden」和「错误草稿参数」观察拒绝原因。也可以在网页输入 1–140 字并点「保存草稿」，结果会同时显示在网页和原生状态区。".jobsTr(),
            @"接入自己的网页｜以 JobsMicroLearning.bundle/MicroApp/index.html 为模板，把 HTML、JS 和资源放进业务包，随 App 构建运行。网页负责界面和参数，宿主负责注册入口、校验来源和写入草稿。".jobsTr(),
            @"消息约定｜JS 调用 window.webkit.messageHandlers.jobsMicro.postMessage({id, command, payload})。例如 command 为 saveDraft，payload 为 {text: \"你好\"}，id 由网页生成。实现 window.jobsReceive({id, ok, result})，按 id 匹配回包。".jobsTr(),
            @"网页和宿主只需约定白名单能力、参数和回包。当前允许 getHostInfo 和 saveDraft。修改业务包后重新构建，再点「重新加载业务包」。".jobsTr()
        ] componentsJoinedByString:@"\n\n"];
    };
}

-(jobsByVoidBlock _Nonnull)buildLearningContent{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        self->_microEntryURL = [self learningResourceWithName:@"index.html" directory:@"MicroApp"];
        self->_draftStore = [[JobsMicroSandboxStore alloc] init];
        JobsMicroWeakScriptHandler *handler = [[JobsMicroWeakScriptHandler alloc] initWithTarget:self];
        self->_microWebView = [WKWebView jobsMicroWebViewWithStore:WKWebsiteDataStore.nonPersistentDataStore handler:handler];
        self.microWebView
            .byNavigationDelegate(self)
            .byAccessibilityIdentifier(@"lab.web");
        [JobsThemeCenter.shared bindObject:self.microWebView
                                     slot:@"JobsMicroLearning.webTheme"
                                    apply:^(__kindof NSObject *object, JobsThemeCenter *center) {
            (void)center;
            ((WKWebView *)object).jobsMicroApplyHostTheme();
            @jobs_strongify(self)
            if (self) {
                self.refreshLearningWebLayout();
            }
        }];
        self.appendLearningView([self learningButtonWithTitle:@"① JS 调用允许的 getHostInfo".jobsTr() identifier:@"lab.bridgeAllowed" action:^(UIButton *sender) {
            @jobs_strongify(self)
            [self.microWebView evaluateJavaScript:@"window.callHost('getHostInfo')" completionHandler:nil];
        }]);
        self.appendLearningView([self learningButtonWithTitle:@"② JS 调用未授权 forbidden".jobsTr() identifier:@"lab.bridgeDenied" action:^(UIButton *sender) {
            @jobs_strongify(self)
            [self.microWebView evaluateJavaScript:@"window.callHost('forbidden')" completionHandler:nil];
        }]);
        self.appendLearningView([self learningButtonWithTitle:@"③ JS 提交错误草稿参数".jobsTr() identifier:@"lab.bridgeInvalid" action:^(UIButton *sender) {
            @jobs_strongify(self)
            [self.microWebView evaluateJavaScript:@"window.callHost('saveDraft',{text:42})" completionHandler:nil];
        }]);
        self.appendLearningView([self learningButtonWithTitle:@"重新加载业务包".jobsTr() identifier:@"lab.reload" action:^(UIButton *sender) {
            @jobs_strongify(self)
            if (self) {
                self.reloadMicroPackage();
            }
        }]);
        self.appendLearningWebView(self.microWebView);
        self.reloadMicroPackage();
    };
}

-(jobsByVoidBlock _Nonnull)reloadMicroPackage{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        if (!self.microEntryURL || ![NSFileManager.defaultManager isReadableFileAtPath:self.microEntryURL.path]) {
            self.reportLearningStatus(@"业务包为空或未打包。点击重新加载，检查 JobsMicroLearning.bundle 的 target membership。".jobsTr());
            return;
        }
        [self configureLearningWebView:self.microWebView localEntryURL:self.microEntryURL];
        [self.microWebView loadFileURL:self.microEntryURL allowingReadAccessToURL:self.microEntryURL.URLByDeletingLastPathComponent];
        self.reportLearningStatus(@"已加载本地微应用包 appID=learning.bridge，等待 JS 调用。".jobsTr());
    };
}

-(void)userContentController:(WKUserContentController *)controller didReceiveScriptMessage:(WKScriptMessage *)message{
    NSDictionary *body = [message.body isKindOfClass:NSDictionary.class] ? message.body : nil;
    NSString *requestID = [body[@"id"] isKindOfClass:NSString.class] ? body[@"id"] : nil;
    NSString *command = [body[@"command"] isKindOfClass:NSString.class] ? body[@"command"] : nil;
    NSURL *source = message.frameInfo.request.URL;
    BOOL trusted = message.webView == self.microWebView && message.frameInfo.isMainFrame && source.isFileURL && [source.URLByStandardizingPath.path isEqualToString:self.microEntryURL.URLByStandardizingPath.path];
    if (!trusted || !requestID.length || requestID.length > 64 || !command.length) {
        self.reportLearningStatus(@"已拒绝：来源或消息格式不合法。".jobsTr());
        return;
    }
    BOOL allowed = NO;
    NSString *result = @"已拒绝：能力不在白名单".jobsTr();
    BOOL validEnvelope = YES;
    for (NSString *key in body) {
        if (![@[@"id", @"command", @"payload"] containsObject:key]) {
            validEnvelope = NO;
            break;
        }
    }
    if (!validEnvelope) {
        result = @"已拒绝：消息包含未定义字段".jobsTr();
    } else if ([command isEqualToString:@"getHostInfo"]) {
        allowed = YES;
        result = @"Native 已响应：Jobs iOS 宿主 / API v1".jobsTr();
    } else if ([command isEqualToString:@"saveDraft"]) {
        NSDictionary *payload = [body[@"payload"] isKindOfClass:NSDictionary.class] ? body[@"payload"] : nil;
        NSString *text = [payload[@"text"] isKindOfClass:NSString.class] ? payload[@"text"] : nil;
        __block NSUInteger count = 0;
        [text enumerateSubstringsInRange:NSMakeRange(0, text.length)
                               options:NSStringEnumerationByComposedCharacterSequences
                            usingBlock:^(NSString *substring, NSRange substringRange, NSRange enclosingRange, BOOL *stop) {
            count++;
            *stop = count > 140;
        }];
        if (payload.count != 1 || count == 0 || count > 140) {
            result = @"已拒绝：草稿必须为 1–140 字文本。".jobsTr();
        } else {
            // 路径由宿主固定；网页不能指定文件名或其它租户目录。
            NSError *error;
            allowed = [self.draftStore writeText:text application:@"microapp" fileName:@"draft.txt" error:&error];
            result = allowed ? @"Bridge 成功：草稿已写入 microapp 命名空间。".jobsTr() : [NSString stringWithFormat:@"Bridge 写入失败：%@".jobsTr(), error.localizedDescription];
        }
    }
    NSDictionary *response = @{@"id":requestID, @"ok":@(allowed), @"result":result};
    NSData *data = [NSJSONSerialization dataWithJSONObject:response options:0 error:nil];
    NSString *json = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    [self.microWebView evaluateJavaScript:[NSString stringWithFormat:@"window.jobsReceive(%@)", json] completionHandler:nil];
    self.reportLearningStatus([NSString stringWithFormat:@"%@\nrequestID=%@\ncommand=%@", response[@"result"], requestID, command]);
}

-(void)webView:(WKWebView *)webView decidePolicyForNavigationAction:(WKNavigationAction *)action decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler{
    // 把可信页面锁在本地入口；新页面不能继承这个 bridge 的权限。
    BOOL trusted = action.request.URL.isFileURL && [action.request.URL.URLByStandardizingPath.path isEqualToString:self.microEntryURL.URLByStandardizingPath.path];
    decisionHandler(trusted ? WKNavigationActionPolicyAllow : WKNavigationActionPolicyCancel);
}

-(void)webView:(WKWebView *)webView didFailNavigation:(WKNavigation *)navigation withError:(NSError *)error{
    self.reportLearningStatus([NSString stringWithFormat:@"加载失败：%@。可点击重新加载。".jobsTr(), error.localizedDescription]);
}

-(void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation{
    webView.jobsMicroApplyHostTheme();
    self.refreshLearningWebLayout();
}

-(void)dealloc{
    JobsRemoveNotification(_microWebView);
    [_microWebView.configuration.userContentController removeScriptMessageHandlerForName:@"jobsMicro"];
}

@end
