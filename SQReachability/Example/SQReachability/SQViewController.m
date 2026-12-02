//
//  SQViewController.m
//  SQReachability
//
//  Created by 黄双全 on 05/06/2021.
//  Copyright (c) 2021 黄双全. All rights reserved.
//

#import "SQViewController.h"
#import "SQNetWorkReachability.h"


@interface SQViewController () <SQNetWorkReachabilityDelegate>

@property (nonatomic,strong) UILabel *label;

@property (nonatomic,strong) SQNetWorkReachability *reachability;

@end

@implementation SQViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(10, 100, 100, 40)];
    label.backgroundColor = [UIColor lightGrayColor];
    [self.view addSubview:label];
    self.label = label;
    
    self.reachability = [[SQNetWorkReachability alloc] init];
    self.reachability.delegate = self;
}

- (void)netWorkStatusChanged:(NSString *)status {
    self.label.text = status;
}


@end
