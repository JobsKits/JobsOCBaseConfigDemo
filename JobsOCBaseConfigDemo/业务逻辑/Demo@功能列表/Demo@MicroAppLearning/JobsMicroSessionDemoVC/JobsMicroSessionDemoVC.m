//
//  JobsMicroSessionDemoVC.m
//  JobsMicroAppLearning
//
//  Created by Jobs on 2026年10月19日，星期一.
//

#import "JobsMicroSessionDemoVC.h"

/// 招聘里的“多开”在正常 iOS API 范围内可落为宿主内多账户 / profile，并非克隆其它 App。
/// 每账户独立 WKWebsiteDataStore + 业务 token/数据库目录；WKProcessPool 不是 Cookie 隔离边界。
/// 本页使用两个 nonPersistentDataStore，Cookie 在进程结束后丢弃，原生计数按账户持久化。
/// iOS 17+ 可用固定 UUID 的 dataStoreForIdentifier: 持久化 Web profile；生产 token 放 Keychain。
/// 参考：https://webkit.org/blog/14423/building-profiles-with-new-webkit-api/
@interface JobsMicroSessionDemoVC ()

Prop_strong()NSArray<WKWebView *> *sessionWebViews;
Prop_strong()JobsMicroSandboxStore *sessionStore;
Prop_strong()UILabel *sessionIdentity;
Prop_assign()NSInteger currentSession;
Prop_assign()NSInteger readGeneration;
Prop_assign()NSInteger manualReadCount;

-(JobsRetStrByVoidBlock _Nonnull)learningTitle;
-(JobsRetStrByVoidBlock _Nonnull)learningIntroduction;
-(jobsByVoidBlock _Nonnull)buildLearningContent;
-(JobsRetStrByVoidBlock _Nonnull)sessionName;
-(void)writeSessionSnapshotBy:(NSInteger)change;
-(void)readSessionSnapshotWithAction:(NSString *)action;

@end

@implementation JobsMicroSessionDemoVC

-(JobsRetStrByVoidBlock _Nonnull)learningTitle{
    return ^NSString *{
        return @"多账户 / 会话隔离".jobsTr();
    };
}

-(JobsRetStrByVoidBlock _Nonnull)learningIntroduction{
    return ^NSString *{
        return @"在 A 点 +1，再切 B 点「读取」并试 -1。切回 A 比较各自的计数和 Cookie。原生计数会保留，重新进入页面时 Web 会话重新创建。".jobsTr();
    };
}

-(jobsByVoidBlock _Nonnull)buildLearningContent{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        self->_sessionStore = JobsMicroSandboxStore.new;
        self->_sessionWebViews = @[
            [WKWebView jobsMicroWebViewWithStore:WKWebsiteDataStore.nonPersistentDataStore handler:nil],
            [WKWebView jobsMicroWebViewWithStore:WKWebsiteDataStore.nonPersistentDataStore handler:nil]
        ];
        self->_sessionIdentity = [self learningLabelWithText:@"当前账户：A".jobsTr() secondary:NO];
        self.appendLearningView(self.sessionIdentity);
        self.appendLearningView([self learningButtonWithTitle:@"切换到账户 A".jobsTr() identifier:@"lab.sessionA" action:^(UIButton *sender) {
            @jobs_strongify(self)
            if (self) {
                self->_currentSession = 0;
                self.sessionIdentity.byText(@"当前账户：A".jobsTr());
                [self readSessionSnapshotWithAction:@"已切换账户".jobsTr()];
            }
        }]);
        self.appendLearningView([self learningButtonWithTitle:@"切换到账户 B".jobsTr() identifier:@"lab.sessionB" action:^(UIButton *sender) {
            @jobs_strongify(self)
            if (self) {
                self->_currentSession = 1;
                self.sessionIdentity.byText(@"当前账户：B".jobsTr());
                [self readSessionSnapshotWithAction:@"已切换账户".jobsTr()];
            }
        }]);
        self.appendLearningView([self learningButtonWithTitle:@"写入当前账户 +1".jobsTr() identifier:@"lab.sessionWrite" action:^(UIButton *sender) {
            @jobs_strongify(self)
            [self writeSessionSnapshotBy:1];
        }]);
        self.appendLearningView([self learningButtonWithTitle:@"写入当前账户 −1".jobsTr() identifier:@"lab.sessionSubtract" action:^(UIButton *sender) {
            @jobs_strongify(self)
            [self writeSessionSnapshotBy:-1];
        }]);
        self.appendLearningView([self learningButtonWithTitle:@"读取当前账户（验证隔离）".jobsTr() identifier:@"lab.sessionRead" action:^(UIButton *sender) {
            @jobs_strongify(self)
            if (self) {
                NSString *action = [NSString stringWithFormat:@"已读取 #%ld".jobsTr(), (long)++self->_manualReadCount];
                [self readSessionSnapshotWithAction:action];
            }
        }]);
        [self readSessionSnapshotWithAction:@"当前账户数据".jobsTr()];
    };
}

