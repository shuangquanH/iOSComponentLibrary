//
//  SQViewController.m
//  SQBluetoothTool
//
//  Created by 黄双全 on 12/04/2020.
//  Copyright (c) 2020 黄双全. All rights reserved.
//

#import "SQViewController.h"
#import "SQBluetoothTool.h"
#import "SQMacroFile.h"
#import "UIImage+SQExtension.h"
#import "UIView+SQExtension.h"
#import "UIView+SQAnimations.h"
#import "UILabel+SQExtension.h"
#import "SQBaseTableViewCell.h"

#import "SQBluetoothCmd.h"

#import "FastCase.h"

@interface SQViewController () <UITableViewDelegate, UITableViewDataSource, SQBluetoothDelegate>

@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic,strong) NSMutableArray *devices;
@property (nonatomic,strong) SQBluetoothDeviceModel *connectDevice;

@property (nonatomic,strong) SQBluetoothTool *manager;

@property (nonatomic,strong) UIImageView *printContentImageView;


@end

@implementation SQViewController

- (SQBluetoothTool *)manager {
    if (!_manager) {
        _manager = [SQBluetoothTool manager];
        _manager.delegate = self;
        _manager.uuids = @[@"0000ff00-0000-1000-8000-00805f9b34fb",
                           @"49535343-fe7d-4ae5-8fa9-9fafd205e455"];
    }
    return _manager;
}


- (void)viewDidLoad
{
    [super viewDidLoad];
	
    self.tableView = [[UITableView alloc] initWithFrame:self.view.bounds];
    [self.view addSubview:self.tableView];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    

    [self showPrintImageView];

    CGFloat starty = KAPP_HEIGHT/2.0+100;
    CGFloat btnw = 120;
    CGFloat btnh = 40;
    CGFloat space = 10;
    [self creatButtonWithTitle:@"检测状态" orginX:0 orginY:starty btnw:btnw btnh:btnh].tag = 1000;
    [self creatButtonWithTitle:@"扫描" orginX:0 orginY:starty+btnh+space btnw:btnw btnh:btnh].tag = 1001;
    [self creatButtonWithTitle:@"停止扫描" orginX:0 orginY:starty+2*(btnh+space) btnw:btnw btnh:btnh].tag = 1002;
    [self creatButtonWithTitle:@"断开链接" orginX:0 orginY:starty+3*(btnh+space) btnw:btnw btnh:btnh].tag = 1003;
    
    [self creatButtonWithTitle:@"打印图片" orginX:KAPP_WIDTH-btnw orginY:starty btnw:btnw btnh:btnh].tag = 1100;
    [self creatButtonWithTitle:@"打印普通文字" orginX:KAPP_WIDTH-btnw orginY:starty+btnh+space btnw:btnw btnh:btnh].tag = 1101;
    [self creatButtonWithTitle:@"打印空白" orginX:KAPP_WIDTH-btnw orginY:starty+2*(btnh+space) btnw:btnw btnh:btnh].tag = 1102;
    
}

- (void)showPrintImageView {
    CGFloat printimagewh = 200;
    self.printContentImageView = [[UIImageView alloc] init];
    self.printContentImageView.frame = CGRectMake(KAPP_WIDTH-printimagewh-10, KSTATU_HEIGHT, printimagewh, printimagewh);
    [self.view addSubview:self.printContentImageView];
    [self.printContentImageView sqSetBorderWidth:0.5 borderColor:UIColor.blueColor];
    [self.printContentImageView sqSetCircleRadius:10];
    UILabel *tip = [UILabel sqLabelWithFont:10 textColor:UIColor.grayColor text:@"打印图片预览图"];
    tip.textAlignment = NSTextAlignmentCenter;
    tip.frame = self.printContentImageView.bounds;
    [self.printContentImageView addSubview:tip];
}

