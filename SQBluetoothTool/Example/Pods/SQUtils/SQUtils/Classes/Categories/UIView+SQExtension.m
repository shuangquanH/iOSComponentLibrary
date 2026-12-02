//
//  UIView+SQExtension.m
//  APPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "UIView+SQExtension.h"
#import <objc/runtime.h>

static NSString *shadowLayerKey = @"sq_shadowlayerkey";

@interface UIView(SQShadowVie)
@property (nonatomic, strong)   CALayer        *sqshadowlayer;
@end
@implementation UIView(SQShadowVie)
- (CALayer *)sqshadowlayer {
    return objc_getAssociatedObject(self, &shadowLayerKey);
}
- (void)setSqshadowlayer:(CALayer *)sqshadowlayer {
    objc_setAssociatedObject(self, &shadowLayerKey, sqshadowlayer, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
@end


@implementation UIView (SQExtension)

- (UIViewController *)topViewController {
    UIViewController *resultVC;
    resultVC = [self _topViewController:[[UIApplication sharedApplication].keyWindow rootViewController]];
    while (resultVC.presentedViewController) {
        resultVC = [self _topViewController:resultVC.presentedViewController];
    }
    return resultVC;
}
 
- (UIViewController *)_topViewController:(UIViewController *)vc {
    if ([vc isKindOfClass:[UINavigationController class]]) {
        return [self _topViewController:[(UINavigationController *)vc topViewController]];
    } else if ([vc isKindOfClass:[UITabBarController class]]) {
        return [self _topViewController:[(UITabBarController *)vc selectedViewController]];
    } else {
        return vc;
    }
    return nil;
}

- (void)sqSetCircleRadius:(float)radius {
    self.layer.masksToBounds = YES;
    self.layer.cornerRadius = radius;
}

- (void)sqSetBorderWidth:(float)borderWidth borderColor:(UIColor *)borderColor {
    self.layer.borderWidth = borderWidth;
    self.layer.borderColor = borderColor.CGColor;
}

- (void)sqAddShadowWithCornerRadius:(CGFloat)cornerRadius withShadowOffset:(CGSize)shadowOffset withShadowOpacity:(CGFloat)shadowOpacity withShadowColor:(UIColor *)shadowColor {
    NSAssert(self.frame.size.width>0, @"请先设置frame");
    CALayer *tlayer = self.sqshadowlayer;
    if (!tlayer) {
        self.layer.cornerRadius = cornerRadius;
        self.layer.masksToBounds = YES;
        
        self.sqshadowlayer = [CALayer layer];
        self.sqshadowlayer.frame = self.frame;
        self.sqshadowlayer.backgroundColor = UIColor.whiteColor.CGColor;
        self.sqshadowlayer.cornerRadius = cornerRadius;
        self.sqshadowlayer.shadowOffset = shadowOffset;
        self.sqshadowlayer.shadowOpacity = shadowOpacity;
        self.sqshadowlayer.shadowColor = shadowColor.CGColor;
        [self.superview.layer insertSublayer:self.sqshadowlayer below:self.layer];
    }
}

- (void)sqAddTapgestureWithTrget:(id)target action:(SEL)tapAction {
    if (self.userInteractionEnabled == NO) {
        self.userInteractionEnabled = YES;
    }
    UITapGestureRecognizer  *tap = [[UITapGestureRecognizer alloc] initWithTarget:target action:tapAction];
    [self addGestureRecognizer:tap];
}



- (void)setSqCenterX:(CGFloat)sqCenterX {
    CGPoint center = self.center;
    center.x = sqCenterX;
    self.center = center;
}
- (CGFloat)sqCenterX {
    return self.center.x;
}
- (void)setSqCenterY:(CGFloat)sqCenterY {
    CGPoint center = self.center;
    center.y = sqCenterY;
    self.center = center;
}
-(CGFloat)sqCenterY {
    return self.center.y;
}
- (void)setSqLeft:(CGFloat)sqLeft {
    CGRect frame = self.frame;
    frame.origin.x = sqLeft;
    self.frame = frame;
}
-(CGFloat)sqLeft{
    return self.frame.origin.x;
}

- (void)setSqTop:(CGFloat)sqTop {
    CGRect frame = self.frame;
    frame.origin.y=sqTop;
    self.frame = frame;
}
-(CGFloat)sqTop{
    return self.sqOrigin.y;
}

- (void)setSqSize:(CGSize)sqSize {
    CGRect frame = self.frame;
    frame.size = sqSize;
    self.frame = frame;
}
-(CGSize)sqSize {
    return self.frame.size;
}

- (void)setSqOrigin:(CGPoint)sqOrigin {
    CGRect frame = self.frame;
    frame.origin = sqOrigin;
    self.frame = frame;
}
-(CGPoint)sqOrigin {
    return  self.frame.origin;
}

- (void)setSqWidth:(CGFloat)sqWidth {
    CGRect frame = self.frame;
    frame.size.width = sqWidth;
    self.frame = frame;
}
-(CGFloat)sqWidth {
    return self.frame.size.width;
}

- (void)setSqHeight:(CGFloat)sqHeight {
    CGRect frame = self.frame;
    frame.size.height = sqHeight;
    self.frame = frame;
}
-(CGFloat)sqHeight {
    return  self.frame.size.height;
}

- (void)setSqRight:(CGFloat)sqRight {
    CGRect frame = self.frame;
    frame.origin.x = sqRight - frame.size.width;
    self.frame = frame;
}
- (CGFloat)sqRight {
    return self.sqLeft+self.sqWidth;
}

- (void)setSqBottom:(CGFloat)sqBottom {
    CGRect frame = self.frame;
    frame.origin.y = sqBottom - frame.size.height;
    self.frame = frame;
}
- (CGFloat)sqBottom {
    return self.sqTop+self.sqHeight;
}


@end
