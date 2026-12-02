//
//  SQPhotoAlbumStartButton.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/8.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "SQPhotoAlbumEnumerations.h"

NS_ASSUME_NONNULL_BEGIN

@interface SQPhotoAlbumStartButton : UIView

- (instancetype)initWithCaputreType:(SQPhotoAlbumCameraCaptureType)type;

/** 短按调用selecter,   长按结束调用complete */
- (void)addTarget:(id)target selecter:(SEL)selecter complete:(void(^)(SQPhotoAlbumVideoCaptureType))complete;

@end

NS_ASSUME_NONNULL_END
