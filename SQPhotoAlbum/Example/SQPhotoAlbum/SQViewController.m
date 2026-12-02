//
//  SQViewController.m
//  SQPhotoAlbum
//
//  Created by 黄双全 on 06/22/2021.
//  Copyright (c) 2021 黄双全. All rights reserved.
//

#import "SQViewController.h"

#import "SQSecondViewController.h"



@interface SQViewController () <UINavigationControllerDelegate, UIImagePickerControllerDelegate>
@end

@implementation SQViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
        
    UIButton *btn = [[UIButton alloc] initWithFrame:CGRectMake(0, 0, 100, 40)];
    btn.center = CGPointMake(self.view.frame.size.width/2.0, self.view.frame.size.height/2.0+100);
    [btn setTitle:@"选择媒体" forState:UIControlStateNormal];
    [self.view addSubview:btn];
    btn.backgroundColor = [UIColor blackColor];
    [btn addTarget:self action:@selector(actionOfGetPhotosBySystem:) forControlEvents:UIControlEventTouchUpInside];
    
}




/** 系统选择图片媒体 */
- (void)actionOfGetPhotosBySystem:(UIButton *)sender {
    
    SQSecondViewController *next = [SQSecondViewController new];
    [self.navigationController pushViewController:next animated:YES];
    return;
    
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    UIImagePickerController *pic = [[UIImagePickerController alloc] init];
    pic.delegate = self;
    [[UIApplication sharedApplication].keyWindow.rootViewController presentViewController:pic animated:YES completion:nil];
}





#pragma mark delegate:
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingImage:(UIImage *)image editingInfo:(nullable NSDictionary<UIImagePickerControllerInfoKey, id> *)editingInfo {
    NSLog(@"11111:%@, %@, %@", picker, image, editingInfo);
    
}
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey, id> *)info {
    NSLog(@"222222:%@, %@", picker, info);
    NSLog(@"%@", info[@"UIImagePickerControllerImageURL"]);
    
}
- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    NSLog(@"3333333:%@", picker);
    [picker dismissViewControllerAnimated:YES completion:nil];
}


@end
