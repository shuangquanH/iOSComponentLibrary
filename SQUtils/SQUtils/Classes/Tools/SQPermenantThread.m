//
//  SQPermenantThread.m
//  APPSTART
//
//  Created by qwuser on 2020/1/14.
//  Copyright © 2020 qwuser. All rights reserved.
//

#import "SQPermenantThread.h"


@interface SQThread : NSThread
@end

@implementation SQThread
- (void)dealloc {
    NSLog(@"SQThread线程对象销毁了---%s", __func__);
}
@end






static NSString *sqThreadName = @"SQTHREADNAMEKEY";

@interface SQPermenantThread()

@property (strong, nonatomic)   SQThread        *thread;
@property (assign, nonatomic)   BOOL             stoped;

@end


@implementation SQPermenantThread


#pragma mark public functions
- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.stoped = NO;
        
        //        WeakSelf(weak_self);
        
        //创建线程
        if (@available(iOS 10.0, *)) {
            self.thread = [[SQThread alloc] initWithBlock:^{
                
                //            //获取该线程的runloop并向该runloop里添加source/timer/observer
                //            NSPort *port = [[NSPort alloc] init];
                //            [[NSRunLoop currentRunLoop] addPort:port forMode:NSDefaultRunLoopMode];
                //
                //            //该run方法是无法停止的,它专门用来开启一个永不销毁的线程
                //            //[[NSRunLoop currentRunLoop] run];
                //
                //            //通过该while循环可以手动控制runloop的销毁
                //            while (weak_self && !weak_self.stoped) {
                //                NSDate *date = [NSDate distantFuture];
                //                [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:date];
                //            }
                
                
                //用c语言的方法实现runloop的无线循环,可以不需要属性stoped来标记
                //创建上下文
                CFRunLoopSourceContext context = {0};
                //创建source
                CFRunLoopSourceRef source = CFRunLoopSourceCreate(kCFAllocatorDefault, 0, &context);
                //添加source
                CFRunLoopAddSource(CFRunLoopGetCurrent(), source, kCFRunLoopDefaultMode);
                //释放source
                CFRelease(source);
                //启动runloop
                //重点:true是执行完一次循环后runloop直接返回,false是执行完之后继续等待新新消息 并sleep
                CFRunLoopRunInMode(kCFRunLoopDefaultMode, 1.0e10, false);
                NSLog(@"runloop执行完毕,已经退出");
                
            }];
        } else {
            // Fallback on earlier versions
        }
        self.thread.name = sqThreadName;
        [self.thread start];
    }
    return self;
}

- (void)executeTask:(void(^)(void))task {
    if (!self.thread || !task) return;
    
    //去子线程执行task
    [self performSelector:@selector(__task:) onThread:self.thread withObject:task waitUntilDone:NO];
    
}

- (void)stop {
    if (!self.thread) return;
    
    //去子线程停止runloop
    [self performSelector:@selector(__stop) onThread:self.thread withObject:nil waitUntilDone:YES];
}




#pragma mark private functions
- (void)__stop {
    //b先标记stoped为yes防止while循环再次激活runloop
    self.stoped = YES;
    
    //在子线程停止runloop
    CFRunLoopStop(CFRunLoopGetCurrent());
    
    //释放线程
    self.thread = nil;
}

- (void)__task:(void(^)(void))task {
    task();
}

- (void)dealloc {
    //对象本身销毁的时候停止属性对象线程的runloop并将该线程释放
    [self stop];
    
    NSLog(@"SQPermenant对象销毁了---%s", __func__);
}



@end
