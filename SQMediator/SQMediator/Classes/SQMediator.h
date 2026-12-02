//
//  SQMediator.h
//  SQMediator
//
//  Created by qwuser on 2020/8/19.
//  Copyright © 2020 qwuser. All rights reserved.
//  组件化调用通信中间层

//请在需要调用组件的地方import SQMediator.h

//若调用组件方法,需要创建相应组件的Target类并实现相关的实例方法,实例方法要有一个NSDictionary类型的参数

//中间组件在调用这个类的实例方法时会生成这个类的实例对象并缓存,所以无需每次调用的时候都要重新创建实例

//因为方法参数为NSDictionary类型,所以可以传递nsdata\uiimage\block回调等各种形式的参数

//因为参数类型是NSDictionary,所以需要在Target类说明这个类需要传递的参数和类型,如是block,需要对block回调参数进行说明

//因为传递target\action\参数等不合理或者无需返回对象给调用者,所以perform返回的内容也可能为空,调用者需要作出判断


#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

#define SQMediatorInstance [SQMediator shareInstance]

@interface SQMediator : NSObject

+ (instancetype)shareInstance;


// 远程App调用入口,url.host对应target,url.path对应action
- (id)performActionWithUrl:(NSURL *)url;

// 本地组件调用入口,target为调用者,action为方法,param为参数
- (id)performTarget:(NSString *)targetName action:(NSString *)actionName params:(NSDictionary * _Nullable)params;


- (UIViewController * _Nullable)topViewController;

- (void)pushViewController:(UIViewController *)viewController animated:(BOOL)animated;

- (void)presentViewController:(UIViewController *)viewControllerToPresent animated:(BOOL)animated completion:(void (^ _Nullable )(void))completion;


@end



NS_ASSUME_NONNULL_END
