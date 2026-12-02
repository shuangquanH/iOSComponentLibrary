//
//  UIView+SQPlaceholdView.h
//  APPSTART
//
//  Created by qwuser on 2019/4/24.
//  Copyright © 2019 qwuser. All rights reserved.
//  空白页

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIView (SQPlaceholdView)

/** 图片带文字  */
- (void)sqShowPlaceholdWithImage:(UIImage *)image withText:(NSString *)text topOffet:(CGFloat)offet imageMargin:(CGFloat)margin;

/** 图片带刷新按钮  */
- (void)sqShowPlaceholdWithImage:(UIImage *)image topOffet:(CGFloat)offet withRefreshButton:(NSString *)refreshTitle refreshTarget:(id)target refreshSelect:(SEL)refreshAction;

/** 文字带刷新按钮  */
- (void)sqShowPlaceholdWithText:(NSString *)text topOffet:(CGFloat)offet withRefreshButton:(NSString *)refreshTitle refreshTarget:(id)target refreshSelect:(SEL)refreshAction;

/** 图片带文字带刷新按钮  */
- (void)sqShowPlaceholdWithImage:(UIImage *)image withText:(NSString *)text topOffet:(CGFloat)offet imageMargin:(CGFloat)margin withRefreshButton:(NSString *)refreshTitle refreshTarget:(id)target refreshSelect:(SEL)refreshAction;

/** 释放视图 */
- (void)sqDisMissPlaceholdView;

@end

NS_ASSUME_NONNULL_END
