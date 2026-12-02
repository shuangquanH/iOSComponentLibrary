//
//  SQPermenantThread.h
//  APPSTART
//
//  Created by qwuser on 2020/1/14.
//  Copyright © 2020 qwuser. All rights reserved.
//

#import <Foundation/Foundation.h>

//通过runloop实现线程保活,异步执行相关代码

NS_ASSUME_NONNULL_BEGIN

@interface SQPermenantThread : NSObject

//异步执行方法
- (void)executeTask:(void(^)(void))task;

//可以不调用,自动释放
- (void)stop;

@end

NS_ASSUME_NONNULL_END
