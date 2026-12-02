//
//  SQAlbumConfigure.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/25.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQAlbumConfigure : NSObject

+ (SQAlbumConfigure *)sharedConfig;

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

//default is r:42 g:47 b:55 a:0.9
@property (nonatomic, strong) UIColor *bottomBarColorWhileCollect;




//default is YES
@property (nonatomic, assign) BOOL isIncludeImage;
//default is YES
@property (nonatomic, assign) BOOL allowTakePicture;

//default is NO
@property (nonatomic, assign) BOOL isIncludeVideo;
//default is NO, it works while isIncludeVideo is yes only!
/** 当需要录像功能时，需要在plist文件中添加：Privacy - Microphone Usage Description */
@property (nonatomic, assign) BOOL allowTakeVideo;
//default is 20s
@property (nonatomic, assign) NSTimeInterval videoMaxRecordTime;

//default is 1, max is 9
@property (nonatomic, assign) NSUInteger maxSelectCount;
//default is YES（是否可以编辑）
@property (nonatomic, assign) BOOL canClip;
//default is 4(图片展示列数)
@property (nonatomic, assign) NSUInteger numberOfLine;
//default is 5(图片展示间隙)
@property (nonatomic, assign) CGFloat lineSpace;

/** 获取图标图片 */
- (UIImage *)iconImageName:(NSString *)imageName;
/// 截取视图转Image
/// @param range 截图区域
- (UIImage *)sqImageByView:(UIView *)view inRect:(CGRect)range;

//全屏尺寸
@property (nonatomic,assign) CGSize screenSize;
/** 是否为刘海屏 */
@property (nonatomic,assign) BOOL isAfterX;
/** tabbar的高度 */
@property (nonatomic,assign) CGFloat tabViewHeight;
/** 是否需要原图 */
@property (nonatomic,assign) BOOL needHighQuality;
@property (nonatomic,assign) CGFloat navigationBarHeight;
@property (nonatomic,assign) CGFloat statusBarHeight;
@property (nonatomic,assign) CGFloat botomStatusHeight;
/** 缩略图图大小200*200 */
@property (nonatomic,assign) CGSize thumbnailSize;
/** 预览图大小 1024*1024*/
@property (nonatomic,assign) CGSize perviewSize;
/** 原图大小 2048*2048**/
@property (nonatomic,assign) CGSize originalSize;

/** 预览页下方缩略图cell的size, 默认:60 * 60 */
@property (nonatomic,assign) CGSize thumbnailCellSize;



@end

NS_ASSUME_NONNULL_END