-(JobsRetStrByVoidBlock _Nonnull)sessionName{
    @jobs_weakify(self)
    return ^NSString *{
        @jobs_strongify(self)
        return self.currentSession == 0 ? @"account-A" : @"account-B";
    };
}

-(void)writeSessionSnapshotBy:(NSInteger)change{
    NSString *account = self.sessionName();
    NSError *error = nil;
    NSString *previous = [self.sessionStore readTextForApplication:account fileName:@"counter.txt" error:&error];
    if (!previous && error && !([error.domain isEqualToString:NSCocoaErrorDomain] && error.code == NSFileReadNoSuchFileError)) {
        self.reportLearningStatus(error.localizedDescription);
        return;
    }
    NSInteger current = previous.integerValue;
    if ((change > 0 && current == NSIntegerMax) || (change < 0 && current == NSIntegerMin)) {
        self.reportLearningStatus(@"计数已到达边界。".jobsTr());
        return;
    }
    NSString *next = [NSString stringWithFormat:@"%ld", (long)(current + change)];
    if (![self.sessionStore writeText:next application:account fileName:@"counter.txt" error:&error]) {
        self.reportLearningStatus(error.localizedDescription);
        return;
    }
    NSString *action = change > 0 ? @"已写入 +1".jobsTr() : @"已写入 −1".jobsTr();
    NSInteger generation = ++self->_readGeneration;
    self.reportLearningStatus([NSString stringWithFormat:@"%@\n账户：%@\n原生计数：%@\n正在更新 Web Cookie…".jobsTr(), action, account, next]);
    NSHTTPCookie *cookie = [NSHTTPCookie cookieWithProperties:@{
        NSHTTPCookieName:@"learning_session",
        NSHTTPCookieValue:account,
        NSHTTPCookieDomain:@"sessions.jobs.invalid",
        NSHTTPCookiePath:@"/",
        NSHTTPCookieSecure:@"TRUE"
    }];
    WKHTTPCookieStore *cookies = self.sessionWebViews[self.currentSession].configuration.websiteDataStore.httpCookieStore;
    @jobs_weakify(self)
    [cookies setCookie:cookie completionHandler:^{
        @jobs_strongify(self)
        if (self && generation == self.readGeneration) {
            [self readSessionSnapshotWithAction:action];
        }
    }];
}

-(void)readSessionSnapshotWithAction:(NSString *)action{
    NSInteger generation = ++self->_readGeneration;
    NSString *account = self.sessionName();
    NSError *error = nil;
    NSString *count = [self.sessionStore readTextForApplication:account fileName:@"counter.txt" error:&error];
    if (!count && error && !([error.domain isEqualToString:NSCocoaErrorDomain] && error.code == NSFileReadNoSuchFileError)) {
        self.reportLearningStatus(error.localizedDescription);
        return;
    }
    count = count ?: @"0";
    self.reportLearningStatus([NSString stringWithFormat:@"%@\n账户：%@\n原生计数：%@\n正在读取 Web Cookie…".jobsTr(), action, account, count]);
    WKHTTPCookieStore *cookies = self.sessionWebViews[self.currentSession].configuration.websiteDataStore.httpCookieStore;
    @jobs_weakify(self)
    [cookies getAllCookies:^(NSArray<NSHTTPCookie *> *allCookies) {
        @jobs_strongify(self)
        if (!self || generation != self.readGeneration) {
            return;
        }
        NSString *value = @"空（未写入）".jobsTr();
        for (NSHTTPCookie *cookie in allCookies) {
            if ([cookie.name isEqualToString:@"learning_session"]) {
                value = cookie.value;
                break;
            }
        }
        self.reportLearningStatus([NSString stringWithFormat:@"%@\n账户：%@\n原生计数：%@\nWeb Cookie：%@\n独立目录：Tenants/%@/".jobsTr(), action, account, count, value, account]);
    }];
}

@end
