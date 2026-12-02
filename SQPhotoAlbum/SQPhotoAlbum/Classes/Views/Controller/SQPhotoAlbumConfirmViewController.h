//
//  SQPhotoAlbumConfirmViewController.h
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/15.
//  图片或者视频确认

#import "SQPhotoAlbumBaseViewsController.h"
#import "SQPhotoAlbumEnumerations.h"

@protocol SQPhotoAlbumConfirmViewControllerDelegate <NSObject>

- (void)delegateOfCancle;
- (void)delegateOfConfirmWithData:(id _Nullable )result;//可能为图片也可能为视频url

@end

NS_ASSUME_NONNULL_BEGIN

@interface SQPhotoAlbumConfirmViewController : SQPhotoAlbumBaseViewsController
@property (nonatomic,strong) NSURL *url;
@property (nonatomic,strong) UIImage *image;
@property (nonatomic,weak) id <SQPhotoAlbumConfirmViewControllerDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
