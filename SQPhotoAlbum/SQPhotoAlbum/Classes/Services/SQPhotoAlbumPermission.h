//
//  SQPhotoAlbumPermission.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "SQPhotoAlbumEnumerations.h"

NS_ASSUME_NONNULL_BEGIN





@protocol SQPhotoAlbumPermissionDelegate <NSObject>

- (void)requestPermissionType:(SQPhotoAlbumHardwareType)pertype Success:(BOOL)result;

@end


/** 权限model */
@interface SQPhotoAlbumPermission : NSObject

@property (nonatomic, weak) id<SQPhotoAlbumPermissionDelegate> delegate;

/** 网络请求权限 */

/** 相册权限 */
@property (nonatomic,assign) SQPhotoAlbumPermissionType AlbumAuthStatus;
/** 相机权限 */
@property (nonatomic,assign) SQPhotoAlbumPermissionType CameraAuthStatus;
/** 录音权限 */
@property (nonatomic,assign) SQPhotoAlbumPermissionType RecordAuthStatus;


/** 打开设置页面 */
- (void)openSettingForAlbumPermission;

/** 请求相册权限 */
- (void)requestAlbumPermission;

/** 请求相机权限 */
- (void)requestCameraPermission;

/** 请求录音权限 */
- (void)requestRecordPermission;


@end

NS_ASSUME_NONNULL_END
