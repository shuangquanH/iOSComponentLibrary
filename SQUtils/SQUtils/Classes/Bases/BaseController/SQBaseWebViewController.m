//
//  SQBaseWebViewController.m
//  SQAPPSTART
//
//  Created by apple on 2018/4/25.
//  Copyright © 2018年 apple. All rights reserved.
//

#import "SQBaseWebViewController.h"
#import <WebKit/WebKit.h>

@interface WeakScriptMessageDelegate : NSObject<WKScriptMessageHandler>
@property (nonatomic,weak)id<WKScriptMessageHandler> scriptDelegate;
- (instancetype)initWithDelegate:(id<WKScriptMessageHandler>)scriptDelegate;
@end


@implementation WeakScriptMessageDelegate
- (instancetype)initWithDelegate:(id<WKScriptMessageHandler>)scriptDelegate{
    self = [super init];
    if (self) {
        _scriptDelegate = scriptDelegate;
    }
    return self;
}
- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message{
    [self.scriptDelegate userContentController:userContentController didReceiveScriptMessage:message];
}
@end





@interface SQBaseWebViewController () <WKNavigationDelegate, WKScriptMessageHandler>

@property (nonatomic, strong) WKWebView     *webView;

@end

@implementation SQBaseWebViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view = self.webView;
    NSURLRequest *req = [self request:self.webUrl];
    [self.webView loadRequest:req];
}

#pragma delegates
//页面跳转时调用
- (void)webView:(WKWebView *)webView decidePolicyForNavigationAction:(WKNavigationAction *)navigationAction decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler{
    decisionHandler(WKNavigationActionPolicyAllow);
}

// 页面加载完毕时调用
- (void)webView:(WKWebView *)webView didFinishNavigation:(null_unspecified WKNavigation *)navigation {
    self.navigationItem.title = webView.title;
}

//html调用js方法的回调
- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message {
    if (self.jscallback) {
        self.jscallback(message.name, message.body);
    }
}

//原生调用js方法
- (void)ocCallJsWithMethodName:(NSString    *)method back:(void(^)(_Nullable id))block {
    [self.webView evaluateJavaScript:method completionHandler:^(id _Nullable responds, NSError * _Nullable error) {
        if (!error&&responds) {
            NSString    *respondStr = [NSString stringWithFormat:@"%@", responds];
            block(respondStr);
        }
    }];
}


#pragma setJSMethords
- (void)setJsMethods:(NSArray<NSString *> *)jsMethods {
    _jsMethods = jsMethods;
    WeakScriptMessageDelegate *delegate = [[WeakScriptMessageDelegate alloc] initWithDelegate:self];
    for (NSString *method in jsMethods) {
        [_webView.configuration.userContentController addScriptMessageHandler:delegate name:method];
    }
}

#pragma mark LazyLoad
- (WKWebView    *)webView {
    if (!_webView) {
        //初始化一个WKWebViewConfiguration对象
        WKWebViewConfiguration *config = [[WKWebViewConfiguration alloc] init];
        //允许视频播放
        config.allowsAirPlayForMediaPlayback = YES;
        // 允许在线播放
        config.allowsInlineMediaPlayback = YES;
        // 允许可以与网页交互，选择视图
        config.selectionGranularity = YES;
        //初始化偏好设置属性：preferences
        config.preferences = [[WKPreferences alloc] init];
        //是否支持JavaScript
        config.preferences.javaScriptEnabled = YES;
        _webView = [[WKWebView alloc] initWithFrame:CGRectZero configuration:config];
        _webView.navigationDelegate = self;
    }
    return _webView;
}

- (NSURLRequest *)request:(NSString *)url {
    NSInteger timeOut = self.timeOut?self.timeOut:16;
    NSString *encodedString = url;
    if ([url containsString:@"#"]) {
        NSMutableCharacterSet *set  = [[NSCharacterSet URLQueryAllowedCharacterSet] mutableCopy];
        [set addCharactersInString:@"#"];
        encodedString     = [url stringByAddingPercentEncodingWithAllowedCharacters:set];
    }
    NSURLRequest *request       = [NSURLRequest requestWithURL:[NSURL URLWithString:encodedString]
                                                   cachePolicy:NSURLRequestReloadRevalidatingCacheData
                                               timeoutInterval:timeOut];
    return request;
}

#pragma dealloc
- (void)dealloc {
    _webView.navigationDelegate = nil;
    [_webView.configuration.userContentController removeAllUserScripts];
}

@end
