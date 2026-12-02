//
//  UIView+SQAnimations.m
//  APPSTART
//
//  Created by 爵耳 on 2020/12/7.
//  Copyright © 2020 qwuser. All rights reserved.
//

#import "UIView+SQAnimations.h"

@implementation UIView (SQAnimations)

-(void)sqShowQAnimate {
    CAKeyframeAnimation *animation = [CAKeyframeAnimation animation];
    animation.keyPath = @"transform.scale";
    animation.values = @[@1.0,@1.3,@0.9,@1.15,@0.95,@1.02,@1.0];
    animation.duration = 0.5;
    animation.calculationMode = kCAAnimationCubic;
    [self.layer addAnimation:animation forKey:nil];
}

- (void)sqShowWaveAnimation {
    [self showCATransitionAnimationWithType:@"rippleEffect" subtype:@"fromLeft"];
}

- (void)sqShowRoateAnimation {
    CATransform3D rotation = CATransform3DMakeRotation(M_PI, 0, 0.5, 0.0);
    [self showCATransform3DAnimationWithRotation:rotation];
}

- (void)showCATransform3DAnimationWithRotation:(CATransform3D)rotation {
    self.layer.transform = rotation;
    self.alpha =0.8;
    [UIView animateWithDuration:0.6 animations:^{
        self.layer.transform =CATransform3DIdentity;
        self.alpha =1;
    }];
}

- (void)showCATransitionAnimationWithType:(NSString *)type subtype:(NSString *)subtype {
    CATransition *transition = [CATransition animation];
    transition.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseIn];
    transition.duration = 1.0f;
    transition.type = type; // 指定动画类型 @"rippleEffect"
    transition.subtype = subtype; // 指定过渡方向@"fromLeft"
    // 设置开始和结束的进度，范围都是0.0-1.0
    transition.startProgress = 0.2f;
    transition.endProgress = 1.0f;
    NSString *keyStr = NSStringFromClass([self class]);
    [self.layer addAnimation:transition forKey:keyStr];
}

- (void)sqShowCellAnimation {
    self.alpha = 0;
    CABasicAnimation *scaleAnimation = [CABasicAnimation animationWithKeyPath:@"transform"];
    scaleAnimation.fromValue = [NSValue valueWithCATransform3D:CATransform3DMakeScale(0.8, 0.8, 0.8)];
    scaleAnimation.toValue  = [NSValue valueWithCATransform3D:CATransform3DMakeScale(1, 1, 1)];
    scaleAnimation.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseIn];
    [self.layer addAnimation:scaleAnimation forKey:@"transform"];
    [UIView animateWithDuration:.3 animations:^{
        self.alpha = 1;
    }];
}

@end
