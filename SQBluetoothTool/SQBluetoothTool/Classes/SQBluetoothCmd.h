//
//  SQBluetoothCmd.h
//  SQBluetoothTool_Example
//
//  Created by 爵耳 on 2022/10/31.
//  Copyright © 2022 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQBluetoothCmd : NSObject

@property (nonatomic,strong) NSMutableData *cmdData;

/**
 * 打印指令
 *
 */
- (NSData *)print;

/**
 * 换页指令
 *
 */
- (NSData *)form;


/**
 *设置单位
 * @param unit  IN-INCHES 度量单位英寸 ---IN-CENTIMETERS 度量单位厘米 ---IN-MILLIMETERS 度量单位毫米 ---IN-DOTS 度量单位为点
 */
- (NSData *)addUnit:(NSString *)unit;
/**
 * 设置打印模板宽度
 *
 */
- (NSData *)pageWidth:(int)width;

/**
 * 设置打印模板高度
 *
 */
- (NSData *)pageHeight:(int)height;

/**
 * 页面设置初始化指令
 * offset,//整个标签的横向偏置点
 * hpx,//横向分辨率
 * vpx,//纵向分辨率
 * h,//标签最大高度
 * qty//要打印的标签数量
 */

- (NSData *)pageInitWithOffset:(NSInteger )offset hpx:(NSInteger )hpx vpx:(NSInteger )vpx h:(NSInteger )h qty:(NSInteger )qty;


/**
 * 添加cpcl图片指令
 * x,y打印图片开始坐标
 * image,需要打印的图片
 */
- (NSData *)addCpclImageWithX:(NSInteger)x y:(NSInteger)y image:(UIImage *)image;


@end

NS_ASSUME_NONNULL_END
