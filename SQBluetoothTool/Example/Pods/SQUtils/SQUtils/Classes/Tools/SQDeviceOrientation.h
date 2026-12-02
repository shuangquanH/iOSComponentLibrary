//
//  SQDeviceOrientation.h
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/15.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQDeviceOrientation : NSObject

/** 手动转屏 */
+ (void)changeOrientation:(UIInterfaceOrientation)orientation;

/*
 获取uuid
 */
+ (NSString *)getDeviceUDID;

@end

NS_ASSUME_NONNULL_END
