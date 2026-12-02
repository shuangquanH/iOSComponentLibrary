//
//  SQAppManager.m
//  APPSTART
//
//  Created by qwuser on 2019/8/1.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "SQAppManager.h"
#import "SQViewController.h"

@interface SQAppManager ()
@property (strong, nonatomic) UIWindow *window;
@end


@implementation SQAppManager

/** 程序运行单利  */
+ (instancetype)shareManager {
    static SQAppManager *manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[SQAppManager alloc] init];
    });
    return manager;
}



/** 程序已经开始  */
- (void)startApplication:(UIApplication *)appcation withOptions:(NSDictionary *)launchOptions {
    //添加window视图
    [self addRootViewControllerWithAppcation:appcation];
    
}

/** 程序即将进入后台  */
- (void)applicationWillResignActive:(UIApplication *)application {
    [[UIApplication sharedApplication] beginReceivingRemoteControlEvents];
}

//添加window和主视图
- (void)addRootViewControllerWithAppcation:(UIApplication *)appcation {
    
    SQViewController *rootvc = [[SQViewController alloc] init];
    
    rootvc.title = @"首页";
    
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:rootvc];
    
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    
    self.window.backgroundColor = KCOLOR_WHITE;
    
    self.window.rootViewController = nav;
    
    [self.window makeKeyAndVisible];
}


@end
