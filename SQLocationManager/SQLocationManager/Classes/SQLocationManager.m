//
//  SQLocationManager.m
//  SQLocationManager_Example
//
//  Created by 爵耳 on 2021/5/13.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQLocationManager.h"
#import <CoreLocation/CoreLocation.h>


@interface SQLocationManager() <CLLocationManagerDelegate>

@property(nonatomic, strong)CLLocationManager *locationManager;

@end


static BOOL __requested = NO;
static BOOL __started = NO;

@implementation SQLocationManager

+ (instancetype)shareManager {
    static  SQLocationManager   *manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[SQLocationManager alloc] init];
        [manager initLocationManager];
    });
    return manager;
}

- (void)initLocationManager {
    CLLocationManager *locationManager = [[CLLocationManager alloc] init];
    [_locationManager setDesiredAccuracy:kCLLocationAccuracyKilometer];
    locationManager.delegate = self;
    _locationManager = locationManager;
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(applicationDidEnterBackground) name:UIApplicationDidEnterBackgroundNotification object:nil];
}

//设置精度
- (void)setAccuracy:(int)accuracy {
    _accuracy = accuracy;
    NSArray *accurays = @[@(kCLLocationAccuracyBest), @(kCLLocationAccuracyNearestTenMeters), @(kCLLocationAccuracyHundredMeters), @(kCLLocationAccuracyKilometer), @(kCLLocationAccuracyThreeKilometers)];
    [_locationManager setDesiredAccuracy:[accurays[accuracy] floatValue]];
}

//进入后台
- (void)applicationDidEnterBackground {
    if (_needBackLocation) {
        [_locationManager setAllowsBackgroundLocationUpdates:YES];
        _locationManager.pausesLocationUpdatesAutomatically = NO;
    } else {
        [_locationManager setAllowsBackgroundLocationUpdates:NO];
        _locationManager.pausesLocationUpdatesAutomatically = YES;
    }
}

//请求权限
- (void)requestAuthorization {
    [_locationManager requestWhenInUseAuthorization];
}

//获取定位
- (void)requestLocation {
    //1.没有初始化
    if (!_locationManager) return;
    
    //2.手机没有定位权限
    if (![CLLocationManager locationServicesEnabled]) {
        NSString *string = @"手机系统定位功能尚未打开，请到【设置-隐私-定位服务】中手动打开";
        [self locationFailureWithString:string type:1];
        return;
    }
    
    //3.app没有定位权限
    CLAuthorizationStatus status = [CLLocationManager authorizationStatus];
    if (status==kCLAuthorizationStatusNotDetermined||status==kCLAuthorizationStatusRestricted) {
        [self requestAuthorization];
        __requested = YES;
        return;
    }
    
    //4.app定位权限被拒绝
    if (status==kCLAuthorizationStatusDenied) {
        [self locationFailureWithString:@"定位权限被拒绝,请到设置为本app开启定位权限" type:1];
        [self openSettingPage];
        __requested = YES;
        return;
    }
    
    //5.正常情况
    if (status==kCLAuthorizationStatusAuthorizedAlways|status==kCLAuthorizationStatusAuthorizedWhenInUse) {
        [self printLocationingLog:@"开始请求一次性定位..."];
        [_locationManager requestLocation];
        return;
    }
}

// 开启定位
- (void)startUpdatingLocation {
    //1.没有初始化
    if (!_locationManager) return;
    
    //2.手机没有定位权限
    if (![CLLocationManager locationServicesEnabled]) {
        NSString *string = @"手机系统定位功能尚未打开，请到【设置-隐私-定位服务】中手动打开";
        [self locationFailureWithString:string type:1];
        return;
    }
    
    //3.app没有定位权限
    CLAuthorizationStatus status = [CLLocationManager authorizationStatus];
    if (status==kCLAuthorizationStatusNotDetermined||status==kCLAuthorizationStatusRestricted) {
        [self requestAuthorization];
        __started = YES;
        return;
    }
    
    //4.app定位权限被拒绝
    if (status==kCLAuthorizationStatusDenied) {
        [self locationFailureWithString:@"定位权限被拒绝,请到设置为本app开启定位权限" type:1];
        [self openSettingPage];
        __started = YES;
        return;
    }
    
    //5.正常情况
    if (status==kCLAuthorizationStatusAuthorizedAlways|status==kCLAuthorizationStatusAuthorizedWhenInUse) {
        [self printLocationingLog:@"开始请求持续性定位..."];
        [_locationManager startUpdatingLocation];
        return;
    }
}



