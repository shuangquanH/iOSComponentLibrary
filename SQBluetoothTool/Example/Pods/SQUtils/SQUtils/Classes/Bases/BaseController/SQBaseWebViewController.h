//
//  SQBaseWebViewController.h
//  SQAPPSTART
//
//  Created by apple on 2018/4/25.
//  Copyright © 2018年 apple. All rights reserved.
//  webviewController基类（所有webviewController请继承自本控制器）

#import "SQBaseViewController.h"


@interface SQBaseWebViewController : SQBaseViewController

/** 必传参数（地址） */
@property (nonatomic, copy) NSString        *webUrl;

/** 网络加载超时时间 */
@property (nonatomic,assign) NSInteger timeOut;

/** 注册js方法数组 */
@property (nonatomic, strong) NSArray <NSString *> *jsMethods;

/** js调用oc, name:方法名,body:参数 */
@property (nonatomic,copy) void(^jscallback)(NSString *name, NSString *body);

/** oc调用js方法及回调 *///eg:@"remarkCount(0)",()内必须传值
- (void)ocCallJsWithMethodName:(NSString    *)method back:(void(^)(id))block;




@end
