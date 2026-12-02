//
//  SQHookViewController.m
//  SQUtils_Example
//
//  Created by 爵耳 on 2022/1/11.
//  Copyright © 2022 黄双全. All rights reserved.
//

#import "SQHookViewController.h"
#import "SQHook.h"
#import "AppDelegate.h"




@interface SQHookViewController ()

@property (nonatomic,strong) NSObject *obj;

@end

@implementation SQHookViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.obj = [[NSObject alloc] init];
    
    UIButton *btn1 = [UIButton sqButtonWithTitle:@"点击交换方法" titleFont:20 titleColor:kCOLOR_333];
    [btn1 addTarget:self action:@selector(action1) forControlEvents:UIControlEventTouchUpInside];
    btn1.frame = CGRectMake(100, 300, 130, 40);
    [self.view addSubview:btn1];
    [btn1 sqAddShadowWithCornerRadius:10 withShadowOffset:CGSizeMake(3, 3) withShadowOpacity:0.5 withShadowColor:UIColor.blackColor];
    
    UIButton *btn2 = [UIButton sqButtonWithTitle:@"点击赋值" titleFont:20 titleColor:kCOLOR_333];
    [btn2 addTarget:self action:@selector(action2) forControlEvents:UIControlEventTouchUpInside];
    btn2.frame = CGRectMake(100, 400, 130, 40);
    [self.view addSubview:btn2];
    [btn2 sqAddShadowWithCornerRadius:10 withShadowOffset:CGSizeMake(3, 3) withShadowOpacity:0.5 withShadowColor:UIColor.blackColor];
    
    UIButton *btn3 = [UIButton sqButtonWithTitle:@"点击取值" titleFont:20 titleColor:kCOLOR_333];
    [btn3 addTarget:self action:@selector(action3) forControlEvents:UIControlEventTouchUpInside];
    btn3.frame = CGRectMake(100, 500, 130, 40);
    [self.view addSubview:btn3];
    [btn3 sqAddShadowWithCornerRadius:10 withShadowOffset:CGSizeMake(3, 3) withShadowOpacity:0.5 withShadowColor:UIColor.blackColor];
    
    
}





- (void)action1 {
    [self touchA];
    [SQHook hookClass:self.class fromSelector:@selector(touchA) fromeClassIsClassMethod:NO toClass:self.class toSelector:@selector(touchB) toClassisClassMethod:NO];
}

- (void)touchA {
    NSLog(@"A");
}

- (void)touchB {
    NSLog(@"B");
}


- (void)action2 {
    [SQHook hookSetAssociatedObject:self.obj propertyName:@"userName" protertyValue:@"黄双全"];
    NSLog(@"设置到obj.userName的值为:%@", @"黄双全");
}

- (void)action3 {
    NSString *str = [SQHook hookGetAssociatedObject:self.obj propertyName:@"userName"];
    NSLog(@"获取到obj.userName的值为:%@", str);
}






- (void)dealloc {
    NSLog(@"销毁了");
}


@end
