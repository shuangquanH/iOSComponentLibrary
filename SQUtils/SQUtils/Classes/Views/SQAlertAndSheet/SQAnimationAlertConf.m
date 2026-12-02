//
//  SQAnimationAlertConf.m
//  APPSTART
//
//  Created by qwuser on 2019/6/27.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "SQAnimationAlertConf.h"

#define COLOR(R, G, B, A) [UIColor colorWithRed:R/255.0 green:G/255.0 blue:B/255.0 alpha:A]

@implementation SQAnimationAlertConf {
    UIView      *contentView;
    UIView      *insideView;
    BOOL        isActionSheet;
}

+ (instancetype)shareManager {
    static SQAnimationAlertConf *manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[SQAnimationAlertConf alloc] init];
        UIWindow *keyWindow = [UIApplication sharedApplication].keyWindow;
        manager->contentView = [[UIView alloc] initWithFrame:keyWindow.bounds];
        UITapGestureRecognizer  *tap = [[UITapGestureRecognizer alloc] initWithTarget:manager action:@selector(touchContentView:)];
        [manager->contentView addGestureRecognizer:tap];
    });
    return manager;
}


/** 显示  */
- (void)showAlertWithView:(UIView *)view {
    [insideView removeFromSuperview];
    insideView = view;
    contentView.backgroundColor = COLOR(0, 0, 0, self.maskAlpha);
    [[UIApplication sharedApplication].keyWindow addSubview:contentView];
    
    CGFloat pointX = contentView.frame.size.width/2.0;
    CGFloat pointY = contentView.frame.size.height/2.0-40;
    insideView.center = CGPointMake(pointX, pointY);
    [contentView addSubview:insideView];
    
    [self showAnimation];
}

/** 消失  */
- (void)dismiss {
    [UIView animateWithDuration:0.2 animations:^{
        self->contentView.backgroundColor = COLOR(0, 0, 0, 0);
        self->insideView.alpha = 0;
        [self dismissAnimation];
    } completion:^(BOOL finished) {
        self->insideView.transform = CGAffineTransformIdentity;
        [self->insideView removeFromSuperview];
        [self->contentView removeFromSuperview];
        self->insideView = nil;
    }];
    isActionSheet = NO;
}

/** 显示的动画效果  */
- (void)showAnimation {
    switch (self.animationType) {
        case SQAlertAnimationTypeCurve:
        {
            CABasicAnimation *opacityAnimation = [CABasicAnimation animationWithKeyPath:@"opacity"];
            opacityAnimation.fromValue = @0.;
            opacityAnimation.toValue = @1.;
            opacityAnimation.duration = self.animationDuration * 0.5f;
            
            CAKeyframeAnimation *scaleAnimation = [CAKeyframeAnimation animationWithKeyPath:@"transform"];
            insideView.layer.transform = CATransform3DIdentity;
            CATransform3D startingScale = CATransform3DScale(insideView.layer.transform, 0, 0, 0);
            CATransform3D overshootScale = CATransform3DScale(insideView.layer.transform, 1.05, 1.05, 1.0);
            CATransform3D undershootScale = CATransform3DScale(insideView.layer.transform, 0.98, 0.98, 1.0);
            CATransform3D endingScale = insideView.layer.transform;
            
            NSMutableArray *scaleValues = [NSMutableArray arrayWithObject:[NSValue valueWithCATransform3D:startingScale]];
            NSMutableArray *keyTimes = [NSMutableArray arrayWithObject:@0.0f];
            NSMutableArray *timingFunctions = [NSMutableArray arrayWithObject:[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut]];
            
            [scaleValues addObjectsFromArray:@[[NSValue valueWithCATransform3D:overshootScale], [NSValue valueWithCATransform3D:undershootScale]]];
            [keyTimes addObjectsFromArray:@[@0.5f, @0.85f]];
            [timingFunctions addObject:[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut]];
            
            [scaleValues addObject:[NSValue valueWithCATransform3D:endingScale]];
            [keyTimes addObject:@1.0f];
            [timingFunctions addObject:[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut]];
            
            scaleAnimation.values = scaleValues;
            scaleAnimation.keyTimes = keyTimes;
            scaleAnimation.timingFunctions = timingFunctions;
            
            CAAnimationGroup *animationGroup = [CAAnimationGroup animation];
            animationGroup.animations = @[scaleAnimation, opacityAnimation];
            animationGroup.duration = self.animationDuration;
            animationGroup.removedOnCompletion = YES;
            animationGroup.fillMode = kCAFillModeForwards;
            
            [insideView.layer addAnimation:animationGroup forKey:nil];
        }
            break;
            
        case SQAlertAnimationTypeBottom:
        {
            insideView.frame = CGRectMake(insideView.frame.origin.x, contentView.frame.size.height, insideView.frame.size.width, insideView.frame.size.height);
            [UIView animateWithDuration:self.animationDuration delay:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
                CGFloat pointX = self->contentView.frame.size.width/2.0;
                CGFloat pointY = self->contentView.frame.size.height/2.0;
                self->insideView.center = CGPointMake(pointX, pointY);
            } completion:nil];
        }
            break;
            
        case SQAlertAnimationTypeTop:
        {
            insideView.frame = CGRectMake(insideView.frame.origin.x, -insideView.frame.size.height, insideView.frame.size.width, insideView.frame.size.height);
            [UIView animateWithDuration:self.animationDuration delay:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
                CGFloat pointX = self->contentView.frame.size.width/2.0;
                CGFloat pointY = self->contentView.frame.size.height/2.0;
                self->insideView.center = CGPointMake(pointX, pointY);
            } completion:nil];
        }
            break;
            
        default:
            break;
    }
    
}

