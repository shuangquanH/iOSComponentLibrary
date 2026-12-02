//
//  SQAsyncDraw.m
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/14.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQAsyncDraw.h"
#import "SQGCD.h"

const int threadN = 6;//一次最多处理几条数据
static dispatch_semaphore_t __semaphore;

@implementation SQAsyncDraw {
    
    BOOL    _canceled;
    
    NSMutableArray  <NSDictionary *> *_images;
    
    NSMutableArray <NSDictionary *> *_texts;
    
    NSMutableArray <NSDictionary *> *_lines;
}


+ (void)initialize {
    if (self == [SQAsyncDraw class]) {
        __semaphore = dispatch_semaphore_create(threadN);
    }
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _images = [NSMutableArray array];
        _texts = [NSMutableArray array];
        _lines = [NSMutableArray array];
    }
    return self;
}

- (void)cancel {
    _canceled = YES;
}

- (void)asyncDrawWithImage:(UIImage *)image frame:(CGRect)frame {
    NSValue *frameValue = [NSValue valueWithCGRect:frame];
    NSDictionary *dic = @{@"img":image, @"frame":frameValue};
    [_images addObject:dic];
}

- (void)asyncDrawWithText:(NSString *)text
                    frame:(CGRect)frame
                attribute:(NSDictionary<NSAttributedStringKey, id> *)attributes {
    NSValue *frameValue = [NSValue valueWithCGRect:frame];
    NSDictionary *dic = @{@"text":text, @"frame":frameValue, @"att":attributes};
    [_texts addObject:dic];
}

- (void)asyncDrawLineWithStart:(CGPoint)start
                           end:(CGPoint)end
                     lineWidth:(CGFloat)width
                         color:(UIColor *)color {
    NSValue *startValue = [NSValue valueWithCGPoint:start];
    NSValue *endValue = [NSValue valueWithCGPoint:end];
    NSNumber *widthValue = [NSNumber numberWithFloat:width];
    NSDictionary *dic = @{@"start":startValue, @"end":endValue, @"width":widthValue, @"color":color};
    [_lines addObject:dic];
}


- (void)startDrawFrame:(CGRect)frame complete:(void(^)(UIImage *))complete {
    
    [SQGCD GCDperformAsynchronous:^{
        
        dispatch_semaphore_wait(__semaphore, DISPATCH_TIME_FOREVER);
        
        //注意,BeginImage和EndImage一定要处于同一个线程才能有效
        UIGraphicsBeginImageContextWithOptions(frame.size, NO, 0);
        
        [self asyncDrawImage];
        
        [self asyncDrawText];
        
        [self asyncDrawLine];
        
        UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
        
        UIGraphicsEndImageContext();
        
        [SQGCD GCDperformMainchronous:^{
            complete(image);
        }];
        
        dispatch_semaphore_signal(__semaphore);
        
    }];
    
}




#pragma mark private:
- (void)asyncDrawImage {
    if (_canceled) {    return; }
    for (NSDictionary *dic in _images) {
        UIImage *image = [dic valueForKey:@"img"];
        NSValue *frameValue = [dic valueForKey:@"frame"];
        CGRect frame = [frameValue CGRectValue];
        [image drawInRect:frame];
    }
}

- (void)asyncDrawText {
    if (_canceled) {    return; }
    for (NSDictionary *dic in _texts) {
        NSString *text = [dic valueForKey:@"text"];
        NSValue *frameValue = [dic valueForKey:@"frame"];
        CGRect frame = [frameValue CGRectValue];
        NSDictionary *att = [dic valueForKey:@"att"];
        [text drawInRect:frame withAttributes:att];
    }
}

- (void)asyncDrawLine {
    if (_canceled) {    return; }
    UIBezierPath *path = [UIBezierPath bezierPath];
    for (NSDictionary *dic in _lines) {
        NSValue *startValue = [dic valueForKey:@"start"];
        CGPoint start = [startValue CGPointValue];
        NSValue *endValue = [dic valueForKey:@"end"];
        CGPoint end = [endValue CGPointValue];
        NSNumber *widthValue = [dic valueForKey:@"width"];
        CGFloat width = [widthValue floatValue];
        UIColor *color = [dic valueForKey:@"color"];

        [path moveToPoint:start];
        [path addLineToPoint:end];
        [color setStroke];
        path.lineWidth = width;
        [path stroke];
    }
}

- (void)dealloc {
    NSLog(@"%@销毁了", self);
}

@end
