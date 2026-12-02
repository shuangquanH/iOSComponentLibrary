//
//  SQSocialUnits.m
//  SQSocialShare_Example
//
//  Created by 爵耳 on 2021/7/22.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQSocialUnits.h"

@implementation SQSocialUnits

/** 根据url判断是否存在本地,如果在本地返回本地路径url */
+ (NSURL *)fileDataIsInLocalWithUrl:(NSURL *)url {
    NSString *urlStr = url.absoluteString;
    if ([urlStr hasPrefix:@"file:"]) {
        return url;
    }
    NSString *localPath = [self localPathForUrl:url];
    if ([[NSFileManager defaultManager] fileExistsAtPath:localPath]) {
        return [NSURL fileURLWithPath:localPath];
    }
    return nil;
}


/** 根据url地址获取本地磁盘保存路径 */
+ (NSString *)localPathForUrl:(NSURL *)url {
    // 获取caches文件夹路径
    NSString * cachesPath = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) lastObject];
    //创建Download文件夹
    NSString * downloadImagesPath = [cachesPath stringByAppendingPathComponent:@"SQSocialDownload"];
    //判断文件夹是否存在,若不在则创建文件夹
    if (![[NSFileManager defaultManager] fileExistsAtPath:downloadImagesPath]) {
        [[NSFileManager defaultManager] createDirectoryAtPath:downloadImagesPath withIntermediateDirectories:YES attributes:nil error:nil];
    }
    //拼接url在沙盒中的路径(因为URL中有"/"，"/"表示的是下级目录的意思，要在存入前替换掉，所以用"_"代替)
    NSString *urlStr = url.absoluteString;
    NSString *filePath = [urlStr stringByReplacingOccurrencesOfString:@"https://" withString:@""];
    filePath = [filePath stringByReplacingOccurrencesOfString:@"http://" withString:@""];
    filePath = [filePath stringByReplacingOccurrencesOfString:@"/" withString:@"_"];
    filePath = [downloadImagesPath stringByAppendingPathComponent:filePath];
    NSArray  *array = [filePath componentsSeparatedByString:@"&"];
    filePath = array.firstObject;
    return filePath;
}

/** 根据url地址从网络下载文件 */
+ (NSData *)downloadFileDataWithUrl:(NSURL *)url {
    return [NSData dataWithContentsOfURL:url options:0 error:nil];
}

/** 保存文件数据到本地磁盘路径 */
+ (void)saveData:(NSData *)data toLocalPath:(NSString *)localPath {
    [[NSFileManager defaultManager] createFileAtPath:localPath contents:data attributes:nil];
}

+ (NSURL *)getLocalFileWithName:(NSString *)name type:(NSString *)type {
    NSString *filePath = [[NSBundle mainBundle] pathForResource:name ofType:type];
    return [NSURL fileURLWithPath:filePath];
}

+ (UIImage *)imageFromUrl:(NSURL *)url {
    NSData *date = [self downloadFileDataWithUrl:url];
    UIImage *image = [UIImage imageWithData:date];
    return image;
}

/** 压缩图片大小 */
+ (UIImage *)imageCompressToData:(UIImage *)image withMaxSize:(int)maxSize {
    CGSize sizeResult;
    if(image.size.width > image.size.height){
        float scale = image.size.width / maxSize;
        int height = image.size.height / scale;
        sizeResult = CGSizeMake(maxSize, height);
    } else {
        float scale = image.size.height/ maxSize;
        int width = image.size.width / scale;
        sizeResult = CGSizeMake(width, maxSize);
    }
    UIImage *resultImage;
    UIGraphicsBeginImageContextWithOptions(sizeResult, NO, 0);
    [image drawInRect:CGRectMake(0, 0, sizeResult.width, sizeResult.height)];
    resultImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return resultImage;
}

+ (BOOL)judgeIsInstallThirdAppWithType:(APPType)appType {
    switch (appType) {
        case Sinaweibo:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"Sinaweibo://"]];
            break;
        case Whatspp:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"Whatapp://"]];
            break;
        case weixin:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"weixin://"]];
            break;
        case Facebook:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"Facebook://"]];
            break;
        case Twitter:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"Twitter://"]];
            break;
        case mqq:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"mqq://"]];
            break;
        case dingtalk:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"dingtalk://"]];
            break;
        case alipay:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"alipay://"]];
            break;
        case taobao:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"taobao://"]];
            break;
        case jdmobile:
            return [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"openapp.jdMobile://"]];
            break;
        default:
            break;
    }
}

@end
