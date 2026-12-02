//
//  UIImage+SQExtension.m
//  APPSTART
//
//  Created by qwuser on 2019/4/16.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "UIImage+SQExtension.h"
#import "NSString+SQExtension.h"

@implementation UIImage (SQExtension)

int p0[] = { 0, 0x80 };
int p1[] = { 0, 0x40 };
int p2[] = { 0, 0x20 };
int p3[] = { 0, 0x10 };
int p4[] = { 0, 0x08 };
int p5[] = { 0, 0x04 };
int p6[] = { 0, 0x02 };

/** 剪切成圆形图片 */
- (UIImage *)sqCreateCircleImage {
    //NO代表透明
    CGRect imageFrame = CGRectMake(0, 0, self.size.width, self.size.height);
    UIGraphicsBeginImageContextWithOptions(self.size,NO,0.0);
    [[UIBezierPath bezierPathWithRoundedRect:imageFrame cornerRadius:self.size.height*0.5] addClip];
    [self drawInRect:imageFrame];
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return image;
}

/** 获取图片内存大小 */
- (UInt64)sqGetImageMemorySize {
    UInt64 cgImageBytesPerRow = CGImageGetBytesPerRow(self.CGImage);
    UInt64 cgImageHeight = CGImageGetHeight(self.CGImage);
    UInt64 size  = cgImageHeight * cgImageBytesPerRow;
    return size;
}

/** 将图片转换成base64数据类型 */
- (NSString *)sqTransfromToBase64 {
    NSData *data=UIImageJPEGRepresentation(self, 0.1);
    NSString *enstr = [data base64EncodedStringWithOptions:NSDataBase64Encoding64CharacterLineLength];
    NSString *temp = [enstr stringByReplacingOccurrencesOfString:@" " withString:@""];
    temp = [temp stringByReplacingOccurrencesOfString:@"\r" withString:@""];
    temp = [temp stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    return temp;
}

/** 裁切图片，maxSize为最大边长度 */
- (UIImage *)sqCutImageWithMaxSize:(CGFloat)maxSize {
    CGSize sizeResult;
    if(self.size.width > self.size.height){
        float scale = self.size.width / maxSize;
        int height = self.size.height / scale;
        sizeResult = CGSizeMake(maxSize, height);
    } else {
        float scale = self.size.height/ maxSize;
        int width = self.size.width / scale;
        sizeResult = CGSizeMake(width, maxSize);
    }
    UIImage *resultImage;
    UIGraphicsBeginImageContextWithOptions(sizeResult, NO, 0);
    [self drawInRect:CGRectMake(0, 0, sizeResult.width, sizeResult.height)];
    resultImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return resultImage;
}

/** 用颜色返回一张图片 */
+ (UIImage *)sqCreateImageWithColor:(UIColor*) color {
    CGRect rect = CGRectMake(0.0f, 0.0f, 100.0f, 100.0f);
    UIGraphicsBeginImageContext(rect.size);
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextSetFillColorWithColor(context, [color CGColor]);
    CGContextFillRect(context, rect);
    UIImage *theImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return theImage;
}

+ (UIImage *)sqCreateImageWithText:(NSString *) text withFont:(CGFloat)font {
    CGFloat textWidth = [text sqGetWidthWithFont:[UIFont systemFontOfSize:font] height:font];
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(textWidth, font+2),NO,0.0);
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    CGContextSetCharacterSpacing(ctx, 10);
    CGContextSetTextDrawingMode (ctx, kCGTextFill);
    CGRect rect = CGRectMake(0, 0, textWidth, font+2);
    [text drawInRect:rect withAttributes:@{NSFontAttributeName : [UIFont systemFontOfSize:font]}];
    
    // transfer image
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    
    return image;
}

