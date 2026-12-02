//
//  SQYYCache.m
//  Fascinate
//
//  Created by apple on 2018/4/17.
//  Copyright © 2018年 Calvien. All rights reserved.
//

#import "SQYYCache.h"
#import "YYCache.h"

#define KCACHELISTCOUNT 50//最大缓存数

static YYCache      *cacheDataManager;//存储数据
static YYKVStorage  *cacheFileManager;//存储文件


/**在要缓存的model.m中添加一下两个方法,即可
 
 // 直接添加以下代码即可自动完成
 - (id)initWithCoder:(NSCoder *)aDecoder {
 self = [super init];
 return [self yy_modelInitWithCoder:aDecoder];
 }
 - (void)encodeWithCoder:(NSCoder *)aCoder {
 [self yy_modelEncodeWithCoder:aCoder];
 }
 
 
 */

@implementation SQYYCache

+ (void)initialize {
    cacheDataManager = [YYCache cacheWithName:@"SQ_KModelContentListCacheKey"];
    NSString *downloadDir = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) lastObject];
    cacheFileManager  = [[YYKVStorage alloc] initWithPath:downloadDir type: YYKVStorageTypeFile];
}

/** 保存到顶部  */
+ (void)saveTopContentList:(NSArray    *)arr forContentKey:(NSString  *)key {
    if (arr.count) {
        
        NSArray *cacheArr = [self getContentListWithContentKey:key];
        NSArray  *tempArr = [arr arrayByAddingObjectsFromArray:cacheArr];
        
        if (tempArr.count>KCACHELISTCOUNT) {
            NSData *data = [self archiveDataWithArr:arr];
            [cacheDataManager setObject:data forKey:key];
        } else {
            NSData *data = [self archiveDataWithArr:tempArr];
            [cacheDataManager setObject:data forKey:key];
        }
    }
}
/** 保存到底部  */
+ (void)saveBottomContentList:(NSArray    *)arr forContentKey:(NSString  *)key {
    if (arr.count>0) {

        NSArray *cacheArr = [self getContentListWithContentKey:key];
        NSArray  *tempArr = [cacheArr arrayByAddingObjectsFromArray:arr];
        
        if (tempArr.count<KCACHELISTCOUNT) {
            NSData *data = [self archiveDataWithArr:tempArr];
            [cacheDataManager setObject:data forKey:key];
        }
    }
}


/** 根据Key值获取本地缓存的内容列表数组 */
+ (NSArray  *)getContentListWithContentKey:(NSString   *)key {
    NSData  *cacheData = (NSData    *)[cacheDataManager objectForKey:key];
    if (cacheData) {
        return [self unarchiveDataWithData:cacheData];
    } else {
        return nil;
    }
}
/** 根据Key值删除本地缓存的内容列表 */
+ (void)deleteContentListWithContentKey:(NSString  *)key {
    [cacheDataManager removeObjectForKey:key];
}
/** 删除缓存的所有数据 */
+ (void)deleteAllCache {
    [cacheDataManager removeAllObjects];
}








+ (NSData *)archiveDataWithArr:(NSArray *)dataArr {
    if (@available(iOS 11.0, *)) {
        NSData *data = [NSKeyedArchiver archivedDataWithRootObject:dataArr requiringSecureCoding:NO error:nil];
        return data;
    } else {
        NSData *data = [NSKeyedArchiver archivedDataWithRootObject:dataArr];
        return data;
    }
}
+ (NSArray *)unarchiveDataWithData:(NSData *)cacheData {
    if (@available(iOS 11.0, *)) {
        NSArray *arr = [NSKeyedUnarchiver unarchivedObjectOfClass:[NSArray class] fromData:cacheData error:nil];
        return arr;
    } else {
        NSArray *arr = [NSKeyedUnarchiver unarchiveObjectWithData:cacheData];
        return arr;
    }
}


@end
