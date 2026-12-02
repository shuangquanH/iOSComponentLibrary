//
//  UIView+SQExtension.h
//  APPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIView (SQExtension)


/** 所在viewController  */
- (UIViewController *)topViewController;

/** 设置圆角  */
- (void)sqSetCircleRadius:(float)radius;

/** 设置描边  */
- (void)sqSetBorderWidth:(float)borderWidth borderColor:(UIColor *)borderColor;

/** 添加圆角和阴影  */
- (void)sqAddShadowWithCornerRadius:(CGFloat)cornerRadius withShadowOffset:(CGSize)shadowOffset withShadowOpacity:(CGFloat)shadowOpacity withShadowColor:(UIColor *)shadowColor;

/** 添加手势  */
- (void)sqAddTapgestureWithTrget:(id)target action:(SEL)tapAction;



@property(assign,nonatomic)     CGFloat sqLeft;
@property(assign,nonatomic)     CGFloat sqTop;
@property(assign,nonatomic)     CGFloat sqBottom;
@property(assign,nonatomic)     CGFloat sqRight;
@property(assign,nonatomic)     CGFloat sqCenterX;
@property(assign,nonatomic)     CGFloat sqCenterY;
@property(assign,nonatomic)     CGFloat sqWidth;
@property(assign,nonatomic)     CGFloat sqHeight;
@property(assign,nonatomic)     CGSize  sqSize;
@property(assign,nonatomic)     CGPoint sqOrigin;









@end

NS_ASSUME_NONNULL_END
