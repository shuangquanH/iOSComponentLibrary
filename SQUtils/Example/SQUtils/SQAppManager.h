//
//  SQAppManager.h
//  APPSTART
//
//  Created by qwuser on 2019/8/1.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "AppDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface SQAppManager : NSObject

+ (instancetype)shareManager;


/** 启动时调用 */
- (void)startApplication:(UIApplication *)appcation withOptions:(NSDictionary *)launchOptions;

- (void)applicationWillResignActive:(UIApplication *)application;

@end

NS_ASSUME_NONNULL_END
