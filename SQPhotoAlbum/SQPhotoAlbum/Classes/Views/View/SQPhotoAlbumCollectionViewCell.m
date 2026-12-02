//
//  SQPhotoAlbumCollectionViewCell.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumCollectionViewCell.h"
#import "SQAlbumConfigure.h"

@interface SQPhotoAlbumCollectionViewCell ()

@property (nonatomic,strong) UIImageView *imgView;

@property (nonatomic,strong) UIButton *selectBtn;

@property (nonatomic,strong) UIImageView *videoIconView;

@end

@implementation SQPhotoAlbumCollectionViewCell


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        _imgView = [[UIImageView alloc] init];
        _imgView.contentMode = UIViewContentModeScaleAspectFill;
        _imgView.clipsToBounds = YES;
        [self.contentView addSubview:_imgView];
        
        _selectBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        _selectBtn.backgroundColor = UIColor.clearColor;
        [_selectBtn addTarget:self action:@selector(actionOfSelected:) forControlEvents:UIControlEventTouchUpInside];
        [self.contentView addSubview:_selectBtn];
        UIImage *icon = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_photo_select"];
        [_selectBtn setImage:icon forState:UIControlStateNormal];
        
        _videoIconView = [[UIImageView alloc] init];
        [self.contentView addSubview:_videoIconView];
        UIImage *videoIcon = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_video_play"];
        _videoIconView.image =videoIcon;
    }
    return self;
}


- (void)actionOfSelected:(UIButton *)sender {
    if (self.delegate) {
        sender.selected = !sender.selected;
        sender.backgroundColor = sender.selected?[SQAlbumConfigure sharedConfig].selectColor:UIColor.clearColor;
        [self.delegate delegateOfSetCellSelected:sender.selected withIndex:self.index];
    }
}

- (void)setIsSelect:(BOOL)isSelect {
    _isSelect = isSelect;
    _selectBtn.selected = isSelect;
    _selectBtn.backgroundColor = isSelect?[SQAlbumConfigure sharedConfig].selectColor:UIColor.clearColor;
}

- (void)setShowVideoIcon:(BOOL)showVideoIcon {
    _showVideoIcon = showVideoIcon;
    _videoIconView.hidden = !showVideoIcon;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    _imgView.frame = self.contentView.bounds;
    
    CGFloat itemSize = 21;
    CGFloat space = [SQAlbumConfigure sharedConfig].lineSpace;
    _selectBtn.layer.cornerRadius = itemSize/2.0;
    _selectBtn.frame = CGRectMake(self.frame.size.width-itemSize-space, space, itemSize, itemSize);
    
    CGFloat videoIconSize = 30;
    _videoIconView.frame = CGRectMake((self.frame.size.width-videoIconSize)/2.0, (self.frame.size.height-videoIconSize)/2.0, videoIconSize, videoIconSize);
    
}

- (void)setImg:(UIImage *)img {
    _imgView.image = img;
}

//- (void)dealloc {
//    NSLog(@"collectionViewCell已经销毁");
//}

@end
