//
//  SQYYCache.h
//  Fascinate
//
//  Created by apple on 2018/4/17.
//  Copyright © 2018年 Calvien. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface SQYYCache : NSObject

/** 缓存列表数据到顶部 并设置key值 */
+ (void)saveTopContentList:(NSArray    *)arr forContentKey:(NSString  *)key;//存放在头部
/** 缓存列表数据到底部部 并设置key值 */
+ (void)saveBottomContentList:(NSArray    *)arr forContentKey:(NSString  *)key;//存放在尾部


/** 根据type值获取本地缓存的内容列表数组 */
+ (NSArray  *)getContentListWithContentKey:(NSString   *)key;
/** 根据type值删除本地缓存的内容列表 */
+ (void)deleteContentListWithContentKey:(NSString  *)key;

/** 删除缓存的所有数据 */
+ (void)deleteAllCache;



@end
