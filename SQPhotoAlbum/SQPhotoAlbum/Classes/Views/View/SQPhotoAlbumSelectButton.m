//
//  SQPhotoAlbumSelectButton.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/1.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumSelectButton.h"
#import "SQAlbumConfigure.h"

@interface SQPhotoAlbumSelectButton ()

@property (nonatomic,weak) id target;
@property (nonatomic,assign) SEL selector;

@end

@implementation SQPhotoAlbumSelectButton

- (instancetype)initWithTitle:(NSString *)title {
    self = [super init];
    if (self) {
        _title = title;
        self.userInteractionEnabled = YES;
        self.backgroundColor = [UIColor clearColor];
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapGesture:)];
        [self addGestureRecognizer:tap];
    }
    return self;
}

- (void)drawRect:(CGRect)rect {
    CGFloat iconSize = 12;
    CGFloat frameH = rect.size.height;
    
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextSetLineWidth(context, 1.0);//外圈线宽度
    CGContextSetStrokeColorWithColor(context, UIColor.whiteColor.CGColor);//外圈线条颜色
    CGContextSetFillColorWithColor(context, [SQAlbumConfigure sharedConfig].selectColor.CGColor);//内部颜色
    //  CGContextRef cg_nullable c   图形上下文
    //  CGFloat x    圆心x坐标
    //  CGFloat y  圆形y坐标
    //  CGFloat radius  圆半径
    //  CGFloat startAngle  起始弧度
    //  CGFloat endAngle  结束弧度
    //  int clockwise  绘制方向，0 顺时针，1 逆时针
    CGContextAddArc(context,iconSize/2.0+1, frameH/2.0, iconSize/2.0, 0, 2 * M_PI, 0);
    
    if (self.selected) {
        CGContextSetFillColorWithColor(context, [SQAlbumConfigure sharedConfig].selectColor.CGColor);//内部颜色
    } else {
        CGContextSetFillColorWithColor(context, UIColor.clearColor.CGColor);//内部颜色
    }
    
    //绘制
    CGContextDrawPath(context, kCGPathFillStroke);
    //字体
    NSDictionary *attributes = @{NSForegroundColorAttributeName:UIColor.whiteColor, NSFontAttributeName:[SQAlbumConfigure sharedConfig].naviItemFont};
    //获得size
    CGSize strSize = [_title sizeWithAttributes:attributes];
    CGFloat marginTop = (rect.size.height - strSize.height)/2;
    //垂直居中要自己计算
    CGRect r = CGRectMake(iconSize+4, rect.origin.y + marginTop,rect.size.width, strSize.height);
    [_title drawInRect:r withAttributes:attributes];
    
}

- (void)addTarget:(id)target selector:(SEL)selector {
    self.target = target;
    self.selector = selector;
    
}

- (void)tapGesture:(UITapGestureRecognizer *)sender {
    SEL selector = self.selector;
    IMP imp = [self.target methodForSelector:selector];
    void (*func)(id, SEL) = (void *)imp;
    func(self.target, selector);
    [self setNeedsDisplay];
}

- (void)setTitle:(NSString *)title {
    _title = title;
    [self setNeedsDisplay];
}
- (void)setSelected:(BOOL)selected {
    _selected = selected;
    [self setNeedsDisplay];
}

- (void)dealloc {
    NSLog(@"SQPhotoAlbumSelectButton已经销毁");
}

@end
