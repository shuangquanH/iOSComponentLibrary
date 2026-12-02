//
//  SQPhotoAlbumCollectionView.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//  图片列表

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol SQPhotoAlbumCollectionViewDelegate <NSObject>

- (void)delegateOfSelectedIndex:(NSInteger)index;

@end

@class SQPhotoAlbumManager;

@interface SQPhotoAlbumCollectionView : UICollectionView

@property (nonatomic,weak) id <SQPhotoAlbumCollectionViewDelegate> albumCollectionDelegate;

- (instancetype)initWithManager:(SQPhotoAlbumManager *)manager;


- (void)reloadCellWithIndex:(NSInteger)index;

@end

NS_ASSUME_NONNULL_END
