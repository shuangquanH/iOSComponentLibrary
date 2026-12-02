//
//  SQShowAlertAndSheet.m
//  APPSTART
//
//  Created by qwuser on 2019/6/27.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "SQShowAlertAndSheet.h"
#import "SQAnimationAlertConf.h"
#import "NSString+SQExtension.h"
#import "SQMacroFile.h"


#define KTTITLETEXTFONT 18//标题文字大小
#define KDETAILTEXTFONT 14//详情文字大小
#define KBUTTONSTEXTFONT 16//按钮文字大小

#define KTEXTLEFTRIGHTMARGIN 20//文字左右间距
#define KTITLETOPMARGIN 22 //title距离顶部间距
#define KTITLEBOTTOMMARGIN 20//详情和title的间距

#define KDESCBOTTOMMARGIN 20//详情底部间距
#define KITEMSHEIGHT 44//底部按钮高度

#define KMINALERTHEIGHT 120//alert最小高度

typedef void(^itemHandleBlock)(NSInteger);

static itemHandleBlock  _block;

static UITextField  *_textField;

@implementation SQShowAlertAndSheet

/** 配置项  */
+ (CGFloat)getAlertWidth {
    return [UIScreen mainScreen].bounds.size.width-80;
}

+ (UIFont *)getAlertTitleFont {
    return [UIFont systemFontOfSize:KTTITLETEXTFONT];
}
+ (UIColor *)getAlertTitleColor {
    return [UIColor blackColor];
}

+ (UIFont *)getAlertDetailFont {
    return [UIFont systemFontOfSize:KDETAILTEXTFONT];
}
+ (UIColor *)getAlertDetailColor {
    return [UIColor lightGrayColor];
}

+ (void)showAlertWithTitle:(nullable NSString *)title
                    detail:(nullable NSString *)detail
              actionTitles:(nullable NSArray<NSString *> *)actionTitles
               titleColors:(nullable NSArray *)titleColors
             selectHandler:(nullable void (^)(NSInteger selectIndex))selectHandler {
    
    if (selectHandler) {    _block = selectHandler; }
    UIView  *alertView = [self creatAlertWithTitle:title
                                            detail:detail
                                         textField:nil
                                         placeHold:nil
                                      actionTitles:actionTitles
                                       titleColors:titleColors];
    [SQAnimationAlertConf showAlertWithView:alertView];
}
+ (void)showSheetWithTitle:(nullable NSString *)title
                    detail:(nullable NSString *)detail
              actionTitles:(nullable NSArray<NSString *> *)actionTitles
               titleColors:(nullable NSArray *)titleColors
             selectHandler:(nullable void (^)(NSInteger selectIndex))selectHandler {
    
    if (selectHandler) {    _block = selectHandler; }
    UIView  *sheet = [self creatSheetWithTitle:title
                                        detail:detail
                                  actionTitles:actionTitles
                                   titleColors:titleColors];
    [SQAnimationAlertConf showActionSheet:sheet];
    
}
+ (void)showTextAlertWithTitle:(nullable NSString *)title
                     text:(nullable NSString *)text
                    placeHold:(nullable NSString *)placeHold
                  keyboardType:(UIKeyboardType)type
              actionTitles:(nullable NSArray<NSString *> *)actionTitles
               titleColors:(nullable NSArray *)titleColors
                 selectHandler:(nullable void (^)(NSInteger selectIndex))selectHandler {
    if (selectHandler) {    _block = selectHandler; }
    UIView  *alertView = [self creatAlertWithTitle:title
                                            detail:nil
                                         textField:text
                                         placeHold:placeHold
                                      actionTitles:actionTitles
                                       titleColors:titleColors];
    [SQAnimationAlertConf showAlertWithView:alertView];
    _textField.keyboardType = type;
    [_textField becomeFirstResponder];
}


