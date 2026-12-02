//
//  SQSocialUnits.h
//  SQSocialShare_Example
//
//  Created by 爵耳 on 2021/7/22.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef enum : NSUInteger {
    Sinaweibo,
    Whatspp,
    weixin,
    Facebook,
    Twitter,
    mqq,
    dingtalk,
    alipay,
    taobao,
    jdmobile,
} APPType;


NS_ASSUME_NONNULL_BEGIN

@interface SQSocialUnits : NSObject

/** 根据url判断是否存在本地,如果在本地返回本地路径url */
+ (NSURL *)fileDataIsInLocalWithUrl:(NSURL *)url;

/** 根据url地址获取本地磁盘保存路径 */
+ (NSString *)localPathForUrl:(NSURL *)url;

/** 根据url地址从网络下载文件 */
+ (NSData *)downloadFileDataWithUrl:(NSURL *)url;

/** 保存文件数据到本地磁盘路径 */
+ (void)saveData:(NSData *)data toLocalPath:(NSString *)localPath;





/** 根据名字和类型获取项目内文件的url *///[self getLocalFileWithName:@"imageName" type:@"png"]
+ (NSURL *)getLocalFileWithName:(NSString *)name type:(NSString *)type;

/** url转image */
+ (UIImage *)imageFromUrl:(NSURL *)url;

/** 根据最大边长压缩图片大小 */
+ (UIImage *)imageCompressToData:(UIImage *)image withMaxSize:(int)maxSize;

/** 判断手机是否安装某软件 */
+ (BOOL)judgeIsInstallThirdAppWithType:(APPType)appType;

@end

NS_ASSUME_NONNULL_END
