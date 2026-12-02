//
//  SQShowAlertAndSheet.h
//  APPSTART
//
//  Created by qwuser on 2019/6/27.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQShowAlertAndSheet : NSObject

/** textfield默认显示的text */
+ (NSString *)textFieldText;

/** 显示标题和副标题的alert */
+ (void)showAlertWithTitle:(nullable NSString *)title
                    detail:(nullable NSString *)detail
              actionTitles:(nullable NSArray<NSString *> *)actionTitles
               titleColors:(nullable NSArray *)titleColors
             selectHandler:(nullable void (^)(NSInteger selectIndex))selectHandler;

/** 显示带textfield的alert */
+ (void)showTextAlertWithTitle:(nullable NSString *)title
                     text:(nullable NSString *)text
                    placeHold:(nullable NSString *)placeHold
                  keyboardType:(UIKeyboardType)type
              actionTitles:(nullable NSArray<NSString *> *)actionTitles
               titleColors:(nullable NSArray *)titleColors
             selectHandler:(nullable void (^)(NSInteger selectIndex))selectHandler;

/** 显示sheet */
+ (void)showSheetWithTitle:(nullable NSString *)title
                    detail:(nullable NSString *)detail
              actionTitles:(nullable NSArray<NSString *> *)actionTitles
               titleColors:(nullable NSArray *)titleColors
             selectHandler:(nullable void (^)(NSInteger selectIndex))selectHandler;


@end

NS_ASSUME_NONNULL_END