/** 生成二维码  */
+ (UIImage *)sqQRImageWithContent:(NSString *)content logo:(nullable UIImage *)logo qrWidth:(CGFloat)qrWidth borderWidth:(CGFloat)borderWidth {
    CGFloat contextW = qrWidth + 2 * borderWidth;//二维码宽度
    UIImage *qrCodeImage = [self createQRCodeWithContent:content size:CGSizeMake(qrWidth, qrWidth)];
    if (!qrCodeImage) return nil;
    CGRect bgRect = CGRectMake(0, 0, contextW, contextW);
    //头像大小不能大于画布的1/4
    CGFloat logoWidth = qrWidth * 0.25;
    if (logo) {
        logo = [self clipCornerRadius:logo withSize:CGSizeMake(logoWidth, logoWidth)];
    }
    
    CGPoint position = CGPointMake(contextW / 2, contextW / 2);
    //头像位置
    CGRect logoRect = CGRectMake(position.x - (logoWidth / 2), position.y - (logoWidth / 2), logoWidth, logoWidth);
    //二维码位置
    CGRect qrRect = CGRectMake(borderWidth, borderWidth, qrWidth, qrWidth);
    //画布
    UIBezierPath *bgPath = [UIBezierPath bezierPathWithRoundedRect:bgRect
                                                 byRoundingCorners:UIRectCornerAllCorners
                                                       cornerRadii:CGSizeMake(5, 5)];
    
    CGSize size = CGSizeMake(contextW, contextW);
    UIGraphicsBeginImageContextWithOptions(size, NO, [UIScreen mainScreen].scale);
    CGContextRef context = UIGraphicsGetCurrentContext();
    
    CGContextTranslateCTM(context, 0, size.height);
    CGContextScaleCTM(context, 1, -1);
    
    CGContextAddPath(context, bgPath.CGPath);
    CGContextClip(context);
    
    CGContextAddPath(context, bgPath.CGPath);
    CGContextSetFillColorWithColor(context, [UIColor whiteColor].CGColor);
    CGContextFillPath(context);
    
    CGContextDrawImage(context, qrRect, qrCodeImage.CGImage);
    if (logo) {
        CGContextDrawImage(context, logoRect, logo.CGImage);
    }
    
    CGContextTranslateCTM(context, 0, size.height);
    CGContextScaleCTM(context, 1, -1);
    
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return image;
}

+ (UIImage *)clipCornerRadius:(UIImage *)image withSize:(CGSize)size {
    CGFloat borderW = size.width / 15.0;
    CGFloat corenerRadius  = size.width / 5;
    //整个图标大小
    CGRect fullRect        = CGRectMake(0, 0, size.width, size.height);
    UIBezierPath *fullPath = [UIBezierPath bezierPathWithRoundedRect:fullRect
                                                   byRoundingCorners:UIRectCornerAllCorners
                                                         cornerRadii:CGSizeMake(corenerRadius, corenerRadius)];
    //logo外层边框
    CGFloat borderOrigin = borderW * 0.5;
    CGRect borderRect    = CGRectInset(fullRect, borderOrigin, borderOrigin);
    UIBezierPath *outerPath = [UIBezierPath bezierPathWithRoundedRect:borderRect
                                                    byRoundingCorners:UIRectCornerAllCorners
                                                          cornerRadii:CGSizeMake(borderRect.size.width / 5, borderRect.size.width / 5)];
    
    //logo
    CGFloat iconW  = size.width - 2 * borderW;
    UIImage *logo = [self createRectAcepitLogo:image];
    CGRect innerRect = CGRectMake(borderW, borderW, iconW, iconW);
    
    UIGraphicsBeginImageContextWithOptions(size, NO, [UIScreen mainScreen].scale);
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextSaveGState(context);
    {
        
        CGContextTranslateCTM(context, 0, size.height);
        CGContextScaleCTM(context, 1, -1);
        
        CGContextAddPath(context, fullPath.CGPath);
        CGContextClip(context);
        
        CGContextAddPath(context, fullPath.CGPath);
        CGContextSetFillColorWithColor(context, [UIColor whiteColor].CGColor);
        CGContextFillPath(context);
        
        CGContextDrawImage(context, innerRect, logo.CGImage);
        
        CGContextAddPath(context, outerPath.CGPath);
        CGContextSetStrokeColorWithColor(context, [UIColor whiteColor].CGColor);
        CGContextSetLineWidth(context, borderW);
        CGContextStrokePath(context);
        
        CGContextTranslateCTM(context, 0, size.height);
        CGContextScaleCTM(context, 1, -1);
    }
    
    CGContextRestoreGState(context);
    UIImage *radiusImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return radiusImage;
}

