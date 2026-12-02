//
//  SQPhotoAlbumConfirmViewController.m
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/15.
//

#import "SQPhotoAlbumConfirmViewController.h"
#import "SQAlbumConfigure.h"
#import "SQPhotoAlbumImageZoomView.h"
#import "SQBlurButton.h"
#import "SQPhotoAlbumEditerViewController.h"
#import "SQPhotoAlbumVideoPlayer.h"

@interface SQPhotoAlbumConfirmViewController () <SQPhotoAlbumEditerViewControllerDelegate>

@property (nonatomic,strong) SQPhotoAlbumImageZoomView *zoomView;
@property (nonatomic,strong) SQPhotoAlbumVideoPlayer *videoPlayer;

@property (nonatomic, strong) SQBlurButton *againShotBtn;  // 再拍一次
@property (nonatomic, strong) SQBlurButton *editBtn; //编辑
@property (nonatomic, strong) SQBlurButton *confirmBtn;  //确定按钮

@end

@implementation SQPhotoAlbumConfirmViewController

- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    
    _zoomView.frame = CGRectMake(0, [SQAlbumConfigure sharedConfig].navigationBarHeight, self.view.frame.size.width, self.view.frame.size.height-[SQAlbumConfigure sharedConfig].navigationBarHeight-[SQAlbumConfigure sharedConfig].tabViewHeight);
    
    self.againShotBtn.frame = CGRectMake(60, self.view.frame.size.height-70-[SQAlbumConfigure sharedConfig].botomStatusHeight, 60, 60);
    self.editBtn.frame = CGRectMake((self.view.frame.size.width-60)*0.5, self.againShotBtn.frame.origin.y, 60, 60);
    self.confirmBtn.frame = CGRectMake(self.view.frame.size.width-60-60, self.editBtn.frame.origin.y, 60, 60);
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    [self.view addSubview:self.againShotBtn];
    [self.view addSubview:self.editBtn];
    [self.view addSubview:self.confirmBtn];
    
}

- (void)setImage:(UIImage *)image {
    _image = image;
    self.zoomView.pinchGestureRecognizer.enabled = NO;
    self.zoomView.image = self.image;
    [self.view insertSubview:self.zoomView atIndex:0];
}

- (void)setUrl:(NSURL *)url {
    _url = url;
    self.editBtn.hidden = YES;
    _videoPlayer = [[SQPhotoAlbumVideoPlayer alloc] init];
    [self.view insertSubview:_videoPlayer atIndex:0];
    [_videoPlayer playInContainer:self.view url:url];
}











#pragma mark Getter
- (SQPhotoAlbumImageZoomView *)zoomView {
    if (!_zoomView) {
        _zoomView = [[SQPhotoAlbumImageZoomView alloc] init];
    }
    return _zoomView;
}
- (SQBlurButton *)againShotBtn {//重新拍摄
    if (!_againShotBtn) {
        _againShotBtn = [[SQBlurButton alloc] initWithTarget:self selector:@selector(actionOfAgainShot)];
        _againShotBtn.image = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_cancle"];
        _againShotBtn.layer.cornerRadius = 30;
    }
    return _againShotBtn;
}
- (SQBlurButton *)editBtn {//编辑按钮
    if (!_editBtn) {
        _editBtn = [[SQBlurButton alloc] initWithTarget:self selector:@selector(actionOfEdit)];
        _editBtn.image = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_edit"];
        _editBtn.layer.cornerRadius = 30;
    }
    return _editBtn;
}
- (SQBlurButton *)confirmBtn {//保存按钮
    if (!_confirmBtn) {
        _confirmBtn = [[SQBlurButton alloc] initWithTarget:self selector:@selector(actionOfConfirm)];
        _confirmBtn.image = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_save"];
        _confirmBtn.layer.cornerRadius = 30;
    }
    return _confirmBtn;
}


#pragma mark Events
- (void)actionOfAgainShot {
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfCancle)]) {
        [self.delegate delegateOfCancle];
    }
    [self dismissViewControllerAnimated:NO completion:nil];
}
- (void)actionOfEdit {//跳转到编辑图片视图
    SQPhotoAlbumEditerViewController *next = [[SQPhotoAlbumEditerViewController alloc] initWithManager:self.manager];
    next.delegate = self;
    next.image = self.image;
    next.modalPresentationStyle = UIModalPresentationFullScreen;
    [self presentViewController:next animated:NO completion:nil];
    
}
- (void)actionOfConfirm {
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfConfirmWithData:)]) {
        if (self.image) {
            [self.delegate delegateOfConfirmWithData:self.image];
        } else {
            [self.delegate delegateOfConfirmWithData:self.url];
        }
    }
    [self dismissViewControllerAnimated:NO completion:nil];
}
/** 编辑完成 */
- (void)delegateOfConfirmWithData:(UIImage *)result {
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfConfirmWithData:)]) {
        [self.delegate delegateOfConfirmWithData:result];
    }
}





















@end


/**
 
 
    21天英语训练营笔记:
 
 1.明确目标
 2.找对方向
    ①语言的本质:习惯
    ②养成习惯的方法:1被动(英语环境), 2主动(20%知道+80%练习),
        知道:单个情景习惯性被叫做什么,表达复杂情景的时候习惯用什么顺序连接
        刻意练习:3F,1Focus(专注)2Feedback(反馈)3Fix(纠正)
 3.高效路线
    单词->顺序->听懂->交流
    看清现状,收货信心,达到目标
 4.脚踏实地
 
 
 
    
 
 
 
 
 
 
 
 
 
 */
