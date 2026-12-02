//
//  SQViewController.m
//  SQUtils
//
//  Created by 黄双全 on 12/07/2020.
//  Copyright (c) 2020 黄双全. All rights reserved.
//

#import "SQViewController.h"

#import "SQShowAlertAndSheet.h"

#import "SQDatePickerView.h"

#import "SQBaseWebViewController.h"

#import "SQASyncViewController.h"

#import "SQNotification.h"

#import "SQASyncTableViewController.h"

#import "SQDeviceExpand.h"

#import "SQCollectionViewController.h"

#import "SQHookViewController.h"

#import "UIImage+SQExtension.h"

#import "SQBluetoothTool.h"

@interface SQViewController () <UITableViewDelegate, UITableViewDataSource, SQDatePickerViewDelegate>
@property (nonatomic,strong) SQBaseTableView *tableView;
@property (nonatomic,strong) NSArray *dataSource;
@property (nonatomic,strong) SQDatePickerView *pickerView;
@property (nonatomic,strong) UIImageView *imageView;
@end

@implementation SQViewController

- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    _tableView.frame = self.view.bounds;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.edgesForExtendedLayout = UIRectEdgeNone;
    self.automaticallyAdjustsScrollViewInsets = false;
    [self.view addSubview:self.tableView];
    self.dataSource = @[@"时间选择器", @"弹窗", @"浏览器", @"推送", @"异步绘制", @"异步列表", @"异步瀑布流", @"Hook", @"生成二维码", @"旋转屏幕"];
    [self.tableView reloadData];
}

static bool k_orientation = false;
#pragma mark delegates:
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSInteger index = indexPath.row;
    
    if (index==0) {
        [self.pickerView showView];
    }
    
    if (index==1) {
        [SQShowAlertAndSheet showTextAlertWithTitle:@"请输入姓名" text:@"张三" placeHold:nil keyboardType:UIKeyboardTypeNumberPad actionTitles:@[@"确定"] titleColors:@[UIColor.blackColor] selectHandler:^(NSInteger selectIndex) {
            NSString *text = [SQShowAlertAndSheet textFieldText];
            NSLog(@"%@", text);
        }];
    }
    
    if (index==2) {
        SQBaseWebViewController *vc = [[SQBaseWebViewController alloc] init];
        vc.webUrl = @"https://www.baidu.com";
        vc.timeOut = 10;
        [self.navigationController pushViewController:vc animated:YES];
    }
    
    if (index==3) {
        UNTimeIntervalNotificationTrigger *trigger = [UNTimeIntervalNotificationTrigger triggerWithTimeInterval:60 repeats:NO];
        [SQNotification addLocalNoticeWithTitle:@"标题" subtitle:@"测试推送信息subtitle" body:@"测试推送消息body" IntervalNotificationTrigger:trigger noticeId:@"007"];
    }
    
    if (index==4) {
        SQASyncViewController *vc = [[SQASyncViewController alloc] init];
        vc.title = self.dataSource[index];
        [self.navigationController pushViewController:vc animated:YES];
    }
    
    if (index==5) {
        SQASyncTableViewController *vc = [[SQASyncTableViewController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
    }
    
    if (index==6) {
        NSLog(@"瀑布流暂未开放......");
    }
    
    if (index==7) {
        SQHookViewController *vc =vc = [SQHookViewController new];
        [self.navigationController pushViewController:vc animated:YES];
    }
    
    if (index==8) {
        
        //本地图片
        UIImage *timg = [UIImage imageNamed:@"qricon"];
        //文字
//        timg = [UIImage sqCreateImageWithText:@"helloWorld!" withFont:10];
        //条码
//        timg =
//        [UIImage barcodeImageWithContent:@"123456789" codeImageSize:CGSizeMake(300, 300) red:0 green:0 blue:0];
        //二维码
        timg = [UIImage sqQRImageWithContent:@"hello world" logo:nil qrWidth:100 borderWidth:0];
        UIImage *img = [UIImage sqQRImageWithContent:@"hello world" logo:nil qrWidth:100 borderWidth:100];
        self.imageView.image = img;
    }
    
    if (index == 9) {
        k_orientation = !k_orientation;
        if (k_orientation==false) {
            [SQDeviceExpand changeOrientation:UIInterfaceOrientationPortrait];
        } else {
            [SQDeviceExpand changeOrientation:UIInterfaceOrientationLandscapeLeft];
        }
    }
    
    
    
    
    
    
    
    
}



- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count;
}

- (SQBaseTableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    SQBaseTableViewCell *cell = [SQBaseTableViewCell cellWithTableView:tableView];
    cell.textLabel.text = self.dataSource[indexPath.row];
    return cell;
}

- (void)didSelectedDate:(NSArray *)dateArr {
    NSLog(@"%@", dateArr);
    self.pickerView = nil;
}

- (void)cancelSelectDate {
    self.pickerView = nil;
}

#pragma mark Lazyload:
- (SQBaseTableView *)tableView {
    if (!_tableView) {
        _tableView = [[SQBaseTableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.rowHeight = 60;
        _imageView = [[UIImageView alloc] initWithFrame:CGRectMake(KAPP_WIDTH-100, 0, 100, 100)];
        [_tableView addSubview:_imageView];
    }
    return _tableView;
}

- (SQDatePickerView *)pickerView {
    if (!_pickerView) {
        NSString *formatter = @"yyyy-MM-dd HH:mm";
        _pickerView = [[SQDatePickerView alloc] initWithFormatter:formatter];
        _pickerView.delegate = self;
    }
    return _pickerView;
}



@end
