//
//  SQPhotoAlbumSelectButton.h
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/1.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQPhotoAlbumSelectButton : UIView

@property (nonatomic,copy)   NSString *title;//可以重新设置title

@property (nonatomic,assign) BOOL selected;

- (instancetype)initWithTitle:(NSString *)title;

- (void)addTarget:(id)target selector:(SEL)selector;


@end

NS_ASSUME_NONNULL_END
