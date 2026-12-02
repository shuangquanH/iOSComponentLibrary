//
//  UIImage+SQExtension.h
//  APPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIImage (SQExtension)


/** 剪切成圆形图片 */
- (UIImage *)sqCreateCircleImage;

/** 获取图片内存大小 */
- (UInt64)sqGetImageMemorySize;

/** 将图片转换成base64数据类型 */
- (NSString *)sqTransfromToBase64;

/** 裁切图片，maxSize为最大边长度 */
- (UIImage *)sqCutImageWithMaxSize:(CGFloat)maxSize;

/** 用颜色返回一张图片 */
+ (UIImage *)sqCreateImageWithColor:(UIColor *) color;

/** 用文字返回一张图片  */
+ (UIImage *)sqCreateImageWithText:(NSString *) text withFont:(CGFloat)font;

/** 生成二维码  */
+ (UIImage *)sqQRImageWithContent:(NSString *)content logo:(nullable UIImage *)logo qrWidth:(CGFloat)qrWidth borderWidth:(CGFloat)borderWidth;

/** 生成条码 */
+ (UIImage *)sqBarcodeImageWithContent:(NSString *)content codeImageSize:(CGSize)size red:(CGFloat)red green:(CGFloat)green blue:(NSInteger)blue;


/** 将图片转为黑白图片数据 */
+ (uint8_t *)sqImageToGreyImage:(UIImage *)image;
+ (unsigned char *)sqFormatThreshold:(unsigned char *)orgpixels width:(NSInteger)w height:(NSInteger)h;

/** 图片数据流转打印类型数据 */
+ (NSData *)sqPixToTscCmd:(uint8_t *)src width:(NSInteger) width;
@end

NS_ASSUME_NONNULL_END
