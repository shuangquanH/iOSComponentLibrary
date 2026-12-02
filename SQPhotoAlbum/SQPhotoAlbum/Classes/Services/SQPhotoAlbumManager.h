//
//  SQPhotoAlbumManager.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/25.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "SQPhotoAlbumEnumerations.h"

NS_ASSUME_NONNULL_BEGIN

@protocol SQPhotoAlbumManagerDelegate <NSObject>

@optional

/** 获取权限是否成功 */
- (void)requestPermissionType:(SQPhotoAlbumHardwareType)pertype Success:(BOOL)result;

/** 默认相册发生改变 */
- (void)delegateOfCurrentAlbumChanged;
/** 图片选择达到上限取消选择的index */
- (void)delegateOfFullSelectedWithIndex:(NSInteger)index;
/** 已经选中图片数组改变 */
- (void)delegateOfSelectedIndexArrChanged:(NSArray *)arr;

@end




@interface SQPhotoAlbumManager : NSObject

/** 回调代理 */
@property (nonatomic,weak) id <SQPhotoAlbumManagerDelegate> delegate;
/** 完成代理 */
@property (nonatomic,weak) id <SQPhotoAlbumDelegate> albumDelegate;






/** 获取相册权限 */
- (SQPhotoAlbumPermissionType)getAlbumPermission;
- (SQPhotoAlbumPermissionType)getCameraPermission;
- (SQPhotoAlbumPermissionType)getRecordPermission;

/** 请求相册权限 */
- (void)requestAlbumPermission;
- (void)requestCameraPermission;
- (void)requestRecordPermission;

/** 打开设置页面 */
- (void)openSettingForAlbumPermission;



/** 获取当前相册名称 */
- (NSString *)getCurrentAlbumTitle;

/** 获取所有相册数量 */
- (NSInteger)getAllAlbumCount;

/** 根据index获取相册缩略图 */
- (void)requestAlbumImageWithSynchronous:(BOOL)synchronous needHighQuality:(BOOL)highQuality index:(NSInteger)index imageSize:(CGSize)size complete:(void(^)(UIImage *_Nullable result))complete;

/** 根据index获取相册名称 */
- (NSString *)getCollectionNameWithIndex:(NSInteger)index;

/** 根据index获取相册照片数量 */
- (NSInteger)getCollectionImageCountWithIndex:(NSInteger)index;

/** 根据index设置默认相册 */
- (void)setCurrentAlbumWithIndex:(NSInteger)index;

/** 获取默认相册图片数量 */
- (NSInteger)getCurrentAlbumPhotoCounts;

/** 根据index获取默认相册图片 */
- (void)requestCurrentAlbumImageWithSynchronous:(BOOL)synchronous needHighQuality:(BOOL)highQuality index:(NSInteger)index imageSize:(CGSize)size complete:(void(^)(UIImage *_Nullable result))complete;

/** 根据index获取默认相册视频 */
- (void)requestVideoNeedHighQuality:(BOOL)highQuality index:(NSInteger)index complete:(void(^)(NSURL * _Nullable result))complete;

/** 根据index获取默认相册图片是否为video类型 */
- (BOOL)getCellImageIsVideoWithIndex:(NSInteger)index;

/** 根据index判断cell是否已经选中 */
- (BOOL)getCellIsSelectedWithIndex:(NSInteger)index;

/** 设置cell已经是否选中 */
- (void)setCellSelected:(BOOL)selected withIndex:(NSInteger)index;

/** 返回已经选中图片的index数组 */
- (NSArray *)getSelectedCellIndexArr;

/** 向相册存储照片或者视频 */
- (void)savePhotoOrVideoIntoCollection:(id)data complete:(void(^)(BOOL))complete;

/** 选择完成提交图片或者视频 */
- (void)confirmSelectedComplete:(void(^)(BOOL))complete;


@end



NS_ASSUME_NONNULL_END