//创建sheet视图
+ (UIView *)creatSheetWithTitle:(nullable NSString *)title
                         detail:(nullable NSString *)detail
                   actionTitles:(nullable NSArray<NSString *> *)actionTitles
                    titleColors:(nullable NSArray *)titleColors {
    
    __block CGFloat maxY        = KTITLETOPMARGIN;
    CGFloat sheetWidth  = [UIScreen mainScreen].bounds.size.width;
    
    UIView  *contentView = [self creatConntentView];
    if (title) {
        UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, sheetWidth-2*KTEXTLEFTRIGHTMARGIN, 0)];
        titleLabel.text = title;
        titleLabel.font = [self getAlertTitleFont];
        [titleLabel sizeToFit];
        titleLabel.frame = CGRectMake((sheetWidth-titleLabel.frame.size.width)/2.0, maxY, titleLabel.frame.size.width, titleLabel.frame.size.height);
        [contentView addSubview:titleLabel];
        maxY = maxY+titleLabel.frame.size.height+10;
    }
    
    if (detail) {
        UILabel *detailLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, sheetWidth-2*KTEXTLEFTRIGHTMARGIN, 0)];
        detailLabel.numberOfLines = 0;
        detailLabel.text = detail;
        detailLabel.font = [self getAlertDetailFont];
        detailLabel.textColor = [self getAlertDetailColor];
        [detailLabel sizeToFit];
        detailLabel.frame = CGRectMake((sheetWidth-detailLabel.frame.size.width)/2.0, maxY, detailLabel.frame.size.width, detailLabel.frame.size.height);
        [contentView addSubview:detailLabel];
        maxY = maxY+detailLabel.frame.size.height+10;
    }
    
    
    if (actionTitles.count>0 || actionTitles.count == titleColors.count) {
        [actionTitles enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            UIButton    *itemButton = [UIButton buttonWithType:UIButtonTypeCustom];
            [itemButton setTitle:obj forState:UIControlStateNormal];
            [itemButton setTitleColor:titleColors[idx] forState:UIControlStateNormal];
            itemButton.titleLabel.font = [UIFont systemFontOfSize:KBUTTONSTEXTFONT];
            [contentView addSubview:itemButton];
            itemButton.frame = CGRectMake(0, maxY, sheetWidth, 44);
            itemButton.tag = 1000+idx;
            [itemButton addTarget:self action:@selector(itemButtonAction:) forControlEvents:UIControlEventTouchUpInside];
            
            UIView *line = [[UIView alloc] initWithFrame:CGRectMake(0, 0, sheetWidth, 0.5)];
            line.backgroundColor = [UIColor lightGrayColor];
            [itemButton addSubview:line];
            
            if (idx==actionTitles.count-1&&KISX) {
                maxY = maxY+64;
            } else {
                maxY=maxY+44;
            }
        }];
        
    }
    contentView.frame = CGRectMake(0, 0, sheetWidth, maxY);
    return contentView;
}


+ (NSString *)textFieldText {
    return _textField.text;
}

//创建alert视图
+ (UIView *)creatAlertWithTitle:(nullable NSString *)title
                         detail:(nullable NSString *)detail
                      textField:(nullable NSString *)text
                      placeHold:(nullable NSString *)placeHold
                   actionTitles:(nullable NSArray<NSString *> *)actionTitles
                    titleColors:(nullable NSArray *)titleColors {
    
    UIView  *contentView = [self creatConntentView];
    UILabel *titleLabel = [self creatAlertTitleLabelWithTitle:title];
    _textField          = [self creatTextFieldWithText:text placeHolde:placeHold];
    UILabel *detailLabel = [self creatDetailLabelWithDetailStr:detail];
    UIView  *itemsBackView = [self creatBottomViewWithactionTitles:actionTitles titleColors:titleColors];
    CGFloat maxY        = KTITLETOPMARGIN;
    CGFloat alertWidth  = [self getAlertWidth];
    
    if (titleLabel) {
        titleLabel.frame = CGRectMake(KTEXTLEFTRIGHTMARGIN, KTITLETOPMARGIN, titleLabel.frame.size.width, titleLabel.frame.size.height);
        [contentView addSubview: titleLabel];
        maxY = KTITLETOPMARGIN + titleLabel.frame.size.height + KTITLEBOTTOMMARGIN;
    }
    if (detailLabel) {
        detailLabel.frame = CGRectMake(KTEXTLEFTRIGHTMARGIN, maxY, detailLabel.frame.size.width, detailLabel.frame.size.height);
        [contentView addSubview:detailLabel];
        maxY = maxY + detailLabel.frame.size.height + KDESCBOTTOMMARGIN;
    }
    
    if (text || placeHold) {
        _textField.frame = CGRectMake(KTEXTLEFTRIGHTMARGIN, maxY, _textField.frame.size.width, _textField.frame.size.height);
        [contentView addSubview:_textField];
        maxY = maxY + _textField.frame.size.height + KDESCBOTTOMMARGIN;
    }
    
    if (titleLabel&&!detailLabel&&maxY<KMINALERTHEIGHT) {
        maxY = KMINALERTHEIGHT;//没有详情文字
        titleLabel.center = CGPointMake(alertWidth/2.0, KMINALERTHEIGHT/2.0);
    }
    if (!titleLabel&&detailLabel&&maxY<200) {
        maxY = KMINALERTHEIGHT;//没有标题文字
        detailLabel.center = CGPointMake(alertWidth/2.0, KMINALERTHEIGHT/2.0);
    }
    if (itemsBackView) {
        itemsBackView.frame = CGRectMake(0, maxY, alertWidth, KITEMSHEIGHT);
        [contentView addSubview:itemsBackView];
        maxY = maxY + KITEMSHEIGHT;
    } else {
        maxY = maxY + 20;
    }
    
    contentView.frame = CGRectMake(0, 0, alertWidth, maxY);
    
    return contentView;
}

