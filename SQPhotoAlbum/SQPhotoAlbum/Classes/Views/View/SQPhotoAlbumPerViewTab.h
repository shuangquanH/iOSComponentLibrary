//
//  SQPhotoAlbumPerViewTab.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/1.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol SQPhotoAlbumPerViewTabDelegate <NSObject>

- (void)delegateOfShowPerViewOrEdit;
- (void)delegateOfGetOriginal:(BOOL)getOriginal;
- (void)delegateOfConfirmed;
    
@end

@class SQPhotoAlbumManager;

@interface SQPhotoAlbumPerViewTab : UIView

/** 已经选中图片数量 */
@property (nonatomic,assign) NSInteger imgCount;

/** 是否显示原图 */
@property (nonatomic,assign) BOOL showOriginal;

@property (nonatomic,weak) id <SQPhotoAlbumPerViewTabDelegate> delegate;

/** 显示编辑按钮 */
@property (nonatomic,assign) BOOL showEdit;

@end

NS_ASSUME_NONNULL_END
