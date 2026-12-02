//
//  NSString+SQExtension.h
//  APPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSString (SQExtension)

/** 判断是否为空字符串 */
+ (BOOL)isNullStr:(NSString *)str;

/** 判断是否是手机号 */
- (BOOL)isMobilePhone;

//获取当前时间时间戳float格式
+ (NSTimeInterval)getNowDateTimestampToInterval;

//获取当前时间时间戳string格式
+ (NSString *)getNowDateTimestampToString;

//获取当前时间格式，需要传入时间格式eg:(@"yyyy-MM-dd HH:mm:ss")
+ (NSString *)getNowDateTimeWithFormatter:(NSString *)format;

/** 时间戳(string格式)转换成几分钟前，几天前，几个月前，几年前 */
- (NSString *)sqTimestampToTimesAgo;

/** 时间戳(string格式)转时间格式  */
- (NSString *)sqToDateStringByFormatter:(NSString *)formatter;

/**解析url中的某个参数*/
- (NSString *)sqUrlAnalyWithItem:(NSString *)item;

/**根据关键字截取后面的字符串(包含关键字)*/
- (NSString *)sqSubStringWithKeyword:(NSString *)keyWord;

/** 根据高度计算文字宽度  */
- (CGFloat)sqGetWidthWithFont:(UIFont *)font height:(CGFloat)height;

/**根据宽度计算文字高度*/
-(CGFloat)sqGetHeightWithFont:(UIFont *)font width:(CGFloat)width;

/**根据宽度计算文字高度(带行间距)*/
-(CGFloat)sqGetHeightWithFont:(UIFont *)font width:(CGFloat)width lineSpace:(CGFloat)lineSpace;

/**根据宽度计算文字高度(带行NSMutableParagraphStyle)*/
-(CGFloat)sqGetHeightWithFont:(UIFont *)font width:(CGFloat)width paragraphStyle:(NSMutableParagraphStyle *)paragraphStyle;

/** gbk字符串转data */
- (NSData *)sqGBKStrToData;

@end

NS_ASSUME_NONNULL_END
