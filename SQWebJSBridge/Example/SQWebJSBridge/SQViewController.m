//
//  SQViewController.m
//  SQWebJSBridge
//
//  Created by 黄双全 on 01/04/2021.
//  Copyright (c) 2021 黄双全. All rights reserved.
//

#import "SQViewController.h"
#import <WebKit/WebKit.h>
#import "WKWebViewJavascriptBridge.h"
#import <objc/runtime.h>

@interface WebViewInjection : NSObject
@end

@implementation WebViewInjection

+ (void)load {
    [super load];
    static dispatch_once_t predicate;
    dispatch_once(&predicate, ^{
        [self allowDisplayingKeyboardWithoutUserAction];
    });
}
+ (void)allowDisplayingKeyboardWithoutUserAction {
    Class class = NSClassFromString(@"WKContentView");
    NSOperatingSystemVersion iOS_11_3_0 = (NSOperatingSystemVersion){11, 3, 0};

    if ([[NSProcessInfo processInfo] isOperatingSystemAtLeastVersion: iOS_11_3_0]) {
        SEL selector = sel_getUid("_startAssistingNode:userIsInteracting:blurPreviousNode:changingActivityState:userObject:");
        Method method = class_getInstanceMethod(class, selector);
        IMP original = method_getImplementation(method);
        IMP override = imp_implementationWithBlock(^void(id me, void* arg0, BOOL arg1, BOOL arg2, BOOL arg3, id arg4) {
            ((void (*)(id, SEL, void*, BOOL, BOOL, BOOL, id))original)(me, selector, arg0, TRUE, arg2, arg3, arg4);
        });
        method_setImplementation(method, override);
    } else {
        SEL selector = sel_getUid("_startAssistingNode:userIsInteracting:blurPreviousNode:userObject:");
        Method method = class_getInstanceMethod(class, selector);
        IMP original = method_getImplementation(method);
        IMP override = imp_implementationWithBlock(^void(id me, void* arg0, BOOL arg1, BOOL arg2, id arg3) {
            ((void (*)(id, SEL, void*, BOOL, BOOL, id))original)(me, selector, arg0, TRUE, arg2, arg3);
        });
        method_setImplementation(method, override);
    }
}
@end








#define IPHONEXSeries           ([UIScreen mainScreen].bounds.size.height >= 810)
// 状态栏高度
#define STATUS_BAR_HEIGHT       (IPHONEXSeries ? 44.f : 20.f)
// 导航栏高度
#define NAVIGATION_BAR_HEIGHT   (IPHONEXSeries ? 88.f : 64.f)
// tabBar高度
#define TAB_BAR_HEIGHT          (IPHONEXSeries ? (49.f+34.f) : 49.f)
// home indicator
#define HOME_INDICATOR_HEIGHT   (IPHONEXSeries ? 34.f : 0.f)

@interface SQViewController () <WKUIDelegate, WKNavigationDelegate, UINavigationBarDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>

@property (nonatomic, strong) WKWebView *wkWebView;
@property (nonatomic, strong) WKWebViewJavascriptBridge *bridge;

@end

@implementation SQViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.view addSubview:self.wkWebView];
    [self.view addSubview:[self navbutton]];
    
    [self loadURL];
    [self useWKWebViewJavascriptBridge];

}