+ (UIImage *)createQRCodeWithContent:(NSString *)content size:(CGSize)size {
    
    NSData *stringData = [content dataUsingEncoding:NSUTF8StringEncoding];
    CIFilter *qrFilter = [CIFilter filterWithName:@"CIQRCodeGenerator"];
    [qrFilter setValue:stringData forKey:@"inputMessage"];
    [qrFilter setValue:@"H" forKey:@"inputCorrectionLevel"];
    
    CIImage *image = qrFilter.outputImage;
    
    CGRect extent  = CGRectIntegral(image.extent);
    CGFloat scale  = MIN(size.width / CGRectGetWidth(extent), size.width / CGRectGetHeight(extent));
    size_t width   = CGRectGetWidth(extent) * scale;
    size_t height  = CGRectGetHeight(extent) * scale;
    
    //创建DeviceGray灰度色调空间
    CGColorSpaceRef colorSpace = CGColorSpaceCreateDeviceGray();
    //创建bitmap
    CGContextRef bitmapRef = CGBitmapContextCreate(nil, width, height, 8, 0, colorSpace, (CGBitmapInfo)kCGImageAlphaNone);
    CIContext *context = [CIContext contextWithOptions:nil];
    CGImageRef bitmapImage = [context createCGImage:image fromRect:extent];
    CGContextSetInterpolationQuality(bitmapRef, kCGInterpolationNone);
    CGContextScaleCTM(bitmapRef, scale, scale);
    CGContextDrawImage(bitmapRef, extent, bitmapImage);
    //保存bitmap到图片
    CGImageRef scaledImage = CGBitmapContextCreateImage(bitmapRef);
    CGContextRelease(bitmapRef);
    CGImageRelease(bitmapImage);
    CGColorSpaceRelease(colorSpace);
    return [UIImage imageWithCGImage:scaledImage];
}

+ (UIImage *)createRectAcepitLogo:(UIImage *)logo {
    
    CGSize  size = logo.size;
    CGFloat width = MIN(size.width, size.height);
    CGRect  clipRect = CGRectMake(0, 0, width, width);
    CGRect  drawRect = CGRectMake(-(size.width - width) * 0.5,
                                  -(size.height - width) * 0.5,
                                  size.width,
                                  size.height);
    
    UIGraphicsBeginImageContextWithOptions(clipRect.size, NO, logo.scale);
    [logo drawInRect:drawRect];
    UIImage *result = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    
    return result;
}




// 生成条码
+ (UIImage *)sqBarcodeImageWithContent:(NSString *)content codeImageSize:(CGSize)size red:(CGFloat)red green:(CGFloat)green blue:(NSInteger)blue{
    UIImage *image = [self barcodeImageWithContent:content codeImageSize:size];
    int imageWidth = image.size.width;
    int imageHeight = image.size.height;
    size_t bytesPerRow = imageWidth * 4;
    uint32_t *rgbImageBuf = (uint32_t *)malloc(bytesPerRow * imageHeight);
    CGColorSpaceRef colorSpaceRef = CGColorSpaceCreateDeviceRGB();
    CGContextRef context = CGBitmapContextCreate(rgbImageBuf, imageWidth, imageHeight, 8, bytesPerRow, colorSpaceRef, kCGBitmapByteOrder32Little|kCGImageAlphaNoneSkipLast);
    CGContextDrawImage(context, CGRectMake(0, 0, imageWidth, imageHeight), image.CGImage);
    //遍历像素, 改变像素点颜色
    int pixelNum = imageWidth * imageHeight;
    uint32_t *pCurPtr = rgbImageBuf;
    for (int i = 0; i<pixelNum; i++, pCurPtr++) {
        if ((*pCurPtr & 0xFFFFFF00) < 0x99999900) {
            uint8_t* ptr = (uint8_t*)pCurPtr;
            ptr[3] = red*255;
            ptr[2] = green*255;
            ptr[1] = blue*255;
        }else{
            uint8_t* ptr = (uint8_t*)pCurPtr;
            ptr[0] = 0;
        }
    }
    //取出图片
    CGDataProviderRef dataProvider = CGDataProviderCreateWithData(NULL, rgbImageBuf, bytesPerRow * imageHeight, ProviderReleaseData);
    CGImageRef imageRef = CGImageCreate(imageWidth, imageHeight, 8, 32, bytesPerRow, colorSpaceRef,
                                        kCGImageAlphaLast | kCGBitmapByteOrder32Little, dataProvider,
                                        NULL, true, kCGRenderingIntentDefault);
    CGDataProviderRelease(dataProvider);
    UIImage *resultImage = [UIImage imageWithCGImage:imageRef];
    CGImageRelease(imageRef);
    CGContextRelease(context);
    CGColorSpaceRelease(colorSpaceRef);

    return resultImage;
}

//改变条形码尺寸大小
+ (UIImage *)barcodeImageWithContent:(NSString *)content codeImageSize:(CGSize)size{
    CIImage *image = [self barcodeImageWithContent:content];
    CGRect integralRect = CGRectIntegral(image.extent);
    CGFloat scale = MIN(size.width/CGRectGetWidth(integralRect), size.height/CGRectGetHeight(integralRect));

    size_t width = CGRectGetWidth(integralRect)*scale;
    size_t height = CGRectGetHeight(integralRect)*scale;
    CGColorSpaceRef colorSpaceRef = CGColorSpaceCreateDeviceGray();
    CGContextRef bitmapRef = CGBitmapContextCreate(nil, width, height, 8, 0, colorSpaceRef, (CGBitmapInfo)kCGImageAlphaNone);
    CIContext *context = [CIContext contextWithOptions:nil];
    CGImageRef bitmapImage = [context createCGImage:image fromRect:integralRect];
    CGContextSetInterpolationQuality(bitmapRef, kCGInterpolationNone);
    CGContextScaleCTM(bitmapRef, scale, scale);
    CGContextDrawImage(bitmapRef, integralRect, bitmapImage);

    CGImageRef scaledImage = CGBitmapContextCreateImage(bitmapRef);
    CGContextRelease(bitmapRef);
    CGImageRelease(bitmapImage);
    return [UIImage imageWithCGImage:scaledImage];
}

