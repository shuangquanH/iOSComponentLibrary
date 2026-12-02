//
//  SQPhotoAlbumBaseCaptureView.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/12.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>

#import "SQPhotoAlbumEnumerations.h"

NS_ASSUME_NONNULL_BEGIN


@class SQPhotoAlbumManager;

@interface SQPhotoAlbumBaseCaptureView : UIView


- (instancetype)initWithCaptureType:(SQPhotoAlbumCameraCaptureType)type complete:(void(^)(id))complete;

- (void)startRunning;//开始抓取
- (void)stopRunning;//停止抓取

@end

NS_ASSUME_NONNULL_END