//SubViews:
+ (UIView   *)creatConntentView {
    UIView  *contentView = [[UIView alloc] init];
    contentView.backgroundColor = [UIColor whiteColor];
    contentView.layer.cornerRadius = 4;
    contentView.layer.masksToBounds = YES;
    return contentView;
}

+ (UILabel *)creatAlertTitleLabelWithTitle:(NSString *)title {
    if ([NSString isNullStr:title]) {    return nil; }
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.numberOfLines = 0;
    titleLabel.text = title;
    titleLabel.textColor = [self getAlertTitleColor];
    titleLabel.font = [self getAlertTitleFont];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    CGFloat textLabelWidht = [self getAlertWidth]-2*KTEXTLEFTRIGHTMARGIN;
    CGFloat titleHeight = [title sqGetHeightWithFont:titleLabel.font width:textLabelWidht];
    titleLabel.frame = CGRectMake(0, 0, textLabelWidht, titleHeight);

    return titleLabel;
}

+ (UILabel   *)creatDetailLabelWithDetailStr:(NSString *)detail {
    if ([NSString isNullStr:detail]) {    return nil; }
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.numberOfLines = 0;
    detailLabel.text = detail;
    detailLabel.font = [self getAlertDetailFont];
    detailLabel.textColor = [self getAlertDetailColor];
    detailLabel.textAlignment = NSTextAlignmentCenter;
    CGFloat textLabelWidht = [self getAlertWidth]-2*KTEXTLEFTRIGHTMARGIN;
    CGFloat titleHeight = [detail sqGetHeightWithFont:detailLabel.font width:textLabelWidht];
    detailLabel.frame = CGRectMake(0, 0, textLabelWidht, titleHeight);
    
    return detailLabel;
}

+ (UITextField *)creatTextFieldWithText:(NSString *)text placeHolde:(NSString *)placeHold {
    CGFloat w = [self getAlertWidth]-2*KTEXTLEFTRIGHTMARGIN;
    CGRect frame = CGRectMake(0, 0, w, 60);
    UITextField *textfield = [[UITextField alloc] initWithFrame:frame];
    textfield.font = [UIFont systemFontOfSize:KDETAILTEXTFONT];
    textfield.placeholder = placeHold;
    if (text) { textfield.text = text; }
    return textfield;
}

+ (UIView *)creatBottomViewWithactionTitles:(NSArray<NSString *> *)actionTitles
                                titleColors:(NSArray *)titleColors {
    if (actionTitles.count<1 || actionTitles.count!=titleColors.count) {   return nil; }
    UIView  *backView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, [self getAlertWidth], KITEMSHEIGHT)];
    backView.backgroundColor = [UIColor whiteColor];
    
    
    CGFloat buttonWidth = [self getAlertWidth]/actionTitles.count;
    [actionTitles enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        UIButton    *itemButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [itemButton setTitle:obj forState:UIControlStateNormal];
        [itemButton setTitleColor:titleColors[idx] forState:UIControlStateNormal];
        itemButton.titleLabel.font = [UIFont systemFontOfSize:KBUTTONSTEXTFONT];
        [backView addSubview:itemButton];
        itemButton.frame = CGRectMake(idx*buttonWidth, 0, buttonWidth, backView.frame.size.height);
        itemButton.tag = 1000+idx;
        [itemButton addTarget:self action:@selector(itemButtonAction:) forControlEvents:UIControlEventTouchUpInside];
    }];
    
    [actionTitles enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (idx>0&&idx<actionTitles.count) {
            CGRect lineFrame = CGRectMake(idx*buttonWidth, 0, 0.5, backView.frame.size.height);
            UIView  *verLine = [[UIView alloc] initWithFrame:lineFrame];
            verLine.backgroundColor = [UIColor lightGrayColor];
            [backView addSubview:verLine];
        }
    }];
    
    UIView  *horLine = [[UIView alloc] initWithFrame:CGRectMake(0, 0, backView.frame.size.width, 0.5)];
    horLine.backgroundColor = [UIColor lightGrayColor];
    [backView addSubview:horLine];
    
    
    return backView;
}

+ (void)itemButtonAction:(UIButton  *)sender {
    NSInteger idx = sender.tag-1000;
    if (_block) { _block(idx); }
    [SQAnimationAlertConf dismiss];
}






@end