//使用WKWebViewJavascriptBridge
- (void)useWKWebViewJavascriptBridge {
    self.bridge = [WKWebViewJavascriptBridge bridgeForWebView:self.wkWebView];
    //如果要在ViewController中实现代理，就设置这个方法
    [self.bridge setWebViewDelegate:self];

    __weak typeof(self) weakSelf = self;

    //注册JS调用OC的函数名，handler是JS给的回调
    //JS第一个按钮点击事件
    [self.bridge registerHandler:@"firstClick" handler:^(id data, WVJBResponseCallback responseCallback) {
        //handler在主线程
        NSLog(@"html点击了第一个按钮!");
        responseCallback(@"第一次js调用oc成功的回调");

        dispatch_time_t delayTime = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(4.0 * NSEC_PER_SEC));
        dispatch_after(delayTime, dispatch_get_main_queue(), ^{
            responseCallback(@"第二次js调用oc成功的回调");
        });

        dispatch_time_t delayTime2 = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(8.0 * NSEC_PER_SEC));
        dispatch_after(delayTime2, dispatch_get_main_queue(), ^{
            responseCallback(@"第三次js调用oc成功的回调");
        });
    }];


    //JS第二个按钮点击事件
    [self.bridge registerHandler:@"secondClick" handler:^(id data, WVJBResponseCallback responseCallback) {
        NSLog(@"html点击了第二个按钮!");
        responseCallback(@"点击了第二个按钮的回调!");
    }];

    [self.bridge registerHandler:@"selectImage" handler:^(id data, WVJBResponseCallback responseCallback) {
        NSLog(@"html点击了第三个按钮!");
        UIImagePickerController *vc = [[UIImagePickerController alloc] init];
        vc.delegate = weakSelf;
        [weakSelf presentViewController:vc animated:YES completion:nil];
        responseCallback(@"点击了第三个按钮的回调!");
    }];
}

//OC调用JS
- (void)actionOfButton:(UIButton *)sender {
    [self.bridge callHandler:@"showTextOnDiv" data:@"OC调用了JS方法!!!!!!!!!" responseCallback:^(id responseData) {
        NSLog(@"showTextOnDiv的回调responseData = %@", responseData);
    }];
}

- (void)actionOfSendImage:(NSString *)imageStr {
    [self.bridge callHandler:@"showImageOnDiv" data:imageStr responseCallback:^(id responseData) {
        NSLog(@"respnseData = %@", responseData);
    }];
}





#pragma mark - WKNavigationDelegate
/**
 根据url来判断webview是否跳转到外部链接
 */
- (void)webView:(WKWebView *)webView decidePolicyForNavigationAction:(WKNavigationAction *)navigationAction decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler {
    decisionHandler(WKNavigationActionPolicyAllow);
}

/**
 根据服务器返回的响应头判断是否可以跳转外链
 */
- (void)webView:(WKWebView *)webView decidePolicyForNavigationResponse:(WKNavigationResponse *)navigationResponse decisionHandler:(void (^)(WKNavigationResponsePolicy))decisionHandler {
    decisionHandler(WKNavigationResponsePolicyAllow);
}

/**
 页面开始加载
 */
- (void)webView:(WKWebView *)webView didStartProvisionalNavigation:(WKNavigation *)navigation {
    
}

/**
 页面加载失败
 */
- (void)webView:(WKWebView *)webView didFailProvisionalNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    
}

/**
 当页面内容开始返回时调用
 */
- (void)webView:(WKWebView *)webView didCommitNavigation:(WKNavigation *)navigation {
    
}

/**
 页面加载完成时调用
 */
- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
    [webView evaluateJavaScript:@"document.title" completionHandler:^(id _Nullable title, NSError * _Nullable error) {
        self.title = title;
    }];
    NSLog(@"网页加载完成!");
}


#pragma mark - WKUIDelegate
// 创建一个新的WebView, 比如要打开一个word或PDF文件，需要在这里创建一个新的webView，再从decidePolicyForNavigationResponse代理方法中再给这个webView干掉
- (WKWebView *)webView:(WKWebView *)webView createWebViewWithConfiguration:(WKWebViewConfiguration *)configuration forNavigationAction:(WKNavigationAction *)navigationAction windowFeatures:(WKWindowFeatures *)windowFeatures {
    if (!navigationAction.targetFrame.isMainFrame) {
        //这里创建新的webview
    }
    return nil;
}


#pragma mark - Getter
- (WKWebView *)wkWebView {
    if (!_wkWebView) {
        CGRect frame = CGRectZero;
        frame = CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width, [UIScreen mainScreen].bounds.size.height-HOME_INDICATOR_HEIGHT);
        
        _wkWebView = [[WKWebView alloc] initWithFrame:frame];
        _wkWebView.navigationDelegate = self;
        _wkWebView.UIDelegate = self;
    }
    return _wkWebView;
}

