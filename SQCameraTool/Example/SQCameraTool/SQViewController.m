//
//  SQViewController.m
//  SQCameraTool
//
//  Created by 黄双全 on 12/09/2020.
//  Copyright (c) 2020 黄双全. All rights reserved.
//

#import "SQViewController.h"
#import "SWQRCodeViewController.h"


@interface SQViewController () <SQQRCodeViewControllerDelegate>
@property (nonatomic,weak) UILabel *label;
@end

@implementation SQViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    UILabel *lab = [[UILabel alloc] initWithFrame:self.view.bounds];
    lab.textAlignment = NSTextAlignmentCenter;
    lab.text = @"点击扫描二维码";
    [self.view addSubview:lab];
    self.label = lab;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    SWQRCodeViewController *vc = [[SWQRCodeViewController alloc] init];
    vc.delegate = self;
    [self.navigationController pushViewController:vc animated:YES];
}


- (void)delegateOfHandleWithValue:(NSString *)value {
    NSLog(@"哈哈哈哈哈扫描到条码啦:%@", value);
    [self.navigationController popViewControllerAnimated:YES];
    self.label.text = [NSString stringWithFormat:@"扫描结果:%@", value];
    
}
- (void)delegateOfCanNotReadFromAlbumFailed {
    NSLog(@"呜呜呜呜,相册图片扫描失败了");
}



@end
