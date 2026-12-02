//
//  WKWebViewJavascriptBridge.h
//  SQWebJSBridge_Example
//
//  Created by 爵耳 on 2021/1/4.
//  Copyright © 2021 黄双全. All rights reserved.
//


#if (__MAC_OS_X_VERSION_MAX_ALLOWED > __MAC_10_9 || __IPHONE_OS_VERSION_MAX_ALLOWED >= __IPHONE_7_1)
#define supportsWKWebView
#endif

#if defined supportsWKWebView

#import <Foundation/Foundation.h>
#import "WebViewJavascriptBridgeBase.h"
#import <WebKit/WebKit.h>

@interface WKWebViewJavascriptBridge : NSObject<WKNavigationDelegate, WebViewJavascriptBridgeBaseDelegate>

+ (instancetype)bridgeForWebView:(WKWebView*)webView;
+ (void)enableLogging;


- (void)removeHandler:(NSString*)handlerName;

/**
 原生注册js方法给h5调用
 */
- (void)registerHandler:(NSString*)handlerName handler:(WVJBHandler)handler;
/**
 原生调用h5的js方法
 */
- (void)callHandler:(NSString*)handlerName;
/**
 原生调用h5的js方法,并带参数
 */
- (void)callHandler:(NSString*)handlerName data:(id)data;
/**
 原生调用h5的js方法,并带参数,并带回调
 */
- (void)callHandler:(NSString*)handlerName data:(id)data responseCallback:(WVJBResponseCallback)responseCallback;


- (void)reset;
- (void)setWebViewDelegate:(id)webViewDelegate;

@end

#endif
