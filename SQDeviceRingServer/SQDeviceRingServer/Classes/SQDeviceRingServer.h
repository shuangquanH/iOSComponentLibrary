//
//  SQDeviceRingServer.h
//  SQDeviceSound
//
//  Created by 爵耳 on 2021/9/1.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQDeviceRingServer : NSObject

/** 获取所有铃声名称 */
+ (NSArray *)getAllSoundNames;

/** 响铃 */
+ (void)soundWithName:(NSString *)name;

/** 震动 */
+ (void)vibration;

@end

NS_ASSUME_NONNULL_END
