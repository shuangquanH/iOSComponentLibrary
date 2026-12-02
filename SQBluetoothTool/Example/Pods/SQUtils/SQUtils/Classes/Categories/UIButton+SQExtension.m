//
//  UIButton+SQExtension.m
//  APPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "UIButton+SQExtension.h"
#import "NSString+SQExtension.h"

@implementation UIButton (SQExtension)

-(void)sqStartCountdownWitTime:(NSInteger)timeInt {
    __block NSInteger time = timeInt; //倒计时时间
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    dispatch_source_t _timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
    dispatch_source_set_timer(_timer,dispatch_walltime(NULL, 0),1.0*NSEC_PER_SEC, 0); //每秒执行
    dispatch_source_set_event_handler(_timer, ^{
        if(time <= 0){
            dispatch_source_cancel(_timer);//倒计时结束，关闭，设置按钮的样式
            dispatch_async(dispatch_get_main_queue(), ^{
                [self setTitle:@"重新发送" forState:UIControlStateNormal];
                [self setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
                self.userInteractionEnabled = YES;
            });
        }else{
            int seconds = time % 60;
            dispatch_async(dispatch_get_main_queue(), ^{//设置按钮显示读秒效果
                [self setTitle:[NSString stringWithFormat:@"重新发送(%.2d)", seconds] forState:UIControlStateNormal];
                [self setTitleColor:[UIColor grayColor] forState:UIControlStateNormal];
                self.userInteractionEnabled = NO;
            });
            time--;
        }
    });
    dispatch_resume(_timer);
}


- (void)sqSetButtonImageWithUrl:(NSString *)url {
    NSURL * loadUrl = [NSURL URLWithString:url];
    dispatch_queue_t xrQueue = dispatch_queue_create("loadImage", NULL); // 创建GCD线程队列
    dispatch_async(xrQueue, ^{
        UIImage * img = [UIImage imageWithData:[NSData dataWithContentsOfURL:loadUrl]];
        dispatch_async(dispatch_get_main_queue(), ^{
            [self setImage:img forState:UIControlStateNormal];
        });
    });
}

- (void)sqSetButtonImageWithUrl:(NSString *)url withType:(UIControlState)state {
    NSURL * loadUrl = [NSURL URLWithString:url];
    dispatch_queue_t xrQueue = dispatch_queue_create("loadImage", NULL); // 创建GCD线程队列
    dispatch_async(xrQueue, ^{
        UIImage * img = [UIImage imageWithData:[NSData dataWithContentsOfURL:loadUrl]];
        dispatch_async(dispatch_get_main_queue(), ^{
            [self setImage:img forState:state];
        });
    });
}

- (void)sqSetImagePosition:(SQButtonImagePositionType)postion spacing:(CGFloat)spacing {
    CGFloat imageWith = self.imageView.image.size.width;
    CGFloat imageHeight = self.imageView.image.size.height;
    CGFloat labelHeight = self.titleLabel.bounds.size.height;
    CGFloat labelWidth = [self.titleLabel.text sqGetWidthWithFont:self.titleLabel.font height:labelHeight];
    
    CGFloat imageOffsetX = (imageWith + labelWidth) / 2 - imageWith / 2;//image中心移动的x距离
    CGFloat imageOffsetY = imageHeight / 2 + spacing / 2;//image中心移动的y距离
    CGFloat labelOffsetX = (imageWith + labelWidth / 2) - (imageWith + labelWidth) / 2;//label中心移动的x距离
    CGFloat labelOffsetY = labelHeight / 2 + spacing / 2;//label中心移动的y距离
    
    switch (postion) {
        case SQImagePositionLeft:
            self.imageEdgeInsets = UIEdgeInsetsMake(0, -spacing/2, 0, spacing/2);
            self.titleEdgeInsets = UIEdgeInsetsMake(0, spacing/2, 0, -spacing/2);
            break;
            
        case SQImagePositionRight:
            self.imageEdgeInsets = UIEdgeInsetsMake(0, labelWidth + spacing/2, 0, -(labelWidth + spacing/2));
            self.titleEdgeInsets = UIEdgeInsetsMake(0, -(imageHeight + spacing/2), 0, imageHeight + spacing/2);
            break;
            
        case SQImagePositionTop:
            self.imageEdgeInsets = UIEdgeInsetsMake(0, imageOffsetX, imageOffsetY, -imageOffsetX);
            self.titleEdgeInsets = UIEdgeInsetsMake(labelOffsetY+imageOffsetY+spacing, -labelOffsetX, -labelOffsetY, labelOffsetX);
            break;
            
        case SQImagePositionBottom:
            self.imageEdgeInsets = UIEdgeInsetsMake(imageOffsetY, imageOffsetX, -imageOffsetY, -imageOffsetX);
            self.titleEdgeInsets = UIEdgeInsetsMake(-labelOffsetY, -labelOffsetX, labelOffsetY, labelOffsetX);
            break;
            
        default:
            break;
    }
}




+ (UIButton *)sqButtonWithTitle:(NSString *)title titleFont:(CGFloat)titleFont titleColor:(UIColor *)titleColor {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    [button setTitle:title forState:UIControlStateNormal];
    [button setTitleColor:titleColor forState:UIControlStateNormal];
    button.titleLabel.font = [UIFont systemFontOfSize:titleFont];
    return button;
}
+ (UIButton *)sqButtonWithTitle:(NSString *)title titleFont:(CGFloat)titleFont titleColor:(UIColor *)titleColor bgColor:(UIColor *)bgColor {
    UIButton *btn = [UIButton sqButtonWithTitle:title titleFont:titleFont titleColor:titleColor];
    [btn setBackgroundColor:bgColor];
    return btn;
}
+ (UIButton *)sqButtonWithTitle:(NSString *)title titleFont:(CGFloat)titleFont titleColor:(UIColor *)titleColor normalImage:(NSString *)normalImage highlightImage:(NSString *)highlightImage {
    UIButton *button = [UIButton sqButtonWithTitle:title titleFont:titleFont titleColor:titleColor];
    [button setImage:[UIImage imageNamed:normalImage] forState:UIControlStateNormal];
    if (highlightImage) {
        [button setImage:[UIImage imageNamed:highlightImage] forState:UIControlStateHighlighted];
    }
    return button;
}
+ (UIButton *)sqButtonWithNormalImage:(NSString *)normalImage highlightImage:(NSString *)highlightImage {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    [button setImage:[UIImage imageNamed:normalImage] forState:UIControlStateNormal];
    if (highlightImage) {
        [button setImage:[UIImage imageNamed:highlightImage] forState:UIControlStateHighlighted];
    }
    return button;
}

@end
