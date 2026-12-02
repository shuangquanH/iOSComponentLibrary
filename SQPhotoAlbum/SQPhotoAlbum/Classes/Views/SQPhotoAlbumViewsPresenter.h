//
//  SQPhotoAlbumViewsPresenter.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/25.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class SQPhotoAlbumManager;

@interface SQPhotoAlbumViewsPresenter : NSObject

- (instancetype)initWihtManager:(SQPhotoAlbumManager *)manager;

- (void)presentAlbumViewController;

@end

NS_ASSUME_NONNULL_END
