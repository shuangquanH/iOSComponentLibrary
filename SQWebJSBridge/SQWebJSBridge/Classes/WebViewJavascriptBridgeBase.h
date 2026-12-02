//
//  WebViewJavascriptBridgeBase.h
//  SQWebJSBridge_Example
//
//  Created by 爵耳 on 2021/1/4.
//  Copyright © 2021 黄双全. All rights reserved.
//


#import <Foundation/Foundation.h>


typedef void (^WVJBResponseCallback)(id responseData);
typedef void (^WVJBHandler)(id data, WVJBResponseCallback responseCallback);
typedef NSDictionary WVJBMessage;

@protocol WebViewJavascriptBridgeBaseDelegate <NSObject>
- (NSString*) _evaluateJavascript:(NSString*)javascriptCommand;
@end

@interface WebViewJavascriptBridgeBase : NSObject


@property (weak, nonatomic) id <WebViewJavascriptBridgeBaseDelegate> delegate;
@property (strong, nonatomic) NSMutableArray* startupMessageQueue;
@property (strong, nonatomic) NSMutableDictionary* responseCallbacks;
@property (strong, nonatomic) NSMutableDictionary* messageHandlers;
@property (strong, nonatomic) WVJBHandler messageHandler;

+ (void)enableLogging;
+ (void)setLogMaxLength:(int)length;
- (void)reset;
- (void)sendData:(id)data responseCallback:(WVJBResponseCallback)responseCallback handlerName:(NSString*)handlerName;
- (void)flushMessageQueue:(NSString *)messageQueueString;
//初始化
- (void)injectJavascriptFile;
//是否来自jsbridge消息
- (BOOL)isWebViewJavascriptBridgeURL:(NSURL*)url;
//是否为初始化消息
- (BOOL)isBridgeLoadedURL:(NSURL*)urll;
//是否为调用消息
- (BOOL)isQueueMessageURL:(NSURL*)urll;
//答应未知消息
- (void)logUnkownMessage:(NSURL*)url;
//消息队列
- (NSString *)webViewJavascriptFetchQueyCommand;

@end
