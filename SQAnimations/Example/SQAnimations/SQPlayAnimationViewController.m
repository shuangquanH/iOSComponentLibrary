//
//  SQPlayAnimationViewController.m
//  SQAnimations_Example
//
//  Created by 爵耳 on 2020/12/14.
//  Copyright © 2020 黄双全. All rights reserved.
//

#import "SQPlayAnimationViewController.h"
#import "SQAnimation.h"


@interface SQPlayAnimationViewController ()


@property (nonatomic, strong) SQAnimation *animation;

@end

@implementation SQPlayAnimationViewController {
    int     _whsize;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    if ([self.title isEqualToString:@"烟花"]) {
        self.view.backgroundColor = UIColor.blackColor;
    }
    
    self.animation = [[SQAnimation alloc] initWithJsonName:self.title];
    self.animation.parentView = self.view;
    [self.animation play];
    
    
    
    
    _whsize = 160;
    [self creatBtnWithTitle:@"-" x:20];
    [self creatBtnWithTitle:@"+" x:20+60];
    [self creatBtnWithTitle:@"渐变" x:20+60+60];
    [self creatBtnWithTitle:@"翻转" x:20+60+60+60];
    [self creatBtnWithTitle:@"弹性" x:20+60+60+60+60];
    

}

- (void)buttonAction:(UIButton *)sender {
    if ([sender.titleLabel.text isEqualToString:@"-"]) {
        _whsize = _whsize-40;
        self.animation.whSize = _whsize;
    }
    if ([sender.titleLabel.text isEqualToString:@"+"]) {
        _whsize = _whsize+40;
        self.animation.whSize = _whsize;
    }
    if ([sender.titleLabel.text isEqualToString:@"渐变"]) {
        self.animation.showOrDismiss = !self.animation.showOrDismiss;
    }
    if ([sender.titleLabel.text isEqualToString:@"翻转"]) {
        self.animation.showWater = true;
    }
    if ([sender.titleLabel.text isEqualToString:@"弹性"]) {
        self.animation.showQ = true;
    }
}



- (void)creatBtnWithTitle:(NSString *)title x:(CGFloat)x {
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.view addSubview:btn];
    [btn setTitle:title forState:UIControlStateNormal];
    [btn setTitleColor:UIColor.blueColor forState:UIControlStateNormal];
    [self.view addSubview:btn];
    [btn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
    
    btn.frame = CGRectMake(x, 40, 40, 40);
    btn.layer.cornerRadius = 20;
    btn.layer.masksToBounds = YES;
    btn.layer.borderColor = UIColor.blueColor.CGColor;
    btn.layer.borderWidth = 1;
}



- (void)dealloc {
    [self.animation stop];
    NSLog(@"%@已经销毁", self);
}


@end
