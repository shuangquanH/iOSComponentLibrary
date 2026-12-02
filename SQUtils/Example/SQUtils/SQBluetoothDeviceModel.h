//
//  SQBlueToothDeviceModel.h
//  SQBluetoothTool_Example
//
//  Created by 爵耳 on 2021/7/30.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, SBManagerState) {
    CBManagerStateUnknown = 0,
    CBManagerStateResetting,
    CBManagerStateUnsupported,
    CBManagerStateUnauthorized,//没有权限
    CBManagerStatePoweredOff,
    CBManagerStatePoweredOn,
};


typedef NS_ENUM(NSInteger, SBManagerType) {
    SBPrint = 0,//打印
    SBWeight,//称重
};


@class CBPeripheral;

@interface SQBluetoothDeviceModel : NSObject

@property (nonatomic,copy) NSString *deviceName;
@property (nonatomic,copy) NSString *deviceId;//uuid
@property (nonatomic,assign) NSString *status;//1连接中,2已连接,3连接失败,4未连接

- (instancetype)initWithCBPeripheral:(CBPeripheral *)peripheral;

+ (NSString *)getMessageWithState:(SBManagerState)state;

@end

NS_ASSUME_NONNULL_END
