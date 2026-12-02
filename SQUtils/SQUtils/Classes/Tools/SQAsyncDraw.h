//
//  SQAsyncDraw.h
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/14.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQAsyncDraw : NSObject

/** 中途取消绘制 */
- (void)cancel;

/** 需要异步渲染的图片 *//** 需要异步渲染的图片的frame */
- (void)asyncDrawWithImage:(UIImage *)image frame:(CGRect)frame;

/** 需要异步渲染的文字 *//** 需要异步渲染的文字的frame *//** 需要异步渲染的文字的attributes */
- (void)asyncDrawWithText:(NSString *)text
                    frame:(CGRect)frame
                attribute:(NSDictionary<NSAttributedStringKey, id> *)attributes;

/** 绘制直线 *//** 开始坐标 *//**  结束坐标*//**  线条宽度*//** 线条颜色 */
- (void)asyncDrawLineWithStart:(CGPoint)start
                           end:(CGPoint)end
                     lineWidth:(CGFloat)width
                         color:(UIColor *)color;

/** 需要渲染内容时调用(当所有需要的数据都赋值后, frame应与父视图的frame相同,否则赋值后会拉伸) */
- (void)startDrawFrame:(CGRect)frame complete:(void(^)(UIImage *))complete;

@end

NS_ASSUME_NONNULL_END
