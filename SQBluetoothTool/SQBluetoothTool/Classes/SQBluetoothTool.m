//
//  SQBluetoothTool.m
//  SQBluetoothTool
//
//  Created by 爵耳 on 2021/8/3.
//

#import "SQBluetoothTool.h"
#import <CoreBluetooth/CoreBluetooth.h>

@interface SQBluetoothTool () <CBCentralManagerDelegate, CBPeripheralDelegate>
@property (nonatomic,strong) CBCentralManager    *centralManager;
@property (nonatomic,strong) NSMutableArray *pheralarr;

@property (nonatomic,assign) SBManagerType type;
@property (nonatomic,assign) BOOL needScan;
@property (nonatomic,strong) CBPeripheral *pheral;//连接的设备
@property (nonatomic,strong) CBCharacteristic *charact;//服务特性
@end


@implementation SQBluetoothTool
#pragma mark Inits:
+ (instancetype)manager {
    static SQBluetoothTool *manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[SQBluetoothTool alloc] init];
        manager.centralManager = [[CBCentralManager alloc] init];
        manager.centralManager.delegate = manager;
    });
    return  manager;
}


#pragma mark Events:
- (void)getState {
    if (self.centralManager.state!=CBManagerStateUnknown && self.delegate &&
        [self.delegate respondsToSelector:@selector(delegateOfStatusChanged:)]) {
        [self.delegate delegateOfStatusChanged:(SBManagerState)self.centralManager.state];
    }
}

//开始搜索
- (void)startScan {
    self.needScan = YES;
    self.pheralarr = [NSMutableArray array];
    if (self.centralManager.state == CBManagerStatePoweredOn) {
        if (self.pheral) {  [self returnDevice:self.pheral]; }
        [self.centralManager scanForPeripheralsWithServices:nil options:nil];
    }
}
- (void)stopScan {
    NSLog(@"已停止扫描!");
    [self.centralManager stopScan];
}

//连接设备
- (void)connectDevice:(SQBluetoothDeviceModel *)device {
    if (self.pheral) {
        [self.centralManager cancelPeripheralConnection:self.pheral];
    }
    for (CBPeripheral *pheral in self.pheralarr) {
        NSString *uuid = [NSString stringWithFormat:@"%@", pheral.identifier];
        if ([device.deviceId isEqualToString:uuid]) {
            NSLog(@"正在连接设备:%@", device.deviceName);
            [self.centralManager connectPeripheral:pheral options:nil];
            return;
        }
    }
}

//断开连接
- (void)disConnectDevice:(SQBluetoothDeviceModel *)device {
    for (CBPeripheral *pheral in self.pheralarr) {
        NSString *uuid = [NSString stringWithFormat:@"%@", pheral.identifier];
        if ([device.deviceId isEqualToString:uuid]) {
            NSLog(@"正在断开连接设备:%@", device.deviceName);
            [self.centralManager cancelPeripheralConnection:pheral];
            return;
        }
    }
}

//断开所有蓝牙连接
- (void)disConnectAllDevices {
    for (CBPeripheral *pheral in self.pheralarr) {
        [self.centralManager cancelPeripheralConnection:pheral];
    }
}

//发送消息
- (void)sendData:(NSString *)sendText withType:(SBManagerType)type {
    NSData *data = [self GBKTransCodingWithTxt:sendText];
    [self sendData2:data withType:type];
}

- (void)sendData2:(nullable NSData *)sendData withType:(SBManagerType)type {
    //如果连接了设备
    if (self.pheral && self.charact) {
        self.type = type;
        [self.pheral writeValue:sendData forCharacteristic:self.charact type:CBCharacteristicWriteWithResponse];
        
    } else {
        if (type==SBPrint&&self.delegate &&[self.delegate respondsToSelector:@selector(delegateOfSendDataSucceed:)]) {
            [self.delegate delegateOfSendDataSucceed:NO];
        }
        if (type==SBWeight&&self.delegate &&[self.delegate respondsToSelector:@selector(delegateOfGetData:)]) {
            [self.delegate delegateOfGetData:nil];
        }
    }
}



#pragma mark Delegates:
- (void)centralManagerDidUpdateState:(nonnull CBCentralManager *)central {
    NSLog(@"*********:centralManagerDidUpdateState%@, 蓝牙中心状态改变", central);
    if (!self.needScan && self.delegate &&[self.delegate respondsToSelector:@selector(delegateOfStatusChanged:)]) {
        [self.delegate delegateOfStatusChanged:(SBManagerState)central.state];
    }
    if (self.needScan && self.centralManager.state == CBManagerStatePoweredOn) {
        [self.centralManager scanForPeripheralsWithServices:nil options:nil];
        self.needScan = NO;
    }
}

