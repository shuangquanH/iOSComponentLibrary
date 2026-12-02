//
//  SQBlueToothDeviceModel.m
//  SQBluetoothTool_Example
//
//  Created by 爵耳 on 2021/7/30.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQBluetoothDeviceModel.h"
#import <CoreBluetooth/CoreBluetooth.h>

@implementation SQBluetoothDeviceModel

- (instancetype)initWithCBPeripheral:(CBPeripheral *)peripheral
{
    self = [super init];
    if (self) {
        self.deviceName = peripheral.name;
        self.deviceId = [NSString stringWithFormat:@"%@", peripheral.identifier];
        //1连接中,2已连接,3连接失败,4未连接
        if (peripheral.state == CBPeripheralStateConnecting) {
            self.status = @"1";
        }
        if (peripheral.state == CBPeripheralStateConnected) {
            self.status = @"2";
        }
        if (peripheral.state == CBPeripheralStateDisconnecting) {
            self.status = @"3";
        }
        if (peripheral.state == CBPeripheralStateDisconnected) {
            self.status = @"4";
        }
    }
    return self;
}

+ (NSString *)getMessageWithState:(SBManagerState)state {
    if (state == CBManagerStateUnknown) {
        return @"未知状态";
    }
    if (state == CBManagerStateResetting) {
        return @"正在重启";
    }
    if (state == CBManagerStateUnsupported) {
        return @"该设备不支持蓝牙";
    }
    if (state == CBManagerStateUnauthorized) {
        return @"没有蓝牙权限";
    }
    if (state == CBManagerStatePoweredOff) {
        return @"蓝牙已关闭";
    }
    if (state == CBManagerStatePoweredOn) {
        return @"蓝牙已开启";
    }
    return nil;
}

@end
