//
//  SQWebJSBridge_Example
//
//  Created by 爵耳 on 2021/1/4.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "WebViewJavascriptBridge_JS.h"

NSString * WebViewJavascriptBridge_js() {
    #define __wvjb_js_func__(x) #x
    
    static NSString * preprocessorJSCode = @__wvjb_js_func__(
                                                             ;(function() {
        
        //OC中会根据下面这两个值一起判断是否属于WebViewJavaScriptBridge框架的消息
        var CUSTOM_SCHEME_MESSAGE = 'https://__wvjb_queue_message__';
        
        //iFrame，用来被OC拦截url的
        var messagingIframe;
        
        //存放oc调用js的方法名和函数
        var messageHandlers = {};
        
        //存放js调用oc的JSON类型对象{函数名和参数}的列表
        var sendMessageQueue = [];
        
        //存放js调用oc后,oc给的回调的方法名和函数
        var responseCallbacks = {};
        
        
        console.log("JSBridge初始化......");
        if (!window.WebViewJavascriptBridge) {
            window.WebViewJavascriptBridge = {
                registerHandler: registerHandler,
                callHandler: callHandler,
                _fetchQueue: _fetchQueue,
                _handleMessageFromObjC: _handleMessageFromObjC
            };
        }
        
        messagingIframe = document.createElement('iframe');
        messagingIframe.style.display = 'none';
        messagingIframe.src = CUSTOM_SCHEME_MESSAGE;
        document.documentElement.appendChild(messagingIframe);
        setTimeout(_callWVJBCallbacks, 0);
        console.log("JSBridge初始化完成!");
        
        
        //注册oc调用js的函数名和回调到WebViewJavaScriptBridge对象
        function registerHandler(handlerName, handler) {
            console.log("JSBridge: registHandler:" + handlerName);
            messageHandlers[handlerName] = handler;
        }
        
        //js调用oc方法的函数
        function callHandler(handlerName, data, responseCallback) {
            console.log("JSBridge: callHandler:" + handlerName);
            if (arguments.length == 2 && typeof data == 'function') {
                responseCallback = data;
                data = null;    }
            //给oc发送有回调的消息
            _doSend({handlerName:handlerName, data:data}, responseCallback);
        }
        
        //获取JS的调用OC的消息组，把JS的消息数组转换成JSON字符串
        function _fetchQueue() {
            var messageQueueString = JSON.stringify(sendMessageQueue);
            sendMessageQueue = [];
            return messageQueueString;
        }
        
        //收到oc的消息,1.有responseId为js调用oc后,oc给的回应,2.有callbackId为oc调用js后,js给oc的回应
        //类型1的函数数据保存在responseCallbacks中,类型2的函数数据保存在messageHandlers中
        function _handleMessageFromObjC(messageJSON) {
            var message = JSON.parse(messageJSON);
            var messageHandler;
            var responseCallback;

            if (message.responseId) {//js调用oc后,oc给的回应
                responseCallback = responseCallbacks[message.responseId];
                if (!responseCallback) { return; }
                responseCallback(message.responseData);
                
            } else {
                if (message.callbackId) {//oc调用js后,js给的回应
                    var callbackResponseId = message.callbackId;
                    //创建一个带responseData参数的函数,js将相应的参数传递给oc
                    responseCallback = function(responseData) {
                        //给oc发送没有回调的消息
                        _doSend({handlerName:message.handlerName, responseId:callbackResponseId, responseData:responseData});
                    };
                }
                //调用js之前注册过的函数
                var handler = messageHandlers[message.handlerName];
                if (handler) {
                    console.log("JSBridge: receivedHandler:" + message.handlerName);
                    handler(message.data, responseCallback);
                }
            }
        }
        

        //发送消息给oc,如果有responseCallback,则需保存到responseCallbacks,供oc的回调时调用
        function _doSend(message, responseCallback) {
            if (responseCallback) {
                var callbackId = message["handlerName"];
                responseCallbacks[callbackId] = responseCallback;
                message['callbackId'] = callbackId;
            }
            sendMessageQueue.push(message);
            messagingIframe.src = CUSTOM_SCHEME_MESSAGE;
        }
        
        function _callWVJBCallbacks() {//将bridge对象通过window.WVJBCallbacks返回给注册调用者
            var callbacks = window.WVJBCallbacks;
            delete window.WVJBCallbacks;
            for (var i=0; i<callbacks.length; i++) {
                if(typeof callbacks[i] === "function"){
                    callbacks[i](WebViewJavascriptBridge);
                }
            }
        }
        
    })();
                                                             ); // END preprocessorJSCode
    
#undef __wvjb_js_func__
    return preprocessorJSCode;
};
