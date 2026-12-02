//
//  Header.h
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/1.
//  Copyright © 2021 黄双全. All rights reserved.
//

#ifndef SQPhotoAlbumEnumerations_h
#define SQPhotoAlbumEnumerations_h

@protocol SQPhotoAlbumDelegate <NSObject>

- (void)delegateOfSelectedData:(NSArray *)data;

@end

//权限类型:
typedef enum : NSUInteger {
    Album,
    Camera,
    Record,
} SQPhotoAlbumHardwareType;


typedef enum : NSUInteger {
    NoRequest,//未请求
    NoPass,//请求未通过
    Correct,//有权限
} SQPhotoAlbumPermissionType;


typedef enum : NSUInteger {
    OnlyTakePhoto,//只能拍摄照片
    OnlyTakeVideo,//只能录制视频
    BothCanTake,//都可以
} SQPhotoAlbumCameraCaptureType;


typedef enum : NSUInteger {
    CaptureVideoStart,//开始录制视频
    CaptureVideoStop,//结束录制视频
} SQPhotoAlbumVideoCaptureType;



#endif