- (UIButton *)creatButtonWithTitle:(NSString *)title orginX:(CGFloat)x orginY:(CGFloat)y btnw:(CGFloat)w btnh:(CGFloat)h {
    UIButton *sender = [UIButton buttonWithType:UIButtonTypeSystem];
    [sender setTitle:title forState:UIControlStateNormal];
    sender.titleLabel.font = [UIFont systemFontOfSize:18];
    sender.frame = CGRectMake(x, y, w, h);
    [sender sqSetBorderWidth:0.5 borderColor:UIColor.blueColor];
    [sender sqSetCircleRadius:10];
    [sender addTarget:self action:@selector(buttonActions:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:sender];
    return sender;
}

- (void)buttonActions:(UIButton *)sender {
    [sender sqShowQAnimate];
    if (sender.tag == 1000) {//状态检测
        [self.manager getState];
    }
    
    if (sender.tag == 1001) {//扫描
        self.devices = [NSMutableArray array];
        [self.manager startScan];
    }
    
    if (sender.tag == 1002) {//停止扫描
        [self.manager stopScan];
    }
    
    if (sender.tag == 1003) {//断开连接
        [self.manager disConnectDevice:self.connectDevice];
    }
    
    

    
    if (sender.tag == 1100) {//打印图片
        
        UIImage *qrimage = [UIImage sqQRImageWithContent:@"hello" logo:nil qrWidth:100 borderWidth:0];
        UIImage *tximage = [UIImage sqCreateImageWithText:@"你好啊啊啊啊啊 " withFont:24];
        UIImage *lnimage = [UIImage sqBarcodeImageWithContent:@"123456789" codeImageSize:CGSizeMake(200, 100) red:0 green:0 blue:0];
        
        
        SQBluetoothCmd *cmd = [[SQBluetoothCmd alloc] init];
        [cmd pageInitWithOffset:0 hpx:200 vpx:200 h:200 qty:1];
        [cmd addUnit:@"IN-DOTS"];
        [cmd pageWidth:600];
        
        [cmd addCpclImageWithX:40 y:0 image:qrimage];
        [cmd addCpclImageWithX:40 y:qrimage.size.height image:tximage];
        [cmd addCpclImageWithX:qrimage.size.width+40 y:0 image:lnimage];
        
        
        [cmd form];
        [cmd print];
        
        

        
        
        [self.manager sendData2:cmd.cmdData withType:SBPrint];
        
        
    }
    
    if (sender.tag == 1101) {//打印普通文字
        NSString *dataStr = [NSString stringWithContentsOfFile:[[NSBundle mainBundle] pathForResource:@"testJson" ofType:@"txt"] encoding:NSUTF8StringEncoding error:nil];
        [self.manager sendData:dataStr withType:SBPrint];
    }
    
    if (sender.tag == 1102) {//打印空白
        NSString *dataStr = [NSString stringWithContentsOfFile:[[NSBundle mainBundle] pathForResource:@"testJson3" ofType:@"txt"] encoding:NSUTF8StringEncoding error:nil];
        [self.manager sendData:dataStr withType:SBPrint];
    }
    

    

    
}














//下面都是蓝牙的回调:
#pragma mark Delegates:
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.devices.count;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    SQBaseTableViewCell *cell = [SQBaseTableViewCell cellWithTableView:tableView];
    SQBluetoothDeviceModel *model = self.devices[indexPath.row];
    NSString *status = [model.status isEqualToString:@"2"]?@"已连接":@"未连接";
    NSString *titlestr = [NSString stringWithFormat:@"【%@-%@】%@", model.deviceName, status, model.deviceId];
    cell.textLabel.text = titlestr;
    return cell;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    SQBluetoothDeviceModel *model = self.devices[indexPath.row];
    [self.manager connectDevice:model];
    [self.manager stopScan];
}


#pragma mark SQBlueToothManagerDelegates:
- (void)delegateOfStatusChanged:(SBManagerState)state {
    NSString *datastr = [SQBluetoothDeviceModel getMessageWithState:state];
    NSLog(@"获取到蓝牙中心状态:%@  " , datastr);
}
//搜索到设备的回调
- (void)delegateOfScanedDevice:(SQBluetoothDeviceModel *)device {
    [self.devices addObject:device];
    [self.tableView reloadData];
}

//连接成功或者失败的回调
- (void)delegateOfDevice:(SQBluetoothDeviceModel *)device connectSucceed:(BOOL)succeed {
    if (succeed) {
        self.connectDevice = device;
    } else {
        self.connectDevice = nil;
    }
}

//蓝牙设备被断开的回调
- (void)delegateOfDisconnected:(SQBluetoothDeviceModel *)device {
    self.connectDevice = nil;
}

//发送消息成功或者失败的回调
- (void)delegateOfSendDataSucceed:(BOOL)succeed {
    if (succeed) {
        NSLog(@"打印成功!");
    } else {
        NSLog(@"打印失败!");
    }
}

//收到消息的回调
- (void)delegateOfGetData:(NSString *)datastr {
    NSLog(@"收到消息:%@", datastr);
}



@end