//跳转到设置页面打开权限
- (void)openSettingPage {
    NSURL *url = [NSURL URLWithString:UIApplicationOpenSettingsURLString];
    if ([[UIApplication sharedApplication]canOpenURL:url]) {
        if (@available(iOS 10.0, *)) {
            [[UIApplication sharedApplication] openURL:url options:@{}completionHandler:^(BOOL  success) {
            }];
        } else {
            [[UIApplication sharedApplication]openURL:url];
        }
    }
}

//停止定位
- (void)stopUpdatingLocation {
    [_locationManager stopUpdatingLocation];
}

//打印常规日志
- (void)printLocationingLog:(NSString *)string {
    if (self.delegate && [self.delegate respondsToSelector:@selector(locationingLog:)]) {
        [self.delegate locationingLog:string];
    }
}

//1为未开启定位权限,0普通失败
- (void)locationFailureWithString:(NSString *)string type:(int)type {
    [self printLocationingLog:string];
    if (self.delegate && [self.delegate respondsToSelector:@selector(locationFailuredWithString:failureType:)]) {
        [self.delegate locationFailuredWithString:string failureType:type];
    }
}





#pragma mark CLLocationManagerDelegate
-(void)locationManager:(CLLocationManager *)manager didChangeAuthorizationStatus:(CLAuthorizationStatus)status {
    
    switch (status) {
        case kCLAuthorizationStatusNotDetermined: {
            [self printLocationingLog:@"用户还未决定授权"];
            break;
        }
        case kCLAuthorizationStatusRestricted: {
            [self printLocationingLog:@"访问受限"];
            break;
        }
        case kCLAuthorizationStatusDenied: {
            if ([CLLocationManager locationServicesEnabled]) {
                [self printLocationingLog:@"手机定位服务开启，APP定位被拒绝"];
            } else {
                [self printLocationingLog:@"手机定位服务已关闭，不可用"];
            }
            break;
        }
        case kCLAuthorizationStatusAuthorizedAlways: {
            [self printLocationingLog:@"获得前后台授权"];
            if (__requested) {
                [_locationManager requestLocation];
            }
            if (__started) {
                [_locationManager startUpdatingLocation];
            }
            break;
        }
        case kCLAuthorizationStatusAuthorizedWhenInUse: {
            [self printLocationingLog:@"获得前台授权"];
            if (__requested) {
                [_locationManager requestLocation];
            }
            if (__started) {
                [_locationManager startUpdatingLocation];
            }
            break;
        }
            
        default:
            break;
    }
}



#pragma mark -获取位置

- (void)locationManager:(CLLocationManager *)manager didFailWithError:(NSError *)error{
    [self locationFailureWithString:@"定位失败，请检查定位功能及权限" type:0];
}


- (void)locationManager:(CLLocationManager *)manager didUpdateLocations:(NSArray *)locations{
    
    if (locations.count<1) return;
    
    if (self.needDynamic == NO) [self stopUpdatingLocation];
    
    CLLocation * location = [locations lastObject];
    CLLocationCoordinate2D coor2D = location.coordinate;
    
    NSString *locationstr = [NSString stringWithFormat:@"纬度为:%f, 经度为:%f", coor2D.latitude, coor2D.longitude];
    [self printLocationingLog:locationstr];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(didLocationedWithLatitude:longtitude:)]) {
        [self.delegate didLocationedWithLatitude:coor2D.latitude longtitude:coor2D.longitude];
    }
    
    if (self.needInfoAddress == YES) {
        [self actionOfGetInfoAddressWithLocation:location];
    }
}


// 创建编码对象，获取所在城市,// 反地理编码
- (void)actionOfGetInfoAddressWithLocation:(CLLocation *)location {
    
    CLGeocoder *geocoder = [[CLGeocoder alloc] init];
    
    [geocoder reverseGeocodeLocation:location completionHandler:^(NSArray<CLPlacemark *> * _Nullable placemarks,
                                                                  NSError * _Nullable error) {
        if (error) return;
        if (placemarks.count<1) return;
        
        CLPlacemark *placeMark = [placemarks firstObject];
        NSString *infostr = [NSString stringWithFormat:@"国家:%@,省:%@,城市:%@,区域:%@,详细地址:%@", placeMark.country, placeMark.administrativeArea, placeMark.locality, placeMark.subLocality, placeMark.thoroughfare];
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(didLocationedCountry:province:city:area:info:)]) {
            [self.delegate didLocationedCountry:placeMark.country province:placeMark.administrativeArea city:placeMark.locality area:placeMark.subLocality info:placeMark.thoroughfare];
        }
        [self printLocationingLog:infostr];
    }];
}

@end
