//
//  SQAnimationAlertConf.h
//  APPSTART
//
//  Created by qwuser on 2019/6/27.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


typedef enum : NSUInteger {
    SQAlertAnimationTypeCurve,    //界面中央果冻弹框动画(默认弹窗)
    SQAlertAnimationTypeBottom,   //界面底部弹框动画
    SQAlertAnimationTypeTop,      //弹框从上出现消失
} SQAlertAnimationType;

@interface SQAnimationAlertConf : NSObject

/** 实例变量设置属性  */
+ (instancetype)shareManager;

/** 弹出动画样式  */
@property (nonatomic, assign)   SQAlertAnimationType        animationType;
/** 背景布透明度(默认0.4)  */
@property (nonatomic, assign)   CGFloat                     maskAlpha;
/** 弹出动画时间(默认0.3秒)  */
@property (nonatomic, assign)   CGFloat                     animationDuration;




+ (void)showAlertWithView:(UIView *)view;
+ (void)showActionSheet:(UIView *)view;
+ (void)dismiss;


@end

NS_ASSUME_NONNULL_END
