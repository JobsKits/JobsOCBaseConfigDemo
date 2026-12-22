//
//  JobsRemoteDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月20日，星期日.
//

#import "JobsRemoteDemoVC.h"

@interface JobsRemoteDemoVC ()

Prop_strong()WKWebView *practice;

@end

@implementation JobsRemoteDemoVC

-(void)viewDidLoad{
    [super viewDidLoad];
    self.makeNavByAlpha(1);
    self.byGKNavTitle(@"JobsRemoteKits");
    NSURL *file = [NSBundle.mainBundle URLForResource:@"JobsRemoteKitsDemo" withExtension:@"html"];
    if (!file) {
        [self.practice loadHTMLString:@"<h1>JobsRemoteKitsDemo.html ?</h1>" baseURL:nil];
        return;
    }
    [self.practice loadFileURL:file allowingReadAccessToURL:file];
}

-(void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
    [_practice evaluateJavaScript:@"document.getElementById('stop')?.click()" completionHandler:nil];
}

-(WKWebView *)practice{
    if (!_practice) {
        @jobs_weakify(self)
        _practice = jobsMakeWKWebView(^(WKWebView *webView) {
            @jobs_strongify(self)
            webView.byAccessibilityIdentifier(@"jobs.remote.practice")
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom);
                    make.left.equalTo(self.view.mas_safeAreaLayoutGuideLeft);
                    make.right.equalTo(self.view.mas_safeAreaLayoutGuideRight);
                    make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
                });
        });
    }
    return _practice;
}

@end
