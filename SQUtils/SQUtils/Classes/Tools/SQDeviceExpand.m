//
//  SQDeviceExpand.m
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/15.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQDeviceExpand.h"
#import "SQHook.h"
#import <AdSupport/AdSupport.h>

static UIInterfaceOrientation k_orientation;
@implementation SQDeviceExpand

+ (void)initialize {
    Class class = [UIApplication sharedApplication].delegate.class;
    [SQHook hookClass:class fromSelector:@selector(application:supportedInterfaceOrientationsForWindow:) fromeClassIsClassMethod:NO toClass:self toSelector:@selector(application:supportedInterfaceOrientationsForWindow:) toClassisClassMethod:YES];
}
/** 手动转屏 */
+ (void)changeOrientation:(UIInterfaceOrientation)orientation {
    k_orientation = orientation;
    if ([[UIDevice currentDevice] respondsToSelector:@selector(setOrientation:)]) {
        SEL selector = NSSelectorFromString(@"setOrientation:");
        NSInvocation *invocation = [NSInvocation invocationWithMethodSignature:[UIDevice instanceMethodSignatureForSelector:selector]];
        [invocation setSelector:selector];
        [invocation setTarget:[UIDevice currentDevice]];
        [invocation setArgument:&k_orientation atIndex:2];
        [invocation invoke];
    }
}

+ (UIInterfaceOrientationMask)application:(UIApplication *)application supportedInterfaceOrientationsForWindow:(UIWindow *)window {
    if (k_orientation==3) {
        return UIInterfaceOrientationMaskLandscapeLeft;
    }
    if (k_orientation==4) {
        return UIInterfaceOrientationMaskLandscapeRight;
    }
    return UIInterfaceOrientationMaskPortrait;
}

+ (NSString *)getDeviceUDID {
    NSString *udid = [[[ASIdentifierManager sharedManager] advertisingIdentifier] UUIDString];
    return udid;
}

+ (void)openInSystembrowserWithUrl:(NSString *)url {
    NSURL *turl = [NSURL URLWithString:url];
    if ([[UIApplication sharedApplication] canOpenURL:turl]) {
        if (@available(iOS 10.0, *)) {
            [[UIApplication sharedApplication] openURL:turl options:@{} completionHandler:^(BOOL success) {}];
        } else {
            [[UIApplication sharedApplication] openURL:turl];
        }
    }
}

+ (void)keepScreenLightNormallyOn:(BOOL)on {
    [[UIApplication sharedApplication] setIdleTimerDisabled:on];
}


@end
