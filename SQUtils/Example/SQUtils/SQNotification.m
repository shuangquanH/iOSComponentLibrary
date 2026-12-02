//
//  SQNotification.m
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/8.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQNotification.h"

@implementation SQNotification

+ (void)checkUserNotificationEnable:(void(^)(BOOL enable))callback {
    
    if (@available(iOS 10.0, *)) {
        
        __block BOOL isOn = NO;
        
        UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
        
        [center getNotificationSettingsWithCompletionHandler:^(UNNotificationSettings * _Nonnull settings) {
            if (settings.notificationCenterSetting == UNNotificationSettingEnabled) {
                isOn = YES;
                callback(YES);
            }else {
                isOn = NO;
                callback(NO);
            }
        }];
        
    }else {
        
        if ([[UIApplication sharedApplication] currentUserNotificationSettings].types == UIUserNotificationTypeNone){
            
            callback(NO);
            
        }else {
            callback(YES);
        }
        
    }
}

+ (void)goToAppSystemSetting {
    
    UIApplication *application = [UIApplication sharedApplication];
    
    NSURL *url = [NSURL URLWithString:UIApplicationOpenSettingsURLString];
    
    if ([application canOpenURL:url]) {
        
        if (@available(iOS 10.0, *)) {
            if ([application respondsToSelector:@selector(openURL:options:completionHandler:)]) {
                [application openURL:url options:@{} completionHandler:nil];
            }
        }else {
            [application openURL:url];
        }
        
    }
}

// 移除某一个指定的通知
+ (void)removeOneNotificationWithID:(NSString *)noticeId {
    
    if (@available(iOS 10.0, *)) {
        
        UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
        
        [center getPendingNotificationRequestsWithCompletionHandler:^(NSArray<UNNotificationRequest *> * _Nonnull requests) {
            for (UNNotificationRequest *req in requests){
                NSLog(@"存在的ID:%@\n",req.identifier);
            }
            NSLog(@"移除currentID:%@",noticeId);
        }];
        
        [center removePendingNotificationRequestsWithIdentifiers:@[noticeId]];
        
    }else {
        
        NSArray *array=[[UIApplication sharedApplication] scheduledLocalNotifications];
        
        for (UILocalNotification *localNotification in array){
            
            NSDictionary *userInfo = localNotification.userInfo;
            
            NSString *obj = [userInfo objectForKey:@"noticeId"];
            
            if ([obj isEqualToString:noticeId]) {
                [[UIApplication sharedApplication] cancelLocalNotification:localNotification];
            }
        }
        
    }
}

// 移除所有通知
+ (void)removeAllNotification {
    if (@available(iOS 10.0, *)) {
        UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
        [center removeAllPendingNotificationRequests];
    }else {
        [[UIApplication sharedApplication] cancelAllLocalNotifications];
    }
}



+ (void)addLocalNoticeWithTitle:(NSString *)title
                       subtitle:(NSString *)subtitle
                           body:(NSString *)body
    IntervalNotificationTrigger:(UNTimeIntervalNotificationTrigger *)trigger
                       noticeId:(NSString *)noticeId {
    
    if (@available(iOS 10.0, *)) {
        UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
        UNMutableNotificationContent *content = [[UNMutableNotificationContent alloc] init];
        
        content.title = title;
        content.subtitle = subtitle;
        content.body = body;
        content.sound = [UNNotificationSound defaultSound];
        //添加自定义声音
        //content.sound = [UNNotificationSound soundNamed:@"Alert_ActivityGoalAttained_Salient_Haptic.caf"];
        
        content.badge = @1;// 角标 （我这里测试的角标无效，暂时没找到原因）
        
        // 添加通知的标识符，可以用于移除，更新等操作
        UNNotificationRequest *request = [UNNotificationRequest requestWithIdentifier:noticeId content:content trigger:trigger];
        
        [center addNotificationRequest:request withCompletionHandler:^(NSError *_Nullable error) {
            NSLog(@"成功添加推送");
        }];
        
    }else {
        
        UILocalNotification *notif = [[UILocalNotification alloc] init];
        
        // 发出推送的日期
        notif.fireDate = [NSDate dateWithTimeIntervalSince1970:trigger.timeInterval];
        
        notif.alertTitle = title;
        notif.alertBody = body;
        
        notif.userInfo = @{@"noticeId":noticeId};
        
        notif.applicationIconBadgeNumber = 1;// 角标
        
        notif.soundName = UILocalNotificationDefaultSoundName;// 提示音
        
        // 每周循环提醒
        notif.repeatInterval = NSCalendarUnitWeekOfYear;
        
        [[UIApplication sharedApplication] scheduleLocalNotification:notif];
    }
}





@end
