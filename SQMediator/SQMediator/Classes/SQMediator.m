//
//  SQMediator.m
//  SQMediator
//
//  Created by qwuser on 2020/8/19.
//  Copyright © 2020 qwuser. All rights reserved.
//

#import "SQMediator.h"


/** 请创建一个Target的类来实现方法的调用,例如:Target_HomeViewController.h  */
static NSString *const preFixForTarget = @"Target_";//target类的前缀

/** 请创建Target的类的方法和实现提供中间层的调用,例如:- (id)Action_HomeViewController:(NSDictionary *)param;  */
static NSString *const preFixForAction = @"Action_";//action方法的前缀


@implementation SQMediator {
    NSMutableDictionary     *_cachedTarget;
}


+ (instancetype)shareInstance {
    static SQMediator *mediator;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        mediator = [[SQMediator alloc] init];
        mediator->_cachedTarget = [NSMutableDictionary dictionary];
    });
    return mediator;
}

- (id)performTarget:(NSString *)targetName action:(NSString *)actionName params:(NSDictionary * _Nullable)params {
    //判断target和action
    if (targetName==nil || actionName==nil) {
        return nil;
    }
    
    //获取target的实例
    NSObject *target = [self getTargetInstanceWithTargetName:targetName];
    if (target == nil) {
        return nil;
    }

    
    //获取target的action
    SEL sel = [self getActionInstanceWithActionName:actionName];
    if (sel == nil) {
        return nil;
    }
    
    //判断target是否实现了action方法
    if (![target respondsToSelector:sel]) {
        [_cachedTarget removeObjectForKey:targetName];
        return nil;
    }
    
    return [self safePerformAction:sel target:target params:params];
}

//获取target的实例对象
- (id)getTargetInstanceWithTargetName:(NSString *)targetName {
    NSObject *target = _cachedTarget[targetName];
    if (target == nil) {
        NSString *targetClassString = [NSString stringWithFormat:@"%@%@", preFixForTarget, targetName];
        Class targetClass = NSClassFromString(targetClassString);
        target = [[targetClass alloc] init];
        _cachedTarget[targetName] = target;
    }
    if (target == nil) {
        return nil;
    }
    return target;
}
//获取target的action
- (SEL)getActionInstanceWithActionName:(NSString *)actionName {
    NSString *actionString = [NSString stringWithFormat:@"%@%@:", preFixForAction, actionName];
    SEL action = NSSelectorFromString(actionString);
    if (action == nil) {
        return nil;
    }
    return action;
}
//安全调用,过滤不符合返回值的方法
- (id)safePerformAction:(SEL)action target:(NSObject *)target params:(NSDictionary *)params {
    NSMethodSignature* methodSig = [target methodSignatureForSelector:action];
    if(methodSig == nil) {
        return nil;
    }
    
    const char* retType = [methodSig methodReturnType];
    if (strcmp(retType, @encode(void)) == 0) {
        NSInvocation *invocation = [NSInvocation invocationWithMethodSignature:methodSig];
        [invocation setArgument:&params atIndex:2];
        [invocation setSelector:action];
        [invocation setTarget:target];
        [invocation invoke];
        return nil;
    }

    if (strcmp(retType, @encode(NSInteger)) == 0) {
        NSInvocation *invocation = [NSInvocation invocationWithMethodSignature:methodSig];
        [invocation setArgument:&params atIndex:2];
        [invocation setSelector:action];
        [invocation setTarget:target];
        [invocation invoke];
        NSInteger result = 0;
        [invocation getReturnValue:&result];
        return @(result);
    }

    if (strcmp(retType, @encode(BOOL)) == 0) {
        NSInvocation *invocation = [NSInvocation invocationWithMethodSignature:methodSig];
        [invocation setArgument:&params atIndex:2];
        [invocation setSelector:action];
        [invocation setTarget:target];
        [invocation invoke];
        BOOL result = 0;
        [invocation getReturnValue:&result];
        return @(result);
    }

    if (strcmp(retType, @encode(CGFloat)) == 0) {
        NSInvocation *invocation = [NSInvocation invocationWithMethodSignature:methodSig];
        [invocation setArgument:&params atIndex:2];
        [invocation setSelector:action];
        [invocation setTarget:target];
        [invocation invoke];
        CGFloat result = 0;
        [invocation getReturnValue:&result];
        return @(result);
    }

    if (strcmp(retType, @encode(NSUInteger)) == 0) {
        NSInvocation *invocation = [NSInvocation invocationWithMethodSignature:methodSig];
        [invocation setArgument:&params atIndex:2];
        [invocation setSelector:action];
        [invocation setTarget:target];
        [invocation invoke];
        NSUInteger result = 0;
        [invocation getReturnValue:&result];
        return @(result);
    }

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Warc-performSelector-leaks"
    return [target performSelector:action withObject:params];
#pragma clang diagnostic pop
}






