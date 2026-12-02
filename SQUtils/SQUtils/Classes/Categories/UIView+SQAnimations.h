//
//  UIView+SQAnimations.h
//  APPSTART
//
//  Created by 爵耳 on 2020/12/7.
//  Copyright © 2020 qwuser. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIView (SQAnimations)

/** 显示q弹动画  */
-(void)sqShowQAnimate;
/** 水波动画  */
- (void)sqShowWaveAnimation;
/** 3D旋转动画  */
- (void)sqShowRoateAnimation;
/** cell加载显示动画 */
- (void)sqShowCellAnimation;

@end

NS_ASSUME_NONNULL_END
