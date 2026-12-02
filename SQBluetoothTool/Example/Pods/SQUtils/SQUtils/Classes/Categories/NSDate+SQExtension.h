//
//  NSDate+SQExtension.h
//  APPSTART
//
//  Created by qwuser on 2019/6/14.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSDate (SQExtension)


/** 获取当前时间时间戳  */
+ (NSInteger)sqGetNowTimeStamp;

/** 获取当前时间字符串  @"yyy/MM/dd" */
+ (NSString *)sqGetNowTimeStrWithTimeFormatter:(NSString *)formatter;


/** 根据时间戳和时间格式返回字符串
    传入:1503100800 和 @"yyy/MM/dd",   返回@"2017/08/19"
 */
+ (NSString *)sqGetTimeStrWithTimeStamp:(NSInteger)timeStamp timeFormatter:(NSString *)formatter;

/** 根据时间字符串和时间格式返回时间戳
    传入:@"2017/08/19" 和 @"yyy/MM/dd",    返回:1503100800
*/
+ (NSInteger)sqGetTimeStampWithTimeStr:(NSString *)timeStr timeFormatter:(NSString *)formatter;

@end

NS_ASSUME_NONNULL_END
