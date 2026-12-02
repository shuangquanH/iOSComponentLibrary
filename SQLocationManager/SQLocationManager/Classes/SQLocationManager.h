//
//  SQLocationManager.h
//  SQLocationManager_Example
//
//  Created by 爵耳 on 2021/5/13.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN


@protocol SQLocationManagerDelegate <NSObject>

/** 获取到经纬度; */
- (void)didLocationedWithLatitude:(double)latitude longtitude:(double)longitude;

/** 国家\省\市\区\详细地址; */
- (void)didLocationedCountry:(NSString *)country
                    province:(NSString *)province
                        city:(NSString *)city
                        area:(NSString *)area
                        info:(NSString *)info;

/** 定位失败以及失败原因; 1为没有权限,0为定位失败*/
- (void)locationFailuredWithString:(NSString *)failureString failureType:(int)failureType;

/** 定位日志; */
- (void)locationingLog:(NSString *)logString;

@end



@interface SQLocationManager : NSObject



/** 定位精度, 0最佳定位, 1:移动10米定位,  2:移动100米定位, 3移动1000米定位, 4移动3000米定位*/
@property (nonatomic,assign) int accuracy;

/** 是否需要后台持续定位 */
@property (nonatomic,assign) BOOL needBackLocation;

/** 是否需要持续定位,默认为NO; */
@property (nonatomic,assign) BOOL needDynamic;
/** 是否需要详细地址; 默认为NO*/
@property (nonatomic,assign) BOOL needInfoAddress;
/** 代理回调; */
@property(nonatomic, weak) id <SQLocationManagerDelegate> delegate;

//初始化方法:
+ (instancetype)shareManager;


//一次性获取位置
- (void)requestLocation;

//开启定位
- (void)startUpdatingLocation;

//停止定位
- (void)stopUpdatingLocation;



@end

NS_ASSUME_NONNULL_END