-(void)centralManager:(CBCentralManager *)central didDiscoverPeripheral:(CBPeripheral *)peripheral advertisementData:(NSDictionary<NSString *,id> *)advertisementData RSSI:(NSNumber *)RSSI{
    if (peripheral.name && ![self.pheralarr containsObject:peripheral]) {
        NSLog(@"已发现蓝牙设备%@!", peripheral.name);
        [self returnDevice:peripheral];
    }
}
- (void)returnDevice:(CBPeripheral *)peripheral {
    [self.pheralarr addObject:peripheral];
    if (self.delegate &&[self.delegate respondsToSelector:@selector(delegateOfScanedDevice:)]) {
        SQBluetoothDeviceModel *device = [[SQBluetoothDeviceModel alloc] initWithCBPeripheral:peripheral];
        [self.delegate delegateOfScanedDevice: device];
    }
}
//链接外设成功
- (void)centralManager:(CBCentralManager *)central didConnectPeripheral:(CBPeripheral *)peripheral{
    NSLog(@"连接成功!");
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfDevice:connectSucceed:)]) {
        SQBluetoothDeviceModel *device = [[SQBluetoothDeviceModel alloc] initWithCBPeripheral:peripheral];
        [self.delegate delegateOfDevice:device connectSucceed:YES];
        peripheral.delegate = self;
        [peripheral discoverServices:nil];
        self.pheral = peripheral;
    }
}
- (void)centralManager:(CBCentralManager *)central didFailToConnectPeripheral:(CBPeripheral *)peripheral error:(nullable NSError *)error {
    NSLog(@"连接失败!");
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfDevice:connectSucceed:)]) {
        SQBluetoothDeviceModel *device = [[SQBluetoothDeviceModel alloc] initWithCBPeripheral:peripheral];
        [self.delegate delegateOfDevice:device connectSucceed:NO];
    }
}
- (void)centralManager:(CBCentralManager *)central didDisconnectPeripheral:(CBPeripheral *)peripheral error:(nullable NSError *)error {
    self.pheral = nil;
    self.charact = nil;
    NSLog(@"设备:%@已断开连接", peripheral);
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfDisconnected:)]) {
        SQBluetoothDeviceModel *device = [[SQBluetoothDeviceModel alloc] initWithCBPeripheral:peripheral];
        [self.delegate delegateOfDisconnected:device];
    }
}
//发现服务
-(void)peripheral:(CBPeripheral *)peripheral didDiscoverServices:(NSError *)error{
    for (CBService *service in peripheral.services) {
        for (NSString *useUUID in self.uuids) {
            if ([service.UUID isEqual:[CBUUID UUIDWithString:useUUID]]) {
                NSLog(@"已经找到服务uuid:%@", useUUID);
                [peripheral discoverCharacteristics:nil forService:service];
            }
        }
    }
}
//发现特性
-(void)peripheral:(CBPeripheral *)peripheral didDiscoverCharacteristicsForService:(CBService *)service error:(NSError *)error{
    NSLog(@"发现了该设备的特性:%@", service.characteristics.firstObject);
    for (CBCharacteristic *charact in service.characteristics) {
        if (charact.properties == (CBCharacteristicPropertyWrite|CBCharacteristicPropertyNotify)) {
            [self.pheral setNotifyValue:YES forCharacteristic:charact];
            self.charact = charact;
        }
    }
}

//接收到数据
- (void)peripheral:(CBPeripheral *)peripheral didUpdateValueForCharacteristic:(CBCharacteristic *)characteristic error:(NSError *)error{
    if (error) {
        //打印
        if (self.type == SBPrint && self.delegate &&
            [self.delegate respondsToSelector:@selector(delegateOfSendDataSucceed:)]) {
            [self.delegate delegateOfSendDataSucceed:NO];
        }
        //称重
        if (self.type == SBWeight && self.delegate &&
            [self.delegate respondsToSelector:@selector(delegateOfGetData:)]) {
            [self.delegate delegateOfGetData:nil];
        }
        return;
    }
    
    NSString *value = [self DataToUTF8String:characteristic.value];
    NSLog(@"收到设备传递过来的数据:%@!!!!!!", value);
    
    //打印
    if (self.type == SBPrint && self.delegate &&
        [self.delegate respondsToSelector:@selector(delegateOfSendDataSucceed:)]) {
        [self.delegate delegateOfSendDataSucceed:[value isEqualToString:@"OK"]];
    }
    
    //称重
    if (self.type == SBWeight && self.delegate &&
        [self.delegate respondsToSelector:@selector(delegateOfGetData:)]) {
        [self.delegate delegateOfGetData:value];
    }
    
}
- (void)peripheral:(CBPeripheral *)peripheral didWriteValueForCharacteristic:(CBCharacteristic *)characteristic error:(nullable NSError *)error {
    if (error) {
        //打印
        if (self.type == SBPrint && self.delegate &&
            [self.delegate respondsToSelector:@selector(delegateOfSendDataSucceed:)]) {
            [self.delegate delegateOfSendDataSucceed:NO];
        }
        return;
    }
    //打印
    if (self.type == SBPrint && self.delegate &&
        [self.delegate respondsToSelector:@selector(delegateOfSendDataSucceed:)]) {
        [self.delegate delegateOfSendDataSucceed:YES];
    }
}




//gbk编码:
- (NSData *)GBKTransCodingWithTxt:(NSString *)string {
    NSStringEncoding enc = CFStringConvertEncodingToNSStringEncoding(kCFStringEncodingGB_18030_2000);
    NSData *encData = [string dataUsingEncoding:enc];
    return encData;
}

/// utf-8解码
- (NSString *)DataToUTF8String:(NSData *)data {
    NSString *utfstr = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    return utfstr;
}


@end
