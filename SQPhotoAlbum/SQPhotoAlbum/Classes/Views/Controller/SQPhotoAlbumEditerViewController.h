//
//  SQPhotoAlbumEditerViewController.h
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/19.
//  图片编辑

#import <SQPhotoAlbum/SQPhotoAlbum.h>
#import "SQPhotoAlbumBaseViewsController.h"

@protocol SQPhotoAlbumEditerViewControllerDelegate <NSObject>

- (void)delegateOfConfirmWithData:(UIImage *)result;

@end

NS_ASSUME_NONNULL_BEGIN

@interface SQPhotoAlbumEditerViewController : SQPhotoAlbumBaseViewsController
@property (nonatomic, strong) UIImage *image;

@property (nonatomic,weak) id <SQPhotoAlbumEditerViewControllerDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
