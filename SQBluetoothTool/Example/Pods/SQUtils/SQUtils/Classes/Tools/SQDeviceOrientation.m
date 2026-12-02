//
//  SQDeviceOrientation.m
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/15.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQDeviceOrientation.h"
#import <AdSupport/AdSupport.h>

@implementation SQDeviceOrientation

/** 手动转屏 */
+ (void)changeOrientation:(UIInterfaceOrientation)orientation {
    NSInteger val = orientation;
    if ([[UIDevice currentDevice] respondsToSelector:@selector(setOrientation:)]) {
        SEL selector = NSSelectorFromString(@"setOrientation:");
        NSInvocation *invocation = [NSInvocation invocationWithMethodSignature:[UIDevice instanceMethodSignatureForSelector:selector]];
        [invocation setSelector:selector];
        [invocation setTarget:[UIDevice currentDevice]];
        [invocation setArgument:&val atIndex:2];
        [invocation invoke];
    }
}

+ (NSString *)getDeviceUDID {
    NSString *udid = [[[ASIdentifierManager sharedManager] advertisingIdentifier] UUIDString];
    return udid;
    




}

@end
