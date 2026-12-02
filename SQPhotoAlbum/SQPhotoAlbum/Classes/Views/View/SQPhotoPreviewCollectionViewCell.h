//
//  SQPhotoPreviewCollectionViewCell.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/6.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN



@interface SQPhotoPreviewCollectionViewCell : UICollectionViewCell
@property (nonatomic,strong) UIImage *image;
@property (nonatomic,strong) UIImage *playImage;
- (void)cleanCell;
@end

NS_ASSUME_NONNULL_END
