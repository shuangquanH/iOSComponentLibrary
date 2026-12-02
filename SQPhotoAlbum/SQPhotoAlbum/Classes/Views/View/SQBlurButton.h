//
//  SQBlurButton.h
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/16.
//  毛玻璃效果按钮

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQBlurButton : UIView

- (instancetype)initWithTarget:(id)target selector:(SEL)selector;

@property (nonatomic,strong) UIImage *image;
@property (nonatomic,copy) NSString *title;
/** 默认为0.5,即图片宽高为整体宽高的一半 */
@property (nonatomic,assign) CGFloat scal;

@end

NS_ASSUME_NONNULL_END
