//
//  SQPhotoAlbumPemValView.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumPemValView.h"

@interface SQPhotoAlbumPemValView()
@property (nonatomic,strong) UIButton *imageView;
@property (nonatomic,strong) UIButton *requestBtn;
@end

@implementation SQPhotoAlbumPemValView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self configureRequestButton];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self configureRequestButton];
        self.requestBtn.frame = CGRectMake(0, (frame.size.height-40)/2.0, frame.size.width, 40);
    }
    return self;
}

- (void)setFrame:(CGRect)frame {
    [super setFrame:frame];
    CGFloat imageVeiwW = 60;
    self.imageView.frame = CGRectMake((frame.size.width-imageVeiwW)/2.0, frame.size.height/2.0-imageVeiwW, imageVeiwW, imageVeiwW);
    self.requestBtn.frame = CGRectMake(0, self.imageView.frame.origin.y+imageVeiwW+10, frame.size.width, 40);
}

- (void)configureRequestButton {
    self.backgroundColor = UIColor.whiteColor;
    self.imageView = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.imageView addTarget:self action:@selector(actionOfBtn) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:self.imageView];
    
    
    
    self.requestBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.requestBtn.titleLabel.font = [UIFont systemFontOfSize:16.0];
    [self.requestBtn setTitleColor:UIColor.blueColor forState:UIControlStateNormal];
    [self.requestBtn addTarget:self action:@selector(actionOfBtn) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:self.requestBtn];
}



- (void)setButtonTitle:(NSString *)buttonTitle {
    _buttonTitle = buttonTitle;
    [self.requestBtn setTitle:buttonTitle forState:UIControlStateNormal];
}

- (void)setImage:(UIImage *)image {
    _image = image;
    [self.imageView setImage:image forState:UIControlStateNormal];
}

- (void)actionOfBtn {
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfRequestAction)]) {
        [self.delegate delegateOfRequestAction];
    }
}

- (void)dealloc {
    NSLog(@"权限请求页面已经销毁");
}

@end
