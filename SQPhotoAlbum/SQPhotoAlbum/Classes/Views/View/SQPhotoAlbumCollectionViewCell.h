//
//  SQPhotoAlbumCollectionViewCell.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@protocol SQPhotoAlbumCollectionViewCellDelegate <NSObject>

- (void)delegateOfSetCellSelected:(BOOL)selected withIndex:(NSInteger)index;

@end


@interface SQPhotoAlbumCollectionViewCell : UICollectionViewCell

@property (nonatomic,weak) id <SQPhotoAlbumCollectionViewCellDelegate> delegate;

@property (nonatomic,assign) NSInteger index;

@property (nonatomic,strong) UIImage *img;

@property (nonatomic,assign) BOOL isSelect;

@property (nonatomic,assign) BOOL showVideoIcon;

@end

NS_ASSUME_NONNULL_END
