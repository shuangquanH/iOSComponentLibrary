//
//  SQGCD.m
//  SQUtils_Example
//
//  Created by 爵耳 on 2022/2/21.
//  Copyright © 2022 黄双全. All rights reserved.
//

#import "SQGCD.h"

@implementation SQGCD


+ (void)GCDperformAsynchronous:(void(^)(void))block {
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    dispatch_async(queue, block);
}

+ (void)GCDperformMainchronous:(void(^)(void))block {
    dispatch_async(dispatch_get_main_queue(), block);
}

+ (void)GCDDelayed:(float)time action:(void(^)(void))method {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(time * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        method();
    });
}

static dispatch_source_t timer;
+ (void)GCDRepidDelayed:(float)time action:(void(^)(void))method {
    // 队列,主队列，将来 的回调放在哪个队列中
    dispatch_queue_t queue = dispatch_get_main_queue();
    // 创建定时器
    timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
    // 设置时间
    uint64_t start = time; // 0秒后开始执行
    uint64_t interval = time; // 每隔time秒执行
    dispatch_source_set_timer(timer,
                              dispatch_time(DISPATCH_TIME_NOW, start * NSEC_PER_SEC),
                              interval * NSEC_PER_SEC, 0);
    // 设置回调
    dispatch_source_set_event_handler(timer, ^{
        method();
    });
    // 启动定时器
    dispatch_resume(timer);
}


@end
