//
//  SQPhotoAlbumManager.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/25.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumManager.h"

#import "SQAlbumConfigure.h"

#import "SQPhotoAlbumPermission.h"

#import "SQPhotoAlbumSource.h"



@interface SQPhotoAlbumManager() <SQPhotoAlbumPermissionDelegate, SQPhotoAlbumSourceDelegate>


/** 权限相关 */
@property (nonatomic,strong) SQPhotoAlbumPermission *permission;

/** 相册数据相关 */
@property (nonatomic,strong) SQPhotoAlbumSource *albumSource;

@end


@implementation SQPhotoAlbumManager


/** 权限相关 */
- (SQPhotoAlbumPermissionType)getAlbumPermission {
    return self.permission.AlbumAuthStatus;
}
- (SQPhotoAlbumPermissionType)getCameraPermission {
    return self.permission.CameraAuthStatus;
}
- (SQPhotoAlbumPermissionType)getRecordPermission {
    return self.permission.RecordAuthStatus;
}
- (void)requestAlbumPermission {
    [self.permission requestAlbumPermission];
}
- (void)requestCameraPermission {
    [self.permission requestCameraPermission];
}
- (void)requestRecordPermission {
    [self.permission requestRecordPermission];
}
- (void)openSettingForAlbumPermission {
    [self.permission openSettingForAlbumPermission];
}



/** 数据相关 */
- (NSString *)getCurrentAlbumTitle {
    return self.albumSource.currentAlbum?self.albumSource.currentAlbum.albumTitle:@"所有图片";
}
- (NSInteger)getAllAlbumCount {
    return self.albumSource.allAlbums.count;
}
- (void)requestAlbumImageWithSynchronous:(BOOL)synchronous needHighQuality:(BOOL)highQuality index:(NSInteger)index imageSize:(CGSize)size complete:(void(^)(UIImage *_Nullable result))complete {
    SQPhotoAlbumAssetModel *assetModel = self.albumSource.allAlbums[index];
    [self.albumSource requestImageWithSynchronous:synchronous needHighQuality:highQuality PHAsset:assetModel.assets.firstObject imageSize:size complete:^(UIImage * _Nullable result) {
        complete(result);
    }];
}
- (NSString *)getCollectionNameWithIndex:(NSInteger)index {
    SQPhotoAlbumAssetModel *assetModel = self.albumSource.allAlbums[index];
    return assetModel.albumTitle;
}
- (NSInteger)getCollectionImageCountWithIndex:(NSInteger)index {
    SQPhotoAlbumAssetModel *assetModel = self.albumSource.allAlbums[index];
    return assetModel.assets.count;
}
- (void)setCurrentAlbumWithIndex:(NSInteger)index {
    SQPhotoAlbumAssetModel *assetModel = self.albumSource.allAlbums[index];
    self.albumSource.currentAlbum = assetModel;
}
- (NSInteger)getCurrentAlbumPhotoCounts {
    return self.albumSource.currentAlbum.assets.count;
}

- (void)requestCurrentAlbumImageWithSynchronous:(BOOL)synchronous needHighQuality:(BOOL)highQuality index:(NSInteger)index imageSize:(CGSize)size complete:(void(^)(UIImage *_Nullable result))complete {
    [self.albumSource requestImageWithSynchronous:synchronous needHighQuality:highQuality PHAsset:self.albumSource.currentAlbum.assets[index] imageSize:size complete:^(UIImage * _Nullable result) {
        complete(result);
    }];
}
- (void)requestVideoNeedHighQuality:(BOOL)highQuality index:(NSInteger)index complete:(void(^)(NSURL * _Nullable result))complete {
    [self.albumSource requestVideoNeedHighQuality:highQuality PHAsset:self.albumSource.currentAlbum.assets[index] complete:^(AVAsset * _Nullable asset, AVAudioMix * _Nullable audioMix, NSDictionary * _Nullable info) {
        NSURL *url = [asset valueForKey:@"URL"];
        dispatch_async(dispatch_get_main_queue(), ^{
            complete(url);
        });
    }];
}
- (BOOL)getCellImageIsVideoWithIndex:(NSInteger)index {
    return [self.albumSource.currentAlbum.videoIndexArr[index] integerValue];
}
- (BOOL)getCellIsSelectedWithIndex:(NSInteger)index {
    return [self.albumSource getCellIsSelectedWithIndex:index];
}
- (void)setCellSelected:(BOOL)selected withIndex:(NSInteger)index {
    [self.albumSource setCellSelected:selected withIndex:index];
}
- (NSArray *)getSelectedCellIndexArr {
    return self.albumSource.getSelectedCellIndexArr;
}


