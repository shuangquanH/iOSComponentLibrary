//
//  SQPhotoAlbum.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/25.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbum.h"
#import "SQPhotoAlbumManager.h"
#import "SQAlbumConfigure.h"
#import "SQPhotoAlbumViewsPresenter.h"


@interface SQPhotoAlbum()
@property (nonatomic,strong) SQPhotoAlbumManager *manager;
@end


@implementation SQPhotoAlbum

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.manager = [[SQPhotoAlbumManager alloc] init];
    }
    return self;
}


- (void)presentAlbumViewControllerWithDelegate:(id<SQPhotoAlbumDelegate>)delegate {
    self.manager.albumDelegate = delegate;
    SQPhotoAlbumViewsPresenter *viewPresenter = [[SQPhotoAlbumViewsPresenter alloc] initWihtManager:self.manager];
    [viewPresenter presentAlbumViewController];
}





- (void)setIsIncludeImage:(BOOL)isIncludeImage {
    [SQAlbumConfigure sharedConfig].isIncludeImage = isIncludeImage;
}
- (void)setAllowTakePicture:(BOOL)allowTakePicture {
    [SQAlbumConfigure sharedConfig].allowTakePicture = allowTakePicture;
}
- (void)setIsIncludeVideo:(BOOL)isIncludeVideo {
    [SQAlbumConfigure sharedConfig].isIncludeVideo = isIncludeVideo;
}
- (void)setAllowTakeVideo:(BOOL)allowTakeVideo {
    [SQAlbumConfigure sharedConfig].allowTakeVideo = allowTakeVideo;
}
- (void)setVideoMaxRecordTime:(NSTimeInterval)videoMaxRecordTime {
    [SQAlbumConfigure sharedConfig].videoMaxRecordTime = videoMaxRecordTime;
}
- (void)setMaxSelectCount:(NSUInteger)maxSelectCount {
    [SQAlbumConfigure sharedConfig].maxSelectCount = maxSelectCount;
}
- (void)setCanClip:(BOOL)canClip {
    [SQAlbumConfigure sharedConfig].canClip = canClip;
}
- (void)setNumberOfLine:(NSUInteger)numberOfLine {
    [SQAlbumConfigure sharedConfig].numberOfLine = numberOfLine;
}
- (void)setLineSpace:(CGFloat)lineSpace {
    [SQAlbumConfigure sharedConfig].lineSpace = lineSpace;
}
- (void)setNaviTitleFont:(UIFont *)naviTitleFont {
    [SQAlbumConfigure sharedConfig].naviTitleFont = naviTitleFont;
}
- (void)setNaviItemFont:(UIFont *)naviItemFont {
    [SQAlbumConfigure sharedConfig].naviItemFont = naviItemFont;
}
- (void)setNaviBgColor:(UIColor *)naviBgColor {
    [SQAlbumConfigure sharedConfig].naviBgColor = naviBgColor;
}
- (void)setNaviTitleColor:(UIColor *)naviTitleColor {
    [SQAlbumConfigure sharedConfig].naviTitleColor = naviTitleColor;
}
- (void)setUnEnableTitleColor:(UIColor *)unEnableTitleColor {
    [SQAlbumConfigure sharedConfig].unEnableTitleColor = unEnableTitleColor;
}
- (void)setSelectColor:(UIColor *)selectColor {
    [SQAlbumConfigure sharedConfig].selectColor = selectColor;
}
- (void)setUnSelectColor:(UIColor *)unSelectColor {
    [SQAlbumConfigure sharedConfig].unSelectColor = unSelectColor;
}
- (void)setBottomBarColorWhileCollect:(UIColor *)bottomBarColorWhileCollect {
    [SQAlbumConfigure sharedConfig].bottomBarColorWhileCollect = bottomBarColorWhileCollect;
}


- (void)dealloc {
    NSLog(@"主图片选择器已经销毁");
}




/** 拓展方法 */
/** 根据图片获取压缩后size的base64字符串 */
+ (NSString*)encodeToBase64String:(UIImage*)image withMaxSize:(CGFloat)maxSize {
    NSData *imgData = [self imageCompressToData:image withMaxSize:maxSize];
    NSString *encodedImageStr = [imgData base64EncodedStringWithOptions:NSDataBase64Encoding64CharacterLineLength];
    NSString *imageString = [self clearImageString:encodedImageStr];
    return imageString;
}

/** 压缩图片内存大小 */
+ (NSData *)imageCompressToData:(UIImage *)image withMaxSize:(CGFloat)maxSize {
    CGSize sizeResult;
    if(image.size.width > image.size.height){
        float scale = image.size.width / maxSize;
        int height = image.size.height / scale;
        sizeResult = CGSizeMake(maxSize, height);
    } else {
        float scale = image.size.height/ maxSize;
        int width = image.size.width / scale;
        sizeResult = CGSizeMake(width, maxSize);
    }
    UIImage *resultImage;
    UIGraphicsBeginImageContextWithOptions(sizeResult, NO, 0);
    [image drawInRect:CGRectMake(0, 0, sizeResult.width, sizeResult.height)];
    resultImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    NSData *resultData=UIImageJPEGRepresentation(resultImage, 0.1);
    return resultData;
}

//清除base64串里面多余的空格和换行
+ (NSString *)clearImageString:(NSString *)str {
    NSString *temp = [str stringByReplacingOccurrencesOfString:@" " withString:@""];
    temp = [temp stringByReplacingOccurrencesOfString:@"\r" withString:@""];
    temp = [temp stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    return temp;
}
/** 获取图片在内存中占用的空间大小 */
+ (UInt64) getMemorySizeWithImg:(UIImage*)image{
    UInt64 cgImageBytesPerRow = CGImageGetBytesPerRow(image.CGImage);
    UInt64 cgImageHeight = CGImageGetHeight(image.CGImage);
    UInt64 size  = cgImageHeight * cgImageBytesPerRow;
    NSLog(@"MemorySize:%lu Bytes",(unsigned long)size);
    return size;
}


@end
