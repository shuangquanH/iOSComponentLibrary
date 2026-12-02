//
//  SQPhotoAlbumSource.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumSource.h"
#import "SQAlbumConfigure.h"


@implementation SQPhotoAlbumAssetModel

- (NSString *)albumTitle {
    if (!_collection || [_collection.localizedTitle isEqualToString:@"Recents"]) {
        _albumTitle = @"所有图片";
    } else {
        _albumTitle = _collection.localizedTitle;
    }
    return _albumTitle;
}


@end


@interface SQPhotoAlbumSource ()

@property (nonatomic, strong) PHCachingImageManager *cacheManager;
@property (nonatomic,strong) NSMutableArray *cellSelectedIndexArr;

@end

@implementation SQPhotoAlbumSource

- (instancetype)init
{
    self = [super init];
    if (self) {
        _allAlbums = [NSMutableArray array];
        
        _cacheManager = [[PHCachingImageManager alloc] init];
        
        //系统相册
        PHFetchResult<PHAssetCollection *> *smartAlbums = [PHAssetCollection fetchAssetCollectionsWithType:PHAssetCollectionTypeSmartAlbum subtype:PHAssetCollectionSubtypeAlbumRegular options:nil];
        [self enumerateAllAlbumFetchResult:smartAlbums];
        
        //自定义相册
        PHFetchResult<PHAssetCollection *> *albums = [PHAssetCollection fetchAssetCollectionsWithType:PHAssetCollectionTypeAlbum subtype:PHAssetCollectionSubtypeAlbumRegular options:nil];
        [self enumerateAllAlbumFetchResult:albums];
        
    }
    return self;
}

- (void)setCurrentAlbum:(SQPhotoAlbumAssetModel *)currentAlbum {
    if (_currentAlbum != currentAlbum) {
        _currentAlbum = currentAlbum;
        _cellSelectedIndexArr = [NSMutableArray array];
        [self.delegate delegateOfCurrentAlbumChanged];
        [self.delegate delegateOfSelectedIndexArrChanged];
    }
}

- (void)enumerateAllAlbumFetchResult:(PHFetchResult *)fetch {
    
    for (PHAssetCollection *collection in fetch) {
        if (collection.assetCollectionSubtype == 1000000201) continue;
        
        PHFetchResult *fetchResult = [PHAsset fetchAssetsInAssetCollection:collection options:nil];
        if (fetchResult.count == 0 || !fetchResult) continue;
        
        NSMutableArray<PHAsset *> *assets = [NSMutableArray array];
        NSMutableArray *videoIndexArr = [NSMutableArray array];
        [fetchResult enumerateObjectsWithOptions:NSEnumerationReverse usingBlock:^(PHAsset *  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (obj.mediaType == PHAssetMediaTypeImage && [SQAlbumConfigure sharedConfig].isIncludeImage) {
                [assets addObject:obj];
                [videoIndexArr addObject:@(0)];
            }
            if (obj.mediaType == PHAssetMediaTypeVideo && [SQAlbumConfigure sharedConfig].isIncludeVideo) {
                [assets addObject:obj];
                [videoIndexArr addObject:@(1)];
            }
        }];
        
        if (!assets.count) continue;
        
        SQPhotoAlbumAssetModel *assetModel = [SQPhotoAlbumAssetModel new];
        assetModel.collection = collection;
        assetModel.assets = assets;
        assetModel.videoIndexArr = videoIndexArr;
        [self.allAlbums addObject:assetModel];
        if ([collection.localizedTitle isEqualToString:@"Recents"]||
            [collection.localizedTitle isEqualToString:@"最近项目"]) {
            self.currentAlbum = assetModel;
        }
    }
    
}

- (PHImageRequestID)requestImageWithSynchronous:(BOOL)synchronous needHighQuality:(BOOL)highQuality PHAsset:(PHAsset *)asset imageSize:(CGSize)size complete:(void(^)(UIImage *_Nullable result))complete {
    PHImageRequestOptions *imageOptions = [PHImageRequestOptions new];
    imageOptions.synchronous = synchronous;
    imageOptions.networkAccessAllowed = YES;
    if (highQuality) {
        imageOptions.deliveryMode = PHImageRequestOptionsDeliveryModeHighQualityFormat;
        imageOptions.resizeMode = PHImageRequestOptionsResizeModeFast;
    } else {
        imageOptions.deliveryMode = PHImageRequestOptionsDeliveryModeFastFormat;
        imageOptions.resizeMode = PHImageRequestOptionsResizeModeFast;
    }

    return [_cacheManager requestImageForAsset:asset targetSize:size contentMode:PHImageContentModeAspectFill options:imageOptions resultHandler:^(UIImage * _Nullable result, NSDictionary * _Nullable info) {
        complete(result);
    }];
    
}


