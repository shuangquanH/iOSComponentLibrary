//
//  SQPhotoAlbumPerViewTab.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/1.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumPerViewTab.h"
#import "SQPhotoAlbumSelectButton.h"
#import "SQAlbumConfigure.h"

@interface SQPhotoAlbumPerViewTab()
@property (nonatomic,strong) UIButton    *perViewBtn;
@property (nonatomic,strong) SQPhotoAlbumSelectButton    *originalBtn;
@property (nonatomic,strong) UIButton    *sendBtn;
@end

@implementation SQPhotoAlbumPerViewTab

- (instancetype)init {
    self = [super init];
    if (self) {
        self.backgroundColor = [SQAlbumConfigure sharedConfig].bottomBarColorWhileCollect;
        
        _perViewBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_perViewBtn setTitle:@"预览" forState:UIControlStateNormal];
        [_perViewBtn setTitleColor:[SQAlbumConfigure sharedConfig].unEnableTitleColor forState:UIControlStateNormal];
        _perViewBtn.titleLabel.font = [SQAlbumConfigure sharedConfig].naviItemFont;
        [_perViewBtn addTarget:self action:@selector(actionOfShowPerViewOrEdit) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_perViewBtn];
        _perViewBtn.userInteractionEnabled = NO;
        

        _originalBtn = [[SQPhotoAlbumSelectButton alloc] initWithTitle:@"原图"];
        [_originalBtn addTarget:self selector:@selector(actionOfGetOriginal)];
        [self addSubview:_originalBtn];
        
        _sendBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        _sendBtn.layer.masksToBounds = YES;
        _sendBtn.layer.cornerRadius = 3;
        [_sendBtn setTitle:@"确定" forState:UIControlStateNormal];
        _sendBtn.backgroundColor = [SQAlbumConfigure sharedConfig].unSelectColor;
        [_sendBtn setTitleColor:[SQAlbumConfigure sharedConfig].unEnableTitleColor forState:UIControlStateNormal];
        _sendBtn.titleLabel.font = [SQAlbumConfigure sharedConfig].naviItemFont;
        [_sendBtn addTarget:self action:@selector(actionOfSend) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_sendBtn];
        _sendBtn.userInteractionEnabled = NO;
        
    }
    return self;
}

- (void)setShowEdit:(BOOL)showEdit {
    _showEdit = showEdit;
    if (showEdit) {
        _perViewBtn.userInteractionEnabled = YES;
        [_perViewBtn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
        [_perViewBtn setTitle:@"编辑" forState:UIControlStateNormal];
    } else {
        _perViewBtn.hidden = YES;
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat itemW = [SQAlbumConfigure sharedConfig].isAfterX?([SQAlbumConfigure sharedConfig].tabViewHeight-34):49;
    
    _perViewBtn.frame = CGRectMake(0, 0, itemW, itemW);
    

    _originalBtn.frame = CGRectMake((self.frame.size.width-itemW)/2.0, 0, itemW, itemW);
    
    CGFloat sendBtnH = 30;
    if (_imgCount>0) {
        CGFloat sendBtnW = 68;
        _sendBtn.frame = CGRectMake(self.frame.size.width-sendBtnW-[SQAlbumConfigure sharedConfig].lineSpace, (itemW-sendBtnH)/2.0, sendBtnW, sendBtnH);
    } else {
        CGFloat sendBtnW = 50;
        _sendBtn.frame = CGRectMake(self.frame.size.width-sendBtnW-[SQAlbumConfigure sharedConfig].lineSpace, (itemW-sendBtnH)/2.0, sendBtnW, sendBtnH);
    }

}

- (void)setImgCount:(NSInteger)imgCount {
    _imgCount = imgCount;
    if (_imgCount>0) {
        _perViewBtn.userInteractionEnabled = YES;
        [_perViewBtn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
        _sendBtn.userInteractionEnabled = YES;
        _sendBtn.backgroundColor = [SQAlbumConfigure sharedConfig].selectColor;
        NSString *title = [NSString stringWithFormat:@"确定(%ld)", imgCount];
        [_sendBtn setTitle:title forState:UIControlStateNormal];
        [_sendBtn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
        
    } else {
        if (_showEdit) return;
        _perViewBtn.userInteractionEnabled = NO;
        [_perViewBtn setTitleColor:[SQAlbumConfigure sharedConfig].unEnableTitleColor forState:UIControlStateNormal];
        _sendBtn.userInteractionEnabled = NO;
        _sendBtn.backgroundColor = [SQAlbumConfigure sharedConfig].unSelectColor;
        [_sendBtn setTitle:@"确定" forState:UIControlStateNormal];
        [_sendBtn setTitleColor:[SQAlbumConfigure sharedConfig].unEnableTitleColor forState:UIControlStateNormal];
    }
    [self layoutSubviews];
}



#pragma mark Actions:
- (void)actionOfShowPerViewOrEdit {
    if (self.delegate) {
        [self.delegate delegateOfShowPerViewOrEdit];
    }
}

- (void)actionOfGetOriginal {
    _originalBtn.selected = !_originalBtn.selected;
    if (self.delegate) {
        [self.delegate delegateOfGetOriginal:_originalBtn.selected];
    }
}

- (void)actionOfSend {
    if (self.delegate) {
        [self.delegate delegateOfConfirmed];
    }
}

- (void)setShowOriginal:(BOOL)showOriginal {
    _originalBtn.selected = showOriginal;
}

- (void)dealloc {
    NSLog(@"SQPhotoAlbumPerViewTab已经销毁");
}
@end
