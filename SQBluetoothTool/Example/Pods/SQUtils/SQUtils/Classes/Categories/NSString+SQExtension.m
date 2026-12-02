//
//  NSString+SQExtension.m
//  APPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "NSString+SQExtension.h"


@implementation NSString (SQExtension)

+ (BOOL)isNullStr:(NSString *)str {
    if (str == nil) {
        return YES;
    }
    if ([str isKindOfClass:[NSNull class]]) {
        return YES;
    }
    NSCharacterSet *set = [NSCharacterSet whitespaceCharacterSet];
    if ([str stringByTrimmingCharactersInSet:set].length==0) {
        return YES;
    }
    NSCharacterSet *set2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    NSString *trimmedStr = [str stringByTrimmingCharactersInSet:set2];
    if (!trimmedStr.length) {
        return YES;
    }

    return NO;
}

/**
 *  判断是否是手机号
 *
 *  @return 是否是手机号
 */
- (BOOL)isMobilePhone {
    NSString *regex = @"^1[3|4|5|7|8][0-9]\\d{8}";
    return [self checkWithPredicate:regex];
}

/**
 *  使用正则表达式校验字符串
 *
 *  @return 使用正则表达式，校验是否通过
 */
- (BOOL)checkWithPredicate:(NSString *)preStr {
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", preStr];
    
    return [predicate evaluateWithObject:self];
}

//获取当前时间时间戳float格式
+ (NSTimeInterval)getNowDateTimestampToInterval {
    NSDate  *date = [NSDate dateWithTimeIntervalSinceNow:0];
    NSTimeInterval interval = [date timeIntervalSince1970]*1000;
    return interval;
}
//获取当前时间时间戳string格式
+ (NSString *)getNowDateTimestampToString {
    NSTimeInterval  interval = [self getNowDateTimestampToInterval];
    NSString *timeString = [NSString stringWithFormat:@"%f", interval];
    return timeString;
}

//获取当前时间格式，需要传入时间格式eg:(@"yyyy-MM-dd HH:mm:ss")
+ (NSString *)getNowDateTimeWithFormatter:(NSString *)format {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    [formatter setDateFormat:format];
    NSString *dateTime = [formatter stringFromDate:[NSDate date]];
    return dateTime;
}

- (NSString *)sqTimestampToTimesAgo {
    // 获取当前时时间戳 1466386762.345715 十位整数 6位小数
    NSTimeInterval currentTime = [[NSDate date] timeIntervalSince1970];
    //时间戳string格式转换成NSTimeInterval格式
    NSTimeInterval createTime = [self longLongValue]/1000;
    // 时间差
    NSTimeInterval time = currentTime - createTime;
    if (time<60) {
        return  [NSString stringWithFormat:@"刚刚"];
    }
    NSInteger sec = time/60;
    if (sec<60) {
        return  [NSString stringWithFormat:@"%ld分钟前",sec];
    }
    // 秒转小时
    NSInteger hours = time/3600;
    if (hours<24) {
        return  [NSString stringWithFormat:@"%ld小时前",hours];
    }
    //秒转天数
    NSInteger days = time/3600/24;
    if (days < 30) {
        return  [NSString stringWithFormat:@"%ld天前",days];
    }
    //秒转月
    NSInteger months = time/3600/24/30;
    if (months < 12) {
        return  [NSString stringWithFormat:@"%ld月前",months];
    }
    //秒转年
    NSInteger years = time/3600/24/30/12;
    return      [NSString stringWithFormat:@"%ld年前",years];
}

- (NSString *)sqToDateStringByFormatter:(NSString *)formatter {
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    dateFormatter.dateFormat = formatter;
    NSInteger time = self.length>10?[self integerValue]/1000:[self integerValue];
    NSDate *date = [NSDate dateWithTimeIntervalSince1970:time];
    return [dateFormatter stringFromDate:date];
}

- (NSString *)timestamp:(int)timeStamp formatter:(NSString *)formatter {
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    dateFormatter.dateFormat = formatter;
    NSDate *date = [NSDate dateWithTimeIntervalSince1970:timeStamp];
    return [dateFormatter stringFromDate:date];
}

- (NSString *)sqUrlAnalyWithItem:(NSString *)item {
    NSError *error;
    NSString *regTags=[[NSString alloc] initWithFormat:@"(^|&|\\?)+%@=+([^&]*)(&|$)",item];
    NSRegularExpression *regex = [NSRegularExpression
                                  regularExpressionWithPattern:regTags
                                  options:NSRegularExpressionCaseInsensitive
                                  error:&error];
    // 执行匹配的过程
    NSArray *matches = [regex matchesInString:self
                                      options:0
                                        range:NSMakeRange(0, [self length])];
    for (NSTextCheckingResult *match in matches) {
        NSString *tagValue = [self substringWithRange:[match rangeAtIndex:2]];  // 分组2所对应的串
        return tagValue;
    }
    return @"";
}

- (NSString *)sqSubStringWithKeyword:(NSString *)keyWord {
    NSRange range = [self rangeOfString:keyWord]; //现获取要截取的字符串位置
    NSString * result = [self substringFromIndex:range.location]; //截取字符串
    return result;
}

- (CGFloat)sqGetWidthWithFont:(UIFont *)font height:(CGFloat)height {
    NSDictionary *dic = @{NSFontAttributeName : font};
    CGRect infoRect =   [self boundingRectWithSize:CGSizeMake(CGFLOAT_MAX, height) options:NSStringDrawingUsesLineFragmentOrigin | NSStringDrawingUsesFontLeading attributes:dic context:nil];
    return infoRect.size.width;
}


-(CGFloat)sqGetHeightWithFont:(UIFont *)font width:(CGFloat)width {
    NSDictionary *dic = @{NSFontAttributeName : font};
    CGSize size=[self boundingRectWithSize:CGSizeMake(width, MAXFLOAT) options:NSStringDrawingUsesLineFragmentOrigin attributes:dic context:nil].size;
    return size.height;
}

-(CGFloat)sqGetHeightWithFont:(UIFont *)font width:(CGFloat)width lineSpace:(CGFloat)lineSpace {
    NSMutableParagraphStyle *paraStyle = [[NSMutableParagraphStyle alloc] init];
    paraStyle.lineBreakMode = NSLineBreakByWordWrapping;
    paraStyle.alignment = NSTextAlignmentJustified;
    paraStyle.lineSpacing = lineSpace; //设置行间距
    paraStyle.hyphenationFactor = 1.0;
    NSDictionary *dic=@{NSFontAttributeName:font, NSParagraphStyleAttributeName:paraStyle, NSKernAttributeName:@0};
    CGSize size=[self boundingRectWithSize:CGSizeMake(width, MAXFLOAT) options:NSStringDrawingUsesLineFragmentOrigin attributes:dic context:nil].size;
    return size.height;
}

-(CGFloat)sqGetHeightWithFont:(UIFont *)font width:(CGFloat)width paragraphStyle:(NSMutableParagraphStyle *)paragraphStyle {
    NSDictionary *dic=@{NSFontAttributeName:font, NSParagraphStyleAttributeName:paragraphStyle, NSKernAttributeName:@0};
    CGSize size=[self boundingRectWithSize:CGSizeMake(width, MAXFLOAT) options:NSStringDrawingUsesLineFragmentOrigin attributes:dic context:nil].size;
    return size.height;
}

- (NSData *)sqGBKStrToData {
    NSStringEncoding enc = CFStringConvertEncodingToNSStringEncoding(kCFStringEncodingGB_18030_2000);
    return [self dataUsingEncoding:enc];
}
@end
