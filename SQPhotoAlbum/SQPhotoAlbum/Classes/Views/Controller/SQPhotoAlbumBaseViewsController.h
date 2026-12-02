//
//  SQPhotoAlbumBaseViewsController.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/1.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "SQPhotoAlbumManager.h"

NS_ASSUME_NONNULL_BEGIN

@interface SQPhotoAlbumBaseViewsController : UIViewController

@property (nonatomic,weak) SQPhotoAlbumManager *manager;

- (instancetype)initWithManager:(SQPhotoAlbumManager *)manager;

/** 关闭图片选择器 */
- (void)actionOfCloseWithoutAnimation:(BOOL)animation;
/** 返回到上个页面 */
- (void)actionOfPopWithoutAnimation:(BOOL)animation;

- (void)setLeftBarButtonWithText:(NSString *)text target:(id)target selecter:(SEL)selecter;
- (void)setLeftBarButtonWithImage:(UIImage *)image target:(id)target selecter:(SEL)selecter;
- (void)setLeftBarButtonWithImage:(UIImage *)image edgeInsets:(UIEdgeInsets)insets target:(id)target selecter:(SEL)selecter;

- (void)setRightBarButtonWithText:(NSString *)text target:(id)target selecter:(SEL)selecter;
- (void)setRightBarButtonWithImage:(UIImage *)image target:(id)target selecter:(SEL)selecter;
- (void)setRightBarButtonWithImage:(UIImage *)image edgeInsets:(UIEdgeInsets)insets target:(id)target selecter:(SEL)selecter;


- (UIBarButtonItem *)creatBarButtonItemWithText:(NSString *)text target:(id)target selecter:(SEL)selecter;
- (UIBarButtonItem *)creatBarButtonItemWithImage:(UIImage *)image target:(id)target selecter:(SEL)selecter;
- (UIBarButtonItem *)creatBarButtonItemWithImage:(UIImage *)image edgeInsets:(UIEdgeInsets)insets target:(id)target selecter:(SEL)selecter;

@end

NS_ASSUME_NONNULL_END
