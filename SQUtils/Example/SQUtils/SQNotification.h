//
//  SQNotification.h
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/8.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UserNotifications/UserNotifications.h>


NS_ASSUME_NONNULL_BEGIN


@interface SQNotification : NSObject

/** 检查通知权限 */
+ (void)checkUserNotificationEnable:(void(^)(BOOL enable))callback;

/** 去应用设置打开通知权限 */
+ (void)goToAppSystemSetting;

/** 根据id移出某个通知 */
+ (void)removeOneNotificationWithID:(NSString *)noticeId;

/** 移出所有通知 */
+ (void)removeAllNotification;






// 多少秒后发送,可以将固定的日期转化为时间
// repeats，是否重复，如果重复的话时间必须大于60s，要不会报错
// UNTimeIntervalNotificationTrigger *trigger = [UNTimeIntervalNotificationTrigger triggerWithTimeInterval:60 repeats:NO];

/*
//如果想重复可以使用这个,按日期
// 周一早上 8：00 上班
NSDateComponents *components = [[NSDateComponents alloc] init];
// 注意，weekday默认是从周日开始
components.weekday = 2;
components.hour = 8;
UNCalendarNotificationTrigger *calendarTrigger = [UNCalendarNotificationTrigger triggerWithDateMatchingComponents:components repeats:YES];
*/

+ (void)addLocalNoticeWithTitle:(NSString *)title
                       subtitle:(NSString *)subtitle
                           body:(NSString *)body
    IntervalNotificationTrigger:(UNTimeIntervalNotificationTrigger *)trigger
                       noticeId:(NSString *)noticeId;

@end

NS_ASSUME_NONNULL_END
