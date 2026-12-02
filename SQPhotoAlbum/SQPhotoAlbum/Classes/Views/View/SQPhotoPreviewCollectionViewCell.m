//
//  SQPhotoPreviewCollectionViewCell.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/6.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoPreviewCollectionViewCell.h"
#import "SQPhotoAlbumImageZoomView.h"


@interface SQPhotoPreviewCollectionViewCell ()

@property (nonatomic,strong) UIImageView *playButton;

@property (nonatomic,strong) SQPhotoAlbumImageZoomView *zoomView;

@end

@implementation SQPhotoPreviewCollectionViewCell

- (void)layoutSubviews {
    [super layoutSubviews];
    _zoomView.frame = self.contentView.bounds;
    _playButton.frame = CGRectMake(0, 0, 44, 44);
    _playButton.center = CGPointMake(self.contentView.frame.size.width/2.0, self.contentView.frame.size.height/2.0);
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {

        _zoomView = [[SQPhotoAlbumImageZoomView alloc] init];
        [self.contentView addSubview:_zoomView];
        
        _playButton = [[UIImageView alloc] init];
        _playButton.contentMode = UIViewContentModeScaleAspectFit;
        _playButton.hidden = YES;
        [self.contentView addSubview:_playButton];
        
    }
    return self;
}

- (void)setImage:(UIImage *)image {
    _image = image;
    _zoomView.image = image;
    
}
- (void)setPlayImage:(UIImage *)playImage {
    _playImage = playImage;
    _playButton.hidden = playImage?NO:YES;
    _zoomView.userInteractionEnabled = playImage?NO:YES;
    _playButton.image = playImage;
}

- (void)cleanCell {
    [_zoomView setZoomScale:1.0 animated:YES];
}




- (void)dealloc {
    NSLog(@"预览cell已经销毁");
}



@end
