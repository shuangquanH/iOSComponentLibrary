//
//  SQPhotoAlbumPermission.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumPermission.h"
#import <Photos/Photos.h>



@implementation SQPhotoAlbumPermission

- (SQPhotoAlbumPermissionType)AlbumAuthStatus {
    PHAuthorizationStatus status = [PHPhotoLibrary authorizationStatus];
    if (status == PHAuthorizationStatusAuthorized) {
        return Correct;
    } else if (status == PHAuthorizationStatusDenied || status == PHAuthorizationStatusRestricted) {
        return NoPass;
    } else {
        return NoRequest;
    }
}

- (void)openSettingForAlbumPermission {
    NSURL *url = [NSURL URLWithString:UIApplicationOpenSettingsURLString];
    if ([[UIApplication sharedApplication] canOpenURL:url]) {
        if (@available(iOS 10.0, *)) {
            [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:^(BOOL success) {}];
        } else {
            [[UIApplication sharedApplication] openURL:url];
        }
    }
}

/** 请求相册权限 */
- (void)requestAlbumPermission {
    [PHPhotoLibrary requestAuthorization:^(PHAuthorizationStatus status) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (self.delegate&&[self.delegate respondsToSelector:@selector(requestPermissionType:Success:)]) {
                if (status == PHAuthorizationStatusAuthorized) {
                    [self.delegate requestPermissionType:Album Success:YES];
                    
                } else {
                    [self.delegate requestPermissionType:Album Success:NO];
                }
            }
        });
    }];
}


- (SQPhotoAlbumPermissionType)CameraAuthStatus {
    AVAuthorizationStatus cameraStatus = [AVCaptureDevice authorizationStatusForMediaType:AVMediaTypeVideo];
    if (cameraStatus == AVAuthorizationStatusAuthorized) {
        return Correct;
    } else if (cameraStatus == AVAuthorizationStatusNotDetermined) {
        return NoRequest;
    } else {
        return NoPass;
    }
}

- (SQPhotoAlbumPermissionType)RecordAuthStatus {
    AVAuthorizationStatus micStatus    = [AVCaptureDevice authorizationStatusForMediaType:AVMediaTypeAudio];
    if (micStatus == AVAuthorizationStatusAuthorized) {
        return Correct;
    } else if (micStatus == AVAuthorizationStatusNotDetermined) {
        return NoRequest;
    } else {
        return NoPass;
    }
}

/** 请求相机权限 */
- (void)requestCameraPermission {
    [AVCaptureDevice requestAccessForMediaType:AVMediaTypeVideo completionHandler:^(BOOL granted) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (self.delegate&&[self.delegate respondsToSelector:@selector(requestPermissionType:Success:)]) {
                [self.delegate requestPermissionType:Camera Success:granted];
            }
        });
    }];
}

/** 请求录音权限 */
- (void)requestRecordPermission {
    [AVCaptureDevice requestAccessForMediaType:AVMediaTypeAudio completionHandler:^(BOOL granted) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (self.delegate&&[self.delegate respondsToSelector:@selector(requestPermissionType:Success:)]) {
                [self.delegate requestPermissionType:Record Success:granted];
            }
        });
    }];
}


- (void)dealloc
{
    NSLog(@"权限管理器已经销毁");
}

@end
