//
//  UILabel+SQExtension.m
//  SQAPPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 apple. All rights reserved.
//

#import "UILabel+SQExtension.h"
#import <objc/runtime.h>


static NSString *paragraphStyleKey = @"sq_paragraphStyle";

@interface UILabel (SQLabelParagraphStylePrivate)
@property (nonatomic, copy) NSMutableParagraphStyle *sq_paragraphStyle;
@end

@implementation UILabel (SQLabelParagraphStylePrivate)
- (NSMutableParagraphStyle *)sq_paragraphStyle {
    return objc_getAssociatedObject(self, &paragraphStyleKey);
}
- (void)setSq_paragraphStyle:(NSMutableParagraphStyle *)sq_paragraphStyle {
    objc_setAssociatedObject(self, &paragraphStyleKey, sq_paragraphStyle, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
@end


@implementation UILabel (SQExtension)

/** 初始化  */
+ (UILabel *)sqLabelWithFont:(CGFloat)font textColor:(UIColor *)textColor {
    return [self sqLabelWithFont:font textColor:textColor textAlignment:NSTextAlignmentLeft text:@""];
}
+ (UILabel *)sqLabelWithFont:(CGFloat)font textColor:(UIColor *)textColor text:(NSString *)text {
    return [self sqLabelWithFont:font textColor:textColor textAlignment:NSTextAlignmentLeft text:text];
}
+ (UILabel *)sqLabelWithFont:(CGFloat)font textColor:(UIColor *)textColor textAlignment:(NSTextAlignment)textAlignment {
    return [self sqLabelWithFont:font textColor:textColor textAlignment:textAlignment text:@""];
}
+ (UILabel *)sqLabelWithFont:(CGFloat)font textColor:(UIColor *)textColor textAlignment:(NSTextAlignment)textAlignment text:(NSString *)text {
    UILabel *label = [UILabel new];
    label.font = [UIFont systemFontOfSize:font];
    label.textColor = textColor;
    label.textAlignment = textAlignment;
    label.text = text;
    return label;
}
////////////////////////////////////////////////////////////////

- (void)sqLabelChangeLineSpaceWithSpace:(float)space {
    NSMutableAttributedString *attributedString = [self sqLabelAttributedText];
    NSMutableParagraphStyle *paragraphStyle = [self sqLabelParagraphStyle];
    [paragraphStyle setLineSpacing:space];
    NSRange styleRange = NSMakeRange(0, attributedString.length);
    [attributedString addAttribute:NSParagraphStyleAttributeName value:paragraphStyle range:styleRange];
}
- (void)sqLabelChangeWordSpaceWithSpace:(float)space {
    NSMutableAttributedString *attributedString = [self sqLabelAttributedText];
    [attributedString addAttribute:NSKernAttributeName value:@(space) range:NSMakeRange(0, [attributedString length])];
}
- (void)sqLabelFirstLineHeadIndent:(CGFloat)firstLineIndent headIndent:(CGFloat)headIndent {
    NSMutableAttributedString *attributedString = [self sqLabelAttributedText];
    NSMutableParagraphStyle *paragraphStyle = [self sqLabelParagraphStyle];
    NSRange styleRange = NSMakeRange(0, attributedString.length);
    paragraphStyle.firstLineHeadIndent = firstLineIndent;// 首行缩进
    paragraphStyle.headIndent = headIndent;//文字缩进
    [attributedString addAttribute:NSParagraphStyleAttributeName value:paragraphStyle range:styleRange];
}

- (void)sqLabelSetTextColor:(UIColor *)color withRange:(NSRange)range {
    NSMutableAttributedString *attributedString = [self sqLabelAttributedText];
    [attributedString addAttribute:NSForegroundColorAttributeName
                    value:color
                    range:range];
}
- (void)sqLabelSetTextFont:(UIFont *)font withRange:(NSRange)range {
    NSMutableAttributedString *attributedString = [self sqLabelAttributedText];
    [attributedString addAttribute:NSFontAttributeName
                             value:font
                             range:range];
}

- (void)sqLabelAppendImage:(UIImage *)image frome:(SQAppendType)appendType insertIndex:(NSInteger)index {
    NSMutableAttributedString *attributedString = [self sqLabelAttributedText];
    NSTextAttachment *attachment = [[NSTextAttachment alloc] init];
    attachment.image = image;
    NSAttributedString *attachmentStr = [NSAttributedString attributedStringWithAttachment:attachment];
    if (appendType==SQAppendFromLeft) {
        [attributedString insertAttributedString:attachmentStr atIndex:index];
    } else {
        [attributedString insertAttributedString:attachmentStr atIndex:attributedString.length-index];
    }
}
- (void)sqLabelAppendImage:(UIImage *)image imageFrame:(CGRect)frame frome:(SQAppendType)appendType insertIndex:(NSInteger)index {
    NSMutableAttributedString *attributedString = [self sqLabelAttributedText];
    NSTextAttachment *attachment = [[NSTextAttachment alloc] init];
    attachment.image = image;
    attachment.bounds = frame;
    NSAttributedString *attachmentStr = [NSAttributedString attributedStringWithAttachment:attachment];
    if (appendType==SQAppendFromLeft) {
        [attributedString insertAttributedString:attachmentStr atIndex:index];
    } else {
        [attributedString insertAttributedString:attachmentStr atIndex:attributedString.length-index];
    }
}














- (NSMutableAttributedString *)sqLabelAttributedText {
    NSMutableAttributedString *attributedString;
    if (self.attributedText) {
        attributedString = (NSMutableAttributedString *)self.attributedText;
    }
    NSAssert(attributedString!=nil, @"text不能为空");
    return attributedString;
}
- (NSMutableParagraphStyle *)sqLabelParagraphStyle {
    NSMutableParagraphStyle *paragraphStyle;
    if (self.sq_paragraphStyle) {
        paragraphStyle = self.sq_paragraphStyle;
    } else {
        paragraphStyle = [[NSMutableParagraphStyle alloc] init];
        self.sq_paragraphStyle = paragraphStyle;
    }
    return paragraphStyle;
}

@end










/**
    lineBreakMode：设置标签文字过长时的显示方式。
    label.lineBreakMode = NSLineBreakByCharWrapping;    //以字符为显示单位显示，后面部分省略不显示。
    label.lineBreakMode = NSLineBreakByClipping;        //剪切与文本宽度相同的内容长度，后半部分被删除。
    label.lineBreakMode = NSLineBreakByTruncatingHead;    //前面部分文字以……方式省略，显示尾部文字内容。
    label.lineBreakMode = NSLineBreakByTruncatingMiddle;    //中间的内容以……方式省略，显示头尾的文字内容。
    label.lineBreakMode = NSLineBreakByTruncatingTail;    //结尾部分的内容以……方式省略，显示头的文字内容。
    label.lineBreakMode = NSLineBreakByWordWrapping;
 
 
 
    NSTextAlignmentLeft //左对齐
    NSTextAlignmentCenter //居中
    NSTextAlignmentRight //右对齐
    NSTextAlignmentJustified//最后一行自然对齐
    NSTextAlignmentNatural //默认对齐脚本
 */
