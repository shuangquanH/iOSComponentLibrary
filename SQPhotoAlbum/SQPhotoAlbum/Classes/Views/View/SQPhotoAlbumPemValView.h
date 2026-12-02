//
//  SQPhotoAlbumPemValView.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@protocol SQPhotoAlbumPemValViewDelegate <NSObject>

- (void)delegateOfRequestAction;

@end

/** 开启权限页面 */
@interface SQPhotoAlbumPemValView : UIView

@property (nonatomic,weak)id <SQPhotoAlbumPemValViewDelegate> delegate;

@property (nonatomic,copy) UIImage *image;
@property (nonatomic,copy) NSString *buttonTitle;

@end

NS_ASSUME_NONNULL_END
