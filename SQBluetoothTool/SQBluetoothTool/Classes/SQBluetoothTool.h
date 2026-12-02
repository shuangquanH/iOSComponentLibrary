//
//  SQBluetoothTool.h
//  SQBluetoothTool
//
//  Created by 爵耳 on 2021/8/3.
//

#import <Foundation/Foundation.h>
#import "SQBluetoothDeviceModel.h"

NS_ASSUME_NONNULL_BEGIN

@protocol SQBluetoothDelegate <NSObject>

//蓝牙状态发生改变的回调
- (void)delegateOfStatusChanged:(SBManagerState)state;

//搜索到设备的回调
- (void)delegateOfScanedDevice:(SQBluetoothDeviceModel *)device;

//连接成功或者失败的回调
- (void)delegateOfDevice:(SQBluetoothDeviceModel *)device connectSucceed:(BOOL)succeed;

//断开蓝牙设备的回调
- (void)delegateOfDisconnected:(SQBluetoothDeviceModel *)device;

//发送消息成功或者失败的回调
- (void)delegateOfSendDataSucceed:(BOOL)succeed;

//收到消息的回调
- (void)delegateOfGetData:(nullable NSString *)datastr;

@end



@interface SQBluetoothTool : NSObject



/**初始化单例对象*/
+ (instancetype)manager;
//回调代理:
@property (nonatomic,weak) id <SQBluetoothDelegate> delegate;
//蓝牙服务UUID数组
@property (nonatomic,strong) NSArray <NSString *> *uuids;


//获取蓝牙状态
- (void)getState;

//开始搜索
- (void)startScan;

//停止搜索
- (void)stopScan;

//连接设备
- (void)connectDevice:(SQBluetoothDeviceModel *)device;

//断开连接
- (void)disConnectDevice:(SQBluetoothDeviceModel *)device;

//断开所有蓝牙连接
- (void)disConnectAllDevices;

//发送消息
- (void)sendData:(nullable NSString *)sendText withType:(SBManagerType)type;
- (void)sendData2:(nullable NSData *)sendData withType:(SBManagerType)type;




@end

NS_ASSUME_NONNULL_END
