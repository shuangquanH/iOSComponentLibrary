//
//  SQPhotoAlbumPreviewCollectionView.h
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/14.
//  图片预览的collectionView

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol SQPhotoAlbumPreviewCollectionViewDelegate <NSObject>

- (void)delegateOfScrolledToIndex:(NSInteger)index;

@end


@class SQPhotoAlbumManager;

@interface SQPhotoAlbumPreviewCollectionView : UICollectionView

- (instancetype)initWithManager:(SQPhotoAlbumManager *)manager;

@property (nonatomic,weak) id <SQPhotoAlbumPreviewCollectionViewDelegate> scrollDelegate;

- (void)scrollToIndex:(NSInteger)index;


@end

NS_ASSUME_NONNULL_END