//生成最原始的条形码
+ (CIImage *)barcodeImageWithContent:(NSString *)content{
    CIFilter *qrFilter = [CIFilter filterWithName:@"CICode128BarcodeGenerator"];
    NSData *contentData = [content dataUsingEncoding:NSUTF8StringEncoding];
    [qrFilter setValue:contentData forKey:@"inputMessage"];
    [qrFilter setValue:@(0.00) forKey:@"inputQuietSpace"];
    CIImage *image = qrFilter.outputImage;
    return image;
}

void ProviderReleaseData (void *info, const void *data, size_t size){
    free((void*)data);
}

+ (uint8_t *)sqImageToGreyImage:(UIImage *)image {
    CGFloat actualWidth1 = image.size.width;
    int actualWidth  = floor((actualWidth1 + 7) / 8) * 8;
    CGFloat actualHeight = image.size.height;
    uint32_t *rgbImage = (uint32_t *) malloc(actualWidth * actualHeight * sizeof(uint32_t));
    CGColorSpaceRef colorSpace = CGColorSpaceCreateDeviceRGB();
    CGContextRef context = CGBitmapContextCreate(rgbImage, actualWidth, actualHeight, 8, actualWidth*4, colorSpace,
                                                 kCGImageAlphaPremultipliedLast | kCGBitmapByteOrder32Big);
    CGContextSetInterpolationQuality(context, kCGInterpolationHigh);
    CGContextSetShouldAntialias(context, NO);
    CGContextDrawImage(context, CGRectMake(0, 0, actualWidth, actualHeight), [image CGImage]);
    CGContextRelease(context);
    CGColorSpaceRelease(colorSpace);
    uint8_t *m_imageData = (uint8_t *) malloc(actualWidth * actualHeight);
    for(int y = 0; y < actualHeight; y++) {
        for(int x = 0; x < actualWidth; x++) {
            uint8_t *rgbPixel;
            rgbPixel =(uint8_t *) &rgbImage[(int)(y*actualWidth+x)];
            uint32_t gray = 0.3 * rgbPixel[0] + 0.59 * rgbPixel[1] + 0.11 * rgbPixel[2];
            int a =rgbPixel[3];
            if (actualWidth1>x) {
                if (a == 0) {
                    m_imageData[(int)(y*actualWidth+x)]=255;
                } else {
                    m_imageData[(int)(y*actualWidth+x)]=gray;
                }
            } else {
                m_imageData[(int)(y*actualWidth+x)]=255;
            }
        }
    }
    free(rgbImage);
    return m_imageData;
}


+ (unsigned char *)sqFormatThreshold:(unsigned char *)orgpixels width:(NSInteger)w height:(NSInteger)h {
    unsigned char * despixels = malloc(w*h);
    int graytotal = 0;
    int k = 0;
    int i;
    int j;
    int gray;
    for(i = 0; i < h; ++i) {
        for(j = 0; j < w; ++j) {
            gray = orgpixels[k] & 255;
            graytotal += gray;
            ++k;
        }
    }
    k = 0;
    for(i = 0; i < h; ++i) {
        for(j = 0; j < w; ++j) {
            gray = orgpixels[k] & 255;
            if(gray >= 128) {
                despixels[k] = 0;
            } else {
                despixels[k] = 1;
            }
            ++k;
        }
    }
    return despixels;
}

+ (NSData *)sqPixToTscCmd:(uint8_t *)src width:(NSInteger) width {
    int length = (int)width/8;
    uint8_t * data = malloc(length);
    int k = 0;
    for(int j = 0;k<length;++k){
        data[k] =(uint8_t)(p0[src[j]] + p1[src[j + 1]] + p2[src[j + 2]] + p3[src[j + 3]] + p4[src[j + 4]] + p5[src[j + 5]] + p6[src[j + 6]] + src[j + 7]);
        j+=8;
    }
    NSData *backData =[[NSData alloc] initWithBytes:data length:length];
    free(data);
    return backData;
}


@end