- (PHImageRequestID)requestVideoNeedHighQuality:(BOOL)highQuality PHAsset:(PHAsset *)asset complete:(void(^)(AVAsset * _Nullable asset, AVAudioMix * _Nullable audioMix, NSDictionary * _Nullable info))complete {
    
    PHVideoRequestOptions *videoOpthios = [PHVideoRequestOptions new];
    videoOpthios.networkAccessAllowed = YES;
    if (highQuality) {
        videoOpthios.deliveryMode = PHVideoRequestOptionsDeliveryModeHighQualityFormat;
    } else {
        videoOpthios.deliveryMode = PHVideoRequestOptionsDeliveryModeMediumQualityFormat;
    }
    return [_cacheManager requestAVAssetForVideo:asset options:videoOpthios resultHandler:^(AVAsset * _Nullable asset, AVAudioMix * _Nullable audioMix, NSDictionary * _Nullable info) {
        complete(asset, audioMix, info);
    }];
}


- (BOOL)getCellIsSelectedWithIndex:(NSInteger)index {
    if (_cellSelectedIndexArr.count<1) {
        return NO;
    } else {
        return [_cellSelectedIndexArr containsObject:@(index)];
    }
}

- (void)setCellSelected:(BOOL)selected withIndex:(NSInteger)index {
    if (!selected) {
        [_cellSelectedIndexArr removeObject:@(index)];
        [self.delegate delegateOfSelectedIndexArrChanged];
        return;
    }
    [_cellSelectedIndexArr addObject:@(index)];
    if (_cellSelectedIndexArr.count>[SQAlbumConfigure sharedConfig].maxSelectCount) {
        if (self.delegate) {
            NSInteger tempindex = [_cellSelectedIndexArr.firstObject integerValue];
            [_cellSelectedIndexArr removeObjectAtIndex:0];
            [self.delegate delegateOfFullSelectedWithIndex:tempindex];
        }
    }
    [self.delegate delegateOfSelectedIndexArrChanged];
}

- (void)savePhotoOrVideoIntoCollection:(id)data complete:(void(^)(BOOL))complete {
    
    if (!data) return;
    BOOL isAddImage = [data isKindOfClass:[UIImage class]];
    __block NSString *assetId = nil;
    
    [[PHPhotoLibrary sharedPhotoLibrary] performChanges:^{
        assetId = isAddImage?[PHAssetCreationRequest creationRequestForAssetFromImage:data].placeholderForCreatedAsset.localIdentifier:[PHAssetCreationRequest creationRequestForAssetFromVideoAtFileURL:data].placeholderForCreatedAsset.localIdentifier;
        
    } completionHandler:^(BOOL success, NSError * _Nullable error) {
        
        if (!success)   return;
        NSLog(@"保存相片或视频成功!");
        
        dispatch_async(dispatch_get_main_queue(), ^{
            PHAsset *asset = [PHAsset fetchAssetsWithLocalIdentifiers:@[assetId] options:nil].firstObject;
            if (isAddImage) {
                [self insertNewImageToCurrentAlbum:asset];
            } else {
                [self insertNewVideoToCurrentAlbum:asset];
            }
            [self reloadCellSelectedIndexArrWhenAddNewAsset];
            if (complete) {
                complete(success);
            }
            
        });
        
    }];
}

- (void)reloadCellSelectedIndexArrWhenAddNewAsset {
    NSMutableArray *tempArr = [NSMutableArray array];
    for (NSNumber *number in _cellSelectedIndexArr) {
        NSInteger index = [number integerValue];
        index = index + 1;
        [tempArr addObject:@(index)];
    }
    _cellSelectedIndexArr = tempArr;
    [self setCellSelected:YES withIndex:0];
}


- (void)insertNewImageToCurrentAlbum:(PHAsset *)asset {
    [self.currentAlbum.assets insertObject:asset atIndex:0];
    [self.currentAlbum.videoIndexArr insertObject:@(0) atIndex:0];
}
- (void)insertNewVideoToCurrentAlbum:(PHAsset *)asset {
    [self.currentAlbum.assets insertObject:asset atIndex:0];
    [self.currentAlbum.videoIndexArr insertObject:@(1) atIndex:0];
}


- (NSArray *)getSelectedCellIndexArr {
    return [_cellSelectedIndexArr copy];
}

- (void)dealloc {
    NSLog(@"SQPhotoAlbumSource已经销毁");
}

@end
