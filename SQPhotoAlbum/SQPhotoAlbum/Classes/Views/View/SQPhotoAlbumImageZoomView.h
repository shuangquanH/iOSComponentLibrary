//
//  SQPhotoAlbumImageZoomView.h
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/16.
///** 可以自由缩放的预览视图 */




#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@class SQPhotoAlbumImageZoomView;

/// 缩放视图代理
@protocol SQPhotoAlbumImageZoomViewDelegate <NSObject>

@optional
/// 开始移动图像位置
- (void)zoomViewDidBeginMoveImage:(SQPhotoAlbumImageZoomView *)zoomView;
/// 结束移动图像
- (void)zoomViewDidEndMoveImage:(SQPhotoAlbumImageZoomView *)zoomView;

@end


@interface SQPhotoAlbumImageZoomView : UIScrollView
@property (nonatomic, strong) UIImage *image;
@property (nonatomic, strong) UIImageView *imageView;
@property (nonatomic, weak) id<SQPhotoAlbumImageZoomViewDelegate> zoomViewDelegate;

@end

NS_ASSUME_NONNULL_END
