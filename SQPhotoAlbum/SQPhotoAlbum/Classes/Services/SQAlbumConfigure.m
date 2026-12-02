//
//  SQAlbumselfure.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/25.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQAlbumConfigure.h"

@implementation SQAlbumConfigure
+ (SQAlbumConfigure *)sharedConfig {
    static dispatch_once_t onceToken;
    static SQAlbumConfigure *config;
    dispatch_once(&onceToken, ^{
        config = [[SQAlbumConfigure alloc] init];
    });
    return config;
}


- (instancetype)init
{
    self = [super init];
    if (self) {
        [self resetConfig];
    }
    return self;
}

- (void)resetConfig {
    self.naviTitleFont = [UIFont systemFontOfSize:20];
    self.naviItemFont  = [UIFont systemFontOfSize:16];
    self.naviBgColor = [UIColor colorWithRed:42 / 255.0 green:42 / 255.0 blue:42 / 255.0 alpha:0.8];
    self.naviTitleColor = [UIColor whiteColor];
    self.isIncludeImage = YES;
    self.isIncludeVideo = NO;
    self.maxSelectCount = 6;
    self.canClip = YES;
    self.numberOfLine = 4;
    self.lineSpace = 5;
    self.allowTakePicture = YES;
    self.allowTakeVideo = NO;
    self.selectColor = [UIColor colorWithRed:39 / 255.0 green:170 / 255.0 blue:45 / 255.0 alpha:1.0];
    self.bottomBarColorWhileCollect = [UIColor colorWithRed:42 / 255.0 green:47 / 255.0 blue:55 / 255.0 alpha:1];
    self.unSelectColor = [UIColor colorWithRed:27 / 255.0 green:81 / 255.0 blue:28 / 255.0 alpha:1.0];
    self.unEnableTitleColor = [UIColor colorWithWhite:0.7 alpha:0.7];
    self.videoMaxRecordTime = 20;
    
    if (@available(iOS 11.0, *)) {
        if ([UIApplication sharedApplication].keyWindow.safeAreaInsets.bottom > 0) {//iphoneX横屏
            self.isAfterX = YES;
        } else {
            self.isAfterX = NO;
        }
    } else {
        self.isAfterX = NO;
    }
    self.tabViewHeight = self.isAfterX?83:49;
    self.statusBarHeight = self.isAfterX?44:20;
    self.botomStatusHeight = self.isAfterX?34:0;
    self.navigationBarHeight = self.isAfterX?88:64;
    self.screenSize = [UIApplication sharedApplication].keyWindow.frame.size;
    self.needHighQuality = NO;
    self.thumbnailSize = CGSizeMake(200, 200);
    self.perviewSize = CGSizeMake(1024, 1024);
    self.originalSize = CGSizeMake(2048, 2048);
    self.thumbnailCellSize = CGSizeMake(60, 60);
}





- (UIImage *)iconImageName:(NSString *)imageName {
    CGFloat scale = [UIScreen mainScreen].scale;
    NSBundle *targetBundle = [NSBundle bundleForClass:[self class]];
    NSString *bundlePath = [targetBundle pathForResource:@"SQPhotoAlbum" ofType:@"bundle"];
    NSBundle *bundle = [NSBundle bundleWithPath:bundlePath];
    NSString *path;
    if (ABS(scale - 3) <= 0.001) {
        path = [bundle pathForResource:[NSString stringWithFormat:@"%@@3x", imageName] ofType:@"png"];
    } else {
        path = [bundle pathForResource:[NSString stringWithFormat:@"%@@2x", imageName] ofType:@"png"];
    }
    return [UIImage imageWithContentsOfFile:path];
}
- (UIImage *)sqImageByView:(UIView *)view inRect:(CGRect)range {
    CGRect rect = view.bounds;
    /** 参数取整，否则可能会出现1像素偏差 */
    /** 有小数部分才调整差值 */
#define lfme_export_fixDecimal(d) ((fmod(d, (int)d)) > 0.59f ? ((int)(d+0.5)*1.f) : (((fmod(d, (int)d)) < 0.59f && (fmod(d, (int)d)) > 0.1f) ? ((int)(d)*1.f+0.5f) : (int)(d)*1.f))
    rect.origin.x = lfme_export_fixDecimal(rect.origin.x);
    rect.origin.y = lfme_export_fixDecimal(rect.origin.y);
    rect.size.width = lfme_export_fixDecimal(rect.size.width);
    rect.size.height = lfme_export_fixDecimal(rect.size.height);
#undef lfme_export_fixDecimal
    CGSize size = rect.size;
    //1.开启上下文
    UIGraphicsBeginImageContextWithOptions(size, NO, [UIScreen mainScreen].scale);
    CGContextRef context = UIGraphicsGetCurrentContext();
    //2.绘制图层
    [view.layer renderInContext:context];
    //3.从上下文中获取新图片
    UIImage *fullScreenImage = UIGraphicsGetImageFromCurrentImageContext();
    //4.关闭图形上下文
    UIGraphicsEndImageContext();
    if (CGRectEqualToRect(rect, range)) {
        return fullScreenImage;
    }
    //上面我们获得了一个全屏的截图，下边的方法是对这个图片进行裁剪。
    CGImageRef imageRef = fullScreenImage.CGImage;
    //注意：这里的宽/高 CGImageGetWidth(imageRef) 是图片的像素宽/高，所以计算截图区域时需要按比例来 * [UIScreen mainScreen].scale；
    range = CGRectMake(range.origin.x*[UIScreen mainScreen].scale, range.origin.y*[UIScreen mainScreen].scale, range.size.width*[UIScreen mainScreen].scale, range.size.height*[UIScreen mainScreen].scale);
    CGImageRef imageRefRect = CGImageCreateWithImageInRect(imageRef, range);
    UIImage *image =[[UIImage alloc] initWithCGImage:imageRefRect];
    CGImageRelease(imageRefRect);
    return image;
}




/** 只有开启相册包含video才能拍摄视频 */
- (BOOL)allowTakeVideo {
    return !_isIncludeVideo?NO:_allowTakeVideo;
}
/** 最大选择数量不能超过9 */
- (void)setMaxSelectCount:(NSUInteger)maxSelectCount {
    if (maxSelectCount<1) return;
    _maxSelectCount = maxSelectCount>9?9:maxSelectCount;
}

- (void)setNumberOfLine:(NSUInteger)numberOfLine {
    if (numberOfLine<1) return;
    _numberOfLine = numberOfLine;
}

- (void)setLineSpace:(CGFloat)lineSpace {
    if (lineSpace < 0) return;
    _lineSpace = lineSpace;
}

@end
