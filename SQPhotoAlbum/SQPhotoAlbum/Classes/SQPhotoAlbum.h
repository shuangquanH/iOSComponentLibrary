//
//  SQPhotoAlbum.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/25.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "SQPhotoAlbumEnumerations.h"

NS_ASSUME_NONNULL_BEGIN

@interface SQPhotoAlbum : NSObject


/** 可以直接调用该方法进行跳转到图片选择器 */
- (void)presentAlbumViewControllerWithDelegate:(id<SQPhotoAlbumDelegate>)delegate;



/** 【以下配置需要在跳转之前进行设置】*/

/** 选择图片需要在plist文件中添加权限：【Privacy - Photo Library Usage Description】 default is YES*/
@property (nonatomic, assign) BOOL isIncludeImage;

/** 拍摄照片需要在plist文件中添加权限：【Privacy - Camera Usage Description】 default is YES*/
@property (nonatomic, assign) BOOL allowTakePicture;

//default is NO
@property (nonatomic, assign) BOOL isIncludeVideo;

/** 录制videos需要在plist文件中添加录音权限：【Privacy - Microphone Usage Description】 */
//default is NO, it works while isIncludeVideo is yes only!
@property (nonatomic, assign) BOOL allowTakeVideo;

//default is 20s
@property (nonatomic, assign) NSTimeInterval videoMaxRecordTime;

//default is 6, max is 9
@property (nonatomic, assign) NSUInteger maxSelectCount;

//default is NO（是否可以编辑）
@property (nonatomic, assign) BOOL canClip;

//default is 4(图片展示列数)
@property (nonatomic, assign) NSUInteger numberOfLine;

//default is 5(图片展示间隙)
@property (nonatomic, assign) CGFloat lineSpace;

//default is 20
@property (nonatomic, strong) UIFont  *naviTitleFont;
//default is 14
@property (nonatomic, strong) UIFont  *naviItemFont;
//default is r:42 g:42 b:42 a:0.8
@property (nonatomic, strong) UIColor *naviBgColor;
//default is white
@property (nonatomic, strong) UIColor *naviTitleColor;
//default is [UIColor colorWithWhite:0.7 alpha:0.7]
@property (nonatomic, strong) UIColor *unEnableTitleColor;
//default is r:39 g:170 b:45 a:1.0
@property (nonatomic, strong) UIColor *selectColor;
//default is r:27 g:81 b:28 a:1.0
@property (nonatomic, strong) UIColor *unSelectColor;
//default is r:42 g:47 b:55 a:1.0
@property (nonatomic, strong) UIColor *bottomBarColorWhileCollect;



/** 拓展方法 */

/** 根据图片获取压缩后size的base64字符串 */
+ (NSString*)encodeToBase64String:(UIImage*)image withMaxSize:(CGFloat)maxSize;
/** 压缩图片大小 */
+ (NSData *)imageCompressToData:(UIImage *)image withMaxSize:(CGFloat)maxSize;
/** 获取图片在内存中占用的空间大小 */
+ (UInt64) getMemorySizeWithImg:(UIImage*)image;

@end

NS_ASSUME_NONNULL_END
