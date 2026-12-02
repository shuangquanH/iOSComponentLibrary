//
//  SQViewController.m
//  SQLogServer
//
//  Created by 黄双全 on 08/20/2021.
//  Copyright (c) 2021 黄双全. All rights reserved.
//

#import "SQViewController.h"
#import "SQLogServer.h"



@interface SQViewController ()

@end

@implementation SQViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    [SQLogServer writeLogWithTitle:@"LOG2001"];
    NSLog(@"哈哈哈哈");
    
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    NSLog(@"嘿嘿嘿");
    
//    NSString *arr = [SQLogServer logPath];
    
    NSArray *arr2 = [SQLogServer logPaths];
    
//    [SQLogServer clearLogWithTitle:@"LOG2000"];
    
//    [SQLogServer clearLog];
//
//    NSString *arr3 = [SQLogServer logPath];
//
    NSArray *arr4 = [SQLogServer logPaths];
//
//    [SQLogServer closeLogWrite];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

@end
