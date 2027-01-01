//
//  JobsBridgeDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsBridgeDemoVC.h"
#import "JobsMicroWeakScriptHandler.h"

@interface JobsBridgeDemoVC () <WKNavigationDelegate, WKScriptMessageHandler>

Prop_strong()WKWebView *bridgePage;
Prop_strong()NSURL *bridgeEntry;
Prop_assign()NSUInteger receivedCount;

@end

@implementation JobsBridgeDemoVC

-(void)viewDidLoad{
    [super viewDidLoad];
    self.makeNavByAlpha(1);
    self.byGKNavTitle(@"Unity · Web · Flutter");
    self.bridgeEntry = [NSBundle.mainBundle URLForResource:@"JobsBridgeDemo" withExtension:@"html"];
    if (!self.bridgeEntry) {
        [self.bridgePage loadHTMLString:@"<p>JobsBridgeDemo.html ?</p>" baseURL:nil];
        return;
    }
    [self.bridgePage loadFileURL:self.bridgeEntry allowingReadAccessToURL:self.bridgeEntry];
}

-(WKWebView *)bridgePage{
    if (!_bridgePage) {
        JobsMicroWeakScriptHandler *handler = [[JobsMicroWeakScriptHandler alloc] initWithTarget:self];
        WKWebViewConfiguration *config = jobsMakeWebViewConfiguration(^(WKWebViewConfiguration *config) {
            config.websiteDataStore = WKWebsiteDataStore.nonPersistentDataStore;
            [config.userContentController addScriptMessageHandler:handler name:@"jobsBridge"];
        });
        @jobs_weakify(self)
        _bridgePage = WKWebView.initBy(config)
            .byNavigationDelegate(self)
            .byAccessibilityIdentifier(@"jobs.bridge.page")
            .addOn(self.view)
            .byAdd(^(MASConstraintMaker *make) {
                @jobs_strongify(self)
                make.top.equalTo(self.gk_navigationBar.mas_bottom);
                make.left.equalTo(self.view.mas_safeAreaLayoutGuideLeft);
                make.right.equalTo(self.view.mas_safeAreaLayoutGuideRight);
                make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
            });
        [_bridgePage addNotificationName:语言切换 block:^(id object, id argument) {
            @jobs_strongify(self)
            [self updateBridgeAppearance];
        }];
        [JobsThemeCenter.shared bindObject:_bridgePage
                                     slot:@"jobs.bridge.theme"
                                    apply:^(__kindof NSObject *object, JobsThemeCenter *center) {
            @jobs_strongify(self)
            [self updateBridgeAppearance];
        }];
    };return _bridgePage;
}

-(void)updateBridgeAppearance{
    if (![_bridgePage.URL isEqual:self.bridgeEntry]) {
        return;
    }
    NSString *language = LanMgr.languageCodeByAppLanguage(LanMgr.language) ?: @"system";
    NSString *theme = JobsThemeCenter.shared.darkMode ? @"dark" : @"light";
    [_bridgePage callAsyncJavaScript:@"window.jobsAppearance?.(language, theme)"
                           arguments:@{@"language":language, @"theme":theme}
                             inFrame:nil
                      inContentWorld:WKContentWorld.pageWorld
                   completionHandler:nil];
}

-(void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation{
    [self updateBridgeAppearance];
}

-(void)webView:(WKWebView *)webView
decidePolicyForNavigationAction:(WKNavigationAction *)action
decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler{
    // 主帧固定为随包页面，子帧只承载 HTTPS 或本机调试服务。
    NSURL *url = action.request.URL;
    BOOL localHTTP = [url.scheme isEqualToString:@"http"] &&
                     [@[@"localhost", @"127.0.0.1", @"[::1]"] containsObject:url.host];
    BOOL child = [url.scheme isEqualToString:@"https"] || localHTTP ||
                 [url.absoluteString isEqualToString:@"about:blank"];
    BOOL allowed = action.targetFrame &&
                   (action.targetFrame.isMainFrame ? [url isEqual:self.bridgeEntry] : child);
    decisionHandler(allowed ? WKNavigationActionPolicyAllow : WKNavigationActionPolicyCancel);
}

-(void)userContentController:(WKUserContentController *)controller
     didReceiveScriptMessage:(WKScriptMessage *)message{
    if (message.webView != _bridgePage || !message.frameInfo.isMainFrame ||
        ![_bridgePage.URL isEqual:self.bridgeEntry] || ![message.name isEqualToString:@"jobsBridge"] ||
        ![message.body isKindOfClass:NSString.class]) {
        return;
    }
    NSString *payload = message.body;
    if (payload.length > 28) {
        return;
    }
    NSRange full = NSMakeRange(0, payload.length);
    NSRange matched = [payload rangeOfString:@"jobs:[1-9][0-9]{0,8}:(web|unity|flutter):(click|reply)"
                                    options:NSRegularExpressionSearch];
    if (!NSEqualRanges(matched, full)) {
        return;
    }
    NSInteger requestID = [payload componentsSeparatedByString:@":"][1].integerValue;
    self.receivedCount += 1;
    [_bridgePage callAsyncJavaScript:@"window.jobsHostAck(id, count)"
                           arguments:@{@"id":@(requestID), @"count":@(self.receivedCount)}
                             inFrame:nil
                      inContentWorld:WKContentWorld.pageWorld
                   completionHandler:nil];
}

-(void)dealloc{
    JobsRemoveNotification(_bridgePage);
    [_bridgePage.configuration.userContentController removeScriptMessageHandlerForName:@"jobsBridge"];
    [_bridgePage stopLoading];
}

@end
