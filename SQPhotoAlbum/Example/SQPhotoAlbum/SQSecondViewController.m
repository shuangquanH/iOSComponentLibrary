//
//  SQSecondViewController.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/13.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQSecondViewController.h"
#import "SQPhotoAlbum.h"

@interface SQSecondViewController () <SQPhotoAlbumDelegate>
@property (nonatomic,strong) SQPhotoAlbum *albun;
@end

@implementation SQSecondViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
        
    UIButton *btn = [[UIButton alloc] initWithFrame:CGRectMake(0, 0, 100, 40)];
    btn.center = CGPointMake(self.view.frame.size.width/2.0, self.view.frame.size.height/2.0+100);
    [btn setTitle:@"打开相册" forState:UIControlStateNormal];
    [self.view addSubview:btn];
    btn.backgroundColor = [UIColor blackColor];
    [btn addTarget:self action:@selector(actionOfGetPhotosBySystem:) forControlEvents:UIControlEventTouchUpInside];
    
}

/** 图片选择器实例 */
- (SQPhotoAlbum *)albun {
    if (!_albun) {
        _albun = [[SQPhotoAlbum alloc] init];
        _albun.isIncludeVideo = YES;
        _albun.allowTakeVideo = YES;
        _albun.maxSelectCount = 9;
        _albun.numberOfLine = 4;
    }
    return _albun;
}

/** 选择图片媒体 */
- (void)actionOfGetPhotosBySystem:(UIButton *)sender {
    [self.albun presentAlbumViewControllerWithDelegate:self];
}
/** 图片选择代理 */
- (void)delegateOfSelectedData:(NSArray *)data {
    NSLog(@"获取到图片或者视频:%@", data);
}

@end