/** 消失的动画效果  */
- (void)dismissAnimation {
    if (isActionSheet) {
        CGFloat orignX = (contentView.frame.size.width-insideView.frame.size.width)/2.0;
        insideView.frame = CGRectMake(orignX, contentView.frame.size.height, insideView.frame.size.width, insideView.frame.size.height);
        return;
    }
    switch (self.animationType) {
        case SQAlertAnimationTypeCurve:
        {
            CABasicAnimation *opacityAnimation = [CABasicAnimation animationWithKeyPath:@"opacity"];
            opacityAnimation.fromValue = @1.;
            opacityAnimation.toValue = @0.;
            opacityAnimation.duration = self.animationDuration;
            
            CAKeyframeAnimation *scaleAnimation = [CAKeyframeAnimation animationWithKeyPath:@"transform"];
            
            insideView.layer.transform = CATransform3DIdentity;
            CATransform3D startingScale   = CATransform3DIdentity;
            CATransform3D overshootScale  = CATransform3DScale(insideView.layer.transform, 1.1, 1.1, 1.0);
            CATransform3D undershootScale = CATransform3DScale(insideView.layer.transform, 0.2, 0.2, 1.0);
            
            NSMutableArray *scaleValues     = [NSMutableArray arrayWithObject:[NSValue valueWithCATransform3D:startingScale]];
            NSMutableArray *keyTimes        = [NSMutableArray arrayWithObject:@0.0f];
            NSMutableArray *timingFunctions = [NSMutableArray arrayWithObject:[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionDefault]];
            
            [scaleValues addObjectsFromArray:@[[NSValue valueWithCATransform3D:overshootScale],
                                               [NSValue valueWithCATransform3D:undershootScale]]];
            [keyTimes addObjectsFromArray:@[@0.2f, @1.0f]];
            [timingFunctions addObjectsFromArray:@[[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut],
                                                   [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear]]];
            
            scaleAnimation.values = scaleValues;
            scaleAnimation.keyTimes = keyTimes;
            scaleAnimation.timingFunctions = timingFunctions;
            
            CAAnimationGroup *animationGroup = [CAAnimationGroup animation];
            animationGroup.animations = @[opacityAnimation, scaleAnimation];
            animationGroup.duration = self.animationDuration;
            animationGroup.removedOnCompletion = YES;
            animationGroup.fillMode = kCAFillModeForwards;
            [insideView.layer addAnimation:animationGroup forKey:nil];
        }
            break;
            
        case SQAlertAnimationTypeBottom:
        {
            insideView.frame = CGRectMake(insideView.frame.origin.x, contentView.frame.size.height, insideView.frame.size.width, insideView.frame.size.height);
        }
            break;
            
        case SQAlertAnimationTypeTop:
        {
            insideView.frame = CGRectMake(insideView.frame.origin.x, -insideView.frame.size.height, insideView.frame.size.width, insideView.frame.size.height);
        }
            break;
            
        default:
            break;
    }
}
- (void)showActionSheet:(UIView *)view {
    [insideView removeFromSuperview];
    insideView = view;
    isActionSheet = YES;
    contentView.backgroundColor = COLOR(0, 0, 0, self.maskAlpha);
    [[UIApplication sharedApplication].keyWindow addSubview:contentView];
    
    CGFloat orignX = (contentView.frame.size.width-insideView.frame.size.width)/2.0;
    insideView.frame = CGRectMake(orignX, contentView.frame.size.height, insideView.frame.size.width, insideView.frame.size.height);
    [contentView addSubview:insideView];
    
    CGFloat orignY = contentView.frame.size.height-insideView.frame.size.height;
    [UIView animateWithDuration:self.animationDuration delay:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
        self->insideView.frame = CGRectMake(orignX, orignY, self->insideView.frame.size.width, self->insideView.frame.size.height);
    } completion:nil];
}



/** 点击弹窗以外  */
- (void)touchContentView:(UITapGestureRecognizer *)sender {
    CGPoint point = [sender locationInView:contentView];
    if (point.x<self->insideView.frame.origin.x||
        point.x>self->insideView.frame.origin.x+self->insideView.frame.size.width||
        point.y<self->insideView.frame.origin.y||
        point.y>self->insideView.frame.origin.y+self->insideView.frame.size.height) {
        [self dismiss];
    }
}

- (CGFloat)maskAlpha {
    if (!_maskAlpha) {
        _maskAlpha = 0.4;
    }
    return _maskAlpha;
}
- (CGFloat)animationDuration {
    if (!_animationDuration) {
        _animationDuration = 0.3;
    }
    return _animationDuration;
}

/////////////////////////////////////////////
/////////////////////////////////////////////
/////////////////////////////////////////////
+ (void)showAlertWithView:(UIView *)view {
    [[self shareManager] showAlertWithView:view];
}
+ (void)showActionSheet:(UIView *)view {
    [[self shareManager] showActionSheet:view];
}
+ (void)dismiss {
    [[self shareManager] dismiss];
}
@end
