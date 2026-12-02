//
//  SQPhotoAlbumSource.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <Photos/Photos.h>

NS_ASSUME_NONNULL_BEGIN

@class SQAlbumConfigure;
/** 相册的model： */
@interface SQPhotoAlbumAssetModel : NSObject
@property (nonatomic,strong) PHAssetCollection *collection;
@property (nonatomic,strong) NSMutableArray<PHAsset *> *assets;
@property (nonatomic,strong) NSMutableArray *videoIndexArr;//[0, 1, 0]0为照片，1为视频
@property (nonatomic,copy)   NSString *albumTitle;
@end







/** 相册修改的回调 */
@protocol SQPhotoAlbumSourceDelegate <NSObject>
/** 默认相册发生了改变 */
- (void)delegateOfCurrentAlbumChanged;
/** 当选择的图片超过规定最大值时取消选择的index */
- (void)delegateOfFullSelectedWithIndex:(NSInteger)index;
/** 已选中图片数组发生改变 */
- (void)delegateOfSelectedIndexArrChanged;
@end


@interface SQPhotoAlbumSource : NSObject

/** 所有相册列表 */
@property (nonatomic,strong) NSMutableArray <SQPhotoAlbumAssetModel *> *allAlbums;

/** 当前相册 */
@property (nonatomic,strong) SQPhotoAlbumAssetModel *currentAlbum;

/** 相册数据的回调 */
@property (nonatomic,weak) id <SQPhotoAlbumSourceDelegate> delegate;



- (PHImageRequestID)requestImageWithSynchronous:(BOOL)synchronous needHighQuality:(BOOL)highQuality PHAsset:(PHAsset *)asset imageSize:(CGSize)size complete:(void(^)(UIImage *_Nullable result))complete;

- (PHImageRequestID)requestVideoNeedHighQuality:(BOOL)highQuality PHAsset:(PHAsset *)asset complete:(void(^)(AVAsset * _Nullable asset, AVAudioMix * _Nullable audioMix, NSDictionary * _Nullable info))complete;

- (BOOL)getCellIsSelectedWithIndex:(NSInteger)index;

- (void)setCellSelected:(BOOL)selected withIndex:(NSInteger)index;

- (NSArray *)getSelectedCellIndexArr;

- (void)savePhotoOrVideoIntoCollection:(id)data complete:(void(^)(BOOL))complete;
- (void)insertNewImageToCurrentAlbum:(PHAsset *)asset;
- (void)insertNewVideoToCurrentAlbum:(PHAsset *)asset;

@end

NS_ASSUME_NONNULL_END
