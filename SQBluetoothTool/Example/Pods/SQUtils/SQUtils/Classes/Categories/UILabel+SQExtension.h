//
//  UILabel+SQExtension.h
//  SQAPPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 apple. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    SQAppendFromLeft,
    SQAppendFromRight
} SQAppendType;


@interface UILabel (SQExtension)

/** 初始化  */
+ (UILabel *)sqLabelWithFont:(CGFloat)font textColor:(UIColor *)textColor;
+ (UILabel *)sqLabelWithFont:(CGFloat)font textColor:(UIColor *)textColor text:(NSString *)text;
+ (UILabel *)sqLabelWithFont:(CGFloat)font textColor:(UIColor *)textColor textAlignment:(NSTextAlignment)textAlignment;
+ (UILabel *)sqLabelWithFont:(CGFloat)font textColor:(UIColor *)textColor textAlignment:(NSTextAlignment)textAlignment text:(NSString *)text;

/** 改变行间距  */
- (void)sqLabelChangeLineSpaceWithSpace:(float)space;

 /** 改变字间距  */
- (void)sqLabelChangeWordSpaceWithSpace:(float)space;

/** 设置文字缩进 */
- (void)sqLabelFirstLineHeadIndent:(CGFloat)firstLineIndent headIndent:(CGFloat)headIndent;

/** 设置颜色  */
- (void)sqLabelSetTextColor:(UIColor *)color withRange:(NSRange)range;

/** 设置字体  */
- (void)sqLabelSetTextFont:(UIFont *)font withRange:(NSRange)range;

/** 拼接图片  */
- (void)sqLabelAppendImage:(UIImage *)image frome:(SQAppendType)appendType insertIndex:(NSInteger)index;
- (void)sqLabelAppendImage:(UIImage *)image imageFrame:(CGRect)frame frome:(SQAppendType)appendType insertIndex:(NSInteger)index;



@end

NS_ASSUME_NONNULL_END
