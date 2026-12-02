//
//  SQPhotoAlbumThumbnailCollectionView.h
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/14.
//  缩略图

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol SQPhotoAlbumThumbnailCollectionViewDelegate <NSObject>

- (void)delegateOfDidSelectedThumbnailWithIndex:(NSInteger)index;

@end

@class SQPhotoAlbumManager;

@interface SQPhotoAlbumThumbnailCollectionView : UICollectionView

@property (nonatomic,weak) id <SQPhotoAlbumThumbnailCollectionViewDelegate> thumbnailDelegate;

- (instancetype)initWithManager:(SQPhotoAlbumManager *)manager;

/** 当前主图正在显示的index */
@property (nonatomic,assign) NSInteger showIndex;

@end

NS_ASSUME_NONNULL_END