- (id)performActionWithUrl:(NSURL *)url {
    if (url == nil) {
        return nil;
    }
    
    //获取url中的targetName,这里可以做一些安全性考虑
    NSString *targetName = url.host;
    if (targetName == nil) {
        return nil;
    }
    
    //获取url中的actionName,这里也可以做一些安全性考虑
    NSString *actionName = url.path;
    if (actionName == nil) {
        return nil;
    }
    
    //获取url中的参数:
    NSMutableDictionary *params = [[NSMutableDictionary alloc] init];
    NSString *urlString = [url query];
    for (NSString *param in [urlString componentsSeparatedByString:@"&"]) {
        NSArray *elts = [param componentsSeparatedByString:@"="];
        if([elts count] < 2) continue;
        [params setObject:[elts lastObject] forKey:[elts firstObject]];
    }
    
    // 这个demo针对URL的路由处理非常简单，就只是取对应的target名字和method名字，但这已经足以应对绝大部份需求。如果需要拓展，可以在这个方法调用之前加入完整的路由逻辑
    id result = [self performTarget:targetName action:actionName params:params];
    
    return result;
}



- (UIViewController *)topViewController {
    UIWindow *keyWindow;
    if (@available(iOS 13.0, *)) {
        keyWindow = [UIApplication sharedApplication].windows.firstObject;
    } else {
        #pragma clang diagnostic push
        #pragma clang diagnostic ignored "-Wdeprecated-declarations"
        keyWindow = [UIApplication sharedApplication].keyWindow;
        #pragma clang diagnostic pop
    }
    UIViewController *topController = keyWindow.rootViewController;
    while (topController.presentedViewController) {
        topController = topController.presentedViewController;
    }
    return topController;
}

- (void)pushViewController:(UIViewController *)viewController animated:(BOOL)animated {
    UINavigationController *navigationController = (UINavigationController *)[self topViewController];
    if ([navigationController isKindOfClass:[UINavigationController class]] == NO) {
        if ([navigationController isKindOfClass:[UITabBarController class]]) {
            UITabBarController *tabbarController = (UITabBarController *)navigationController;
            navigationController = tabbarController.selectedViewController;
            if ([navigationController isKindOfClass:[UINavigationController class]] == NO) {
                navigationController = tabbarController.selectedViewController.navigationController;
            }
        } else {
            navigationController = navigationController.navigationController;
        }
    }
    
    if ([navigationController isKindOfClass:[UINavigationController class]]) {
        [navigationController pushViewController:viewController animated:animated];
    }
}

- (void)presentViewController:(UIViewController *)viewControllerToPresent animated:(BOOL)animated completion:(void (^ _Nullable)(void))completion {
    UIViewController *viewController = [self topViewController];
    if ([viewController isKindOfClass:[UINavigationController class]]) {
        UINavigationController *navigationController = (UINavigationController *)viewController;
        viewController = navigationController.topViewController;
    }
    if ([viewController isKindOfClass:[UIAlertController class]]) {
        UIViewController *viewControllerToUse = viewController.presentingViewController;
        [viewController dismissViewControllerAnimated:false completion:nil];
        viewController = viewControllerToUse;
    }
    if (viewController) {
        [viewController presentViewController:viewControllerToPresent animated:animated completion:completion];
    }
}



@end