- (void)loadURL {
//    NSURL *turl = [NSURL URLWithString:@"https://www.baidu.com"];
//    NSURLRequest *request = [NSURLRequest requestWithURL:turl];
//    [self.wkWebView loadRequest:request];
    
    NSURL *htmlUrl = [NSURL fileURLWithPath:[[NSBundle mainBundle] pathForResource:@"WKWebView" ofType:@"html"]];
    NSURLRequest *request = [NSURLRequest requestWithURL:htmlUrl];
    [self.wkWebView loadRequest:request];
}

- (UIButton *)navbutton {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    [button addTarget:self action:@selector(actionOfButton:) forControlEvents:UIControlEventTouchUpInside];
    button.frame = CGRectMake(20, 600, 30, 30);
    button.backgroundColor = [UIColor blueColor];
    return button;
}



#pragma mark -- UIImagePickerDelegate
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<NSString *,id> *)info {
    UIImage *resultImage = [info objectForKey:@"UIImagePickerControllerOriginalImage"];
    NSData *imgData = [self imageCompressToData:resultImage withMaxSize:1024];
    NSString *encodedImageStr = [imgData base64EncodedStringWithOptions:NSDataBase64Encoding64CharacterLineLength];
    [self dismissViewControllerAnimated:YES completion:nil];
    NSString *imageString = [self clearImageString:encodedImageStr];
    [self actionOfSendImage:imageString];
}











/** 压缩图片内存大小 */
- (NSData *)imageCompressToData:(UIImage *)image withMaxSize:(int)maxSize {
    CGSize sizeResult;
    if(image.size.width > image.size.height){
        float scale = image.size.width / maxSize;
        int height = image.size.height / scale;
        sizeResult = CGSizeMake(maxSize, height);
    } else {
        float scale = image.size.height/ maxSize;
        int width = image.size.width / scale;
        sizeResult = CGSizeMake(width, maxSize);
    }
    UIImage *resultImage;
    UIGraphicsBeginImageContextWithOptions(sizeResult, NO, 0);
    [image drawInRect:CGRectMake(0, 0, sizeResult.width, sizeResult.height)];
    resultImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    NSData *resultData=UIImageJPEGRepresentation(resultImage, 0.1);
    return resultData;
}

//清除base64串里面的东西
- (NSString *)clearImageString:(NSString *)str {
    NSString *temp = [str stringByReplacingOccurrencesOfString:@" " withString:@""];
    temp = [temp stringByReplacingOccurrencesOfString:@"\r" withString:@""];
    temp = [temp stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    return temp;
}

/** 获取图片在内存中占用的空间大小 */
+ (UInt64) getMemorySizeWithImg:(UIImage*)img{
    UInt64 cgImageBytesPerRow = CGImageGetBytesPerRow(img.CGImage);
    UInt64 cgImageHeight = CGImageGetHeight(img.CGImage);
    UInt64 size  = cgImageHeight * cgImageBytesPerRow;
    NSLog(@"MemorySize:%lu Bytes",(unsigned long)size);
    return size;
}






#pragma mark - Tools
- (BOOL)isBlankString:(NSString *)string {
    if (string == nil || string == NULL) {
        return YES;
    }
    if ([string isKindOfClass:[NSNull class]]) {
        return YES;
    }
    if ([[string stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]] length]==0) {
        return YES;
    }
    return NO;
}

- (NSString *)getURLString:(NSString *)string {
    NSError *error = nil;
    // URL regular expression
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:@"(http|https)://((\\w)*|([-])*)+([\\.|/]((\\w)*|([-])*))+" options:0 error:&error];
    if ( error ) {
        return nil;
    }
    
    NSTextCheckingResult *res = [regex firstMatchInString:string options:0 range:NSMakeRange(0, string.length)];
    if (res != nil) {
        return string;
    }
    return nil;
}

- (BOOL)isMatchWithString:(NSString *)string andPattern:(NSString *)pattern {
    NSError *error = nil;
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:pattern options:0 error:&error];
    if (error) {
        return NO;
    }
    NSTextCheckingResult *result = [regex firstMatchInString:string options:0 range:NSMakeRange(0, string.length)];
    return result ? YES : NO;
}

@end