- (void)savePhotoOrVideoIntoCollection:(id)data complete:(void(^)(BOOL))complete {
    [self.albumSource savePhotoOrVideoIntoCollection:data complete:complete];
}

- (void)confirmSelectedComplete:(void(^)(BOOL))complete {

    NSMutableArray *dataArr = [NSMutableArray array];
    NSArray *indexArr = self.getSelectedCellIndexArr;
    dispatch_semaphore_t sema = dispatch_semaphore_create(0);
    
    [indexArr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        NSInteger index = [obj integerValue];
        if ([self getCellImageIsVideoWithIndex:index]) {
            
            //请求视频
            [self.albumSource requestVideoNeedHighQuality:YES PHAsset:self.albumSource.currentAlbum.assets[index] complete:^(AVAsset * _Nullable asset, AVAudioMix * _Nullable audioMix, NSDictionary * _Nullable info) {
                NSURL *url = [asset valueForKey:@"URL"];
                [dataArr addObject:url];
                dispatch_semaphore_signal(sema);
            }];
            
        } else {
            
            //请求图片
            CGSize imageSize = [SQAlbumConfigure sharedConfig].needHighQuality?[SQAlbumConfigure sharedConfig].originalSize:[SQAlbumConfigure sharedConfig].perviewSize;
            [self requestCurrentAlbumImageWithSynchronous:YES needHighQuality:YES index:[obj integerValue] imageSize:imageSize complete:^(UIImage * _Nullable result) {
                [dataArr addObject:result];
                dispatch_semaphore_signal(sema);
            }];
            
        }
    }];
    
    dispatch_semaphore_wait(sema, DISPATCH_TIME_FOREVER);
    if ([self.albumDelegate respondsToSelector:@selector(delegateOfSelectedData:)]) {
        [self.albumDelegate delegateOfSelectedData:dataArr];
    }
    complete(YES);
}


/** 动画相关 */












#pragma mark delegates:
- (void)requestPermissionType:(SQPhotoAlbumHardwareType)pertype Success:(BOOL)result {
    if (self.delegate && [self.delegate respondsToSelector:@selector(requestPermissionType:Success:)]) {
        [self.delegate requestPermissionType:pertype Success:result];
    }
}
- (void)delegateOfCurrentAlbumChanged {
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfCurrentAlbumChanged)]) {
        [self.delegate delegateOfCurrentAlbumChanged];
    }
}
- (void)delegateOfFullSelectedWithIndex:(NSInteger)index {
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfFullSelectedWithIndex:)]) {
        [self.delegate delegateOfFullSelectedWithIndex:index];
    }
}
- (void)delegateOfSelectedIndexArrChanged {
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfSelectedIndexArrChanged:)]) {
        [self.delegate delegateOfSelectedIndexArrChanged:self.albumSource.getSelectedCellIndexArr];
    }
}



#pragma mark lazyLoad:

- (SQPhotoAlbumPermission *)permission {
    if (!_permission) {
        _permission = [[SQPhotoAlbumPermission alloc] init];
        _permission.delegate = self;
    }
    return _permission;
}

- (SQPhotoAlbumSource *)albumSource {
    if (!_albumSource) {
        _albumSource = [[SQPhotoAlbumSource alloc] init];
        _albumSource.delegate = self;
    }
    return _albumSource;
}

- (void)dealloc {
    NSLog(@"图片选择器manager已经销毁");
}

@end
