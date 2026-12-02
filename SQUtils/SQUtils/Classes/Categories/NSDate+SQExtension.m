//
//  NSDate+SQExtension.m
//  APPSTART
//
//  Created by qwuser on 2019/6/14.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "NSDate+SQExtension.h"

@implementation NSDate (SQExtension)

+ (NSDate *)sqGetNowDate {
    return [NSDate date];
}
+ (NSInteger)sqGetNowTimeStamp {
    NSDate *nowDate = [self sqGetNowDate];
    NSTimeInterval timeInterval = [nowDate timeIntervalSince1970];
    NSInteger timeInt = timeInterval;
    return timeInt;
}
+ (NSString *)sqGetNowTimeStrWithTimeFormatter:(NSString *)formatter {
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    dateFormatter.dateFormat = formatter;
    NSString *ttimeStr = [dateFormatter stringFromDate:[self sqGetNowDate]];
    return ttimeStr;
}
+ (NSString *)sqGetTimeStrWithTimeStamp:(NSInteger)timeStamp timeFormatter:(NSString *)formatter {
    NSInteger iosTimeStamp = timeStamp>9999999999?timeStamp/1000:timeStamp;
    NSDate      *tdate = [NSDate dateWithTimeIntervalSince1970:iosTimeStamp];
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    dateFormatter.dateFormat = formatter;
    NSString    *ttimeStr = [dateFormatter stringFromDate:tdate];
    return ttimeStr;
}
+ (NSInteger)sqGetTimeStampWithTimeStr:(NSString *)timeStr timeFormatter:(NSString *)formatter {
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setTimeZone:[NSTimeZone timeZoneWithAbbreviation:@"UTC"]];  
    dateFormatter.dateFormat = formatter;
    NSDate  *tdate = [dateFormatter dateFromString:timeStr];
    NSInteger   timeStamp   = [tdate timeIntervalSince1970];
    return timeStamp;
}
@end
