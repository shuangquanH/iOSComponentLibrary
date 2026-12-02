//
//  SQViewController.m
//  SQLocationManager
//
//  Created by 黄双全 on 05/13/2021.
//  Copyright (c) 2021 黄双全. All rights reserved.
//

#import "SQViewController.h"

#import "SQLocationManager.h"

@interface SQViewController () <SQLocationManagerDelegate>
@property (nonatomic,strong) SQLocationManager *manager;
@property (nonatomic,strong) UILabel *locationlabel;
@end

static int locationCount = 0;

@implementation SQViewController



- (void)didLocationedCountry:(NSString *)country
                    province:(NSString *)province
                        city:(NSString *)city
                        area:(NSString *)area
                        info:(NSString *)info {
    locationCount = locationCount + 1;
    self.locationlabel.text = @"......";
    sleep(0.3);
    self.locationlabel.text = [NSString stringWithFormat:@"%d: %@,%@,%@,%@,%@",locationCount , country, province, city, area, info];
}

- (void)didLocationedWithLatitude:(double)latitude longtitude:(double)longitude {
    return;
}


- (void)locationFailuredWithString:(nonnull NSString *)failureString failureType:(int)failureType {
    return;
}


- (void)locationingLog:(nonnull NSString *)logString {
    NSLog(@"%@", logString);
    return;
}




- (void)viewDidLoad {
    [super viewDidLoad];
    
    SQLocationManager *manager = [SQLocationManager shareManager];
    manager.needInfoAddress = YES;//需要详细地址
    manager.needDynamic = YES;//需要持续定位
    manager.needBackLocation = YES;//需要后台定位
    manager.delegate = self;
    manager.accuracy = 0;
    self.manager = manager;
    
    
    
    CGFloat devicew = [UIScreen mainScreen].bounds.size.width;
    CGFloat centerx = devicew/2.0-50;
    
    UIButton *btn = [[UIButton alloc] initWithFrame:CGRectMake(centerx, 580, 100, 50)];
    btn.layer.masksToBounds = YES;
    btn.layer.cornerRadius = 6;
    btn.backgroundColor = [UIColor lightGrayColor];
    [btn setTitle:@"开始定位" forState:UIControlStateNormal];
    [self.view addSubview:btn];
    [btn addTarget:self action:@selector(actionOfStartLocation) forControlEvents:UIControlEventTouchUpInside];
    
    
    UILabel *locationlabel = [[UILabel alloc] initWithFrame:CGRectMake(50, 300, devicew-100, 120)];
    locationlabel.font = [UIFont systemFontOfSize:20];
    locationlabel.numberOfLines = 3;
    locationlabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:locationlabel];
    self.locationlabel = locationlabel;
    
}


- (void)actionOfStartLocation {
    [self.manager startUpdatingLocation];
//    [self.manager requestLocation];
}


- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
}

@end
