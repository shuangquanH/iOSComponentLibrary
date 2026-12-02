//
//  SQGCD.h
//  SQUtils_Example
//
//  Created by 爵耳 on 2022/2/21.
//  Copyright © 2022 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQGCD : NSObject

/**异步执行代码*/
+ (void)GCDperformAsynchronous:(void(^)(void))block;

/**主线程执行代码*/
+ (void)GCDperformMainchronous:(void(^)(void))block;

/** 延时执行  */
+ (void)GCDDelayed:(float)time action:(void(^)(void))method;

/** 重复执行  */
+ (void)GCDRepidDelayed:(float)time action:(void(^)(void))method;

@end

NS_ASSUME_NONNULL_END
