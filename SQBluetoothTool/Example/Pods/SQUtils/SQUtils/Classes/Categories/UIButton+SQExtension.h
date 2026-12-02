//
//  UIButton+SQExtension.h
//  APPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


typedef enum : NSUInteger {
    SQImagePositionLeft = 0,              //图片在左，文字在右，默认
    SQImagePositionRight = 1,             //图片在右，文字在左
    SQImagePositionTop = 2,               //图片在上，文字在下
    SQImagePositionBottom = 3,            //图片在下，文字在上
} SQButtonImagePositionType;



@interface UIButton (SQExtension)

/** 开始倒计时 */
- (void)sqStartCountdownWitTime:(NSInteger)timeInt;

/** 给button设置网络图片  */
- (void)sqSetButtonImageWithUrl:(NSString *)url;
- (void)sqSetButtonImageWithUrl:(NSString *)url withType:(UIControlState)state;


/**
 *  利用UIButton的titleEdgeInsets和imageEdgeInsets来实现文字和图片的自由排列
 *  注意：这个方法需要在设置图片和文字之后才可以调用，且button的大小要大于 图片大小+文字大小+spacing
 *
 *  @param spacing 图片和文字的间隔
 */
- (void)sqSetImagePosition:(SQButtonImagePositionType)postion spacing:(CGFloat)spacing;





/** 初始化  */
+ (UIButton *)sqButtonWithTitle:(NSString * _Nullable)title titleFont:(CGFloat)titleFont titleColor:(UIColor * _Nullable)titleColor;
+ (UIButton *)sqButtonWithTitle:(NSString * _Nullable)title titleFont:(CGFloat)titleFont titleColor:(UIColor * _Nullable)titleColor bgColor:(UIColor * _Nullable)bgColor;
+ (UIButton *)sqButtonWithTitle:(NSString * _Nullable)title titleFont:(CGFloat)titleFont titleColor:(UIColor * _Nullable)titleColor normalImage:(NSString * _Nullable)normalImage highlightImage:(NSString * _Nullable)highlightImage;
+ (UIButton *)sqButtonWithNormalImage:(NSString * _Nullable)normalImage highlightImage:(NSString * _Nullable)highlightImage;


@end

NS_ASSUME_NONNULL_END
