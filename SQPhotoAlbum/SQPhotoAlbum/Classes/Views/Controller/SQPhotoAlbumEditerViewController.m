//
//  SQPhotoAlbumEditerViewController.m
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/19.
//

#import "SQPhotoAlbumEditerViewController.h"
#import "SQPhotoAlbumImageZoomView.h"
#import "SQPhotoAlbumGridView.h"
#import "SQAlbumConfigure.h"

@interface SQPhotoAlbumEditerViewController () <SQPhotoAlbumImageZoomViewDelegate, SQPhotoAlbumGridViewDelegate>

@property (nonatomic,strong) SQPhotoAlbumImageZoomView *zoomView;
@property (nonatomic,strong) SQPhotoAlbumGridView *gridView;
/// 原始位置区域
@property (nonatomic, assign) CGRect originalRect;
/// 最大裁剪区域
@property (nonatomic, assign) CGRect maxGridRect;
/// 当前旋转角度
@property (nonatomic, assign) NSInteger rotateAngle;
/// 图像方向
@property (nonatomic, assign) UIImageOrientation imageOrientation;

@property (nonatomic, strong) UIButton *cancleClipBtn; //取消操作
@property (nonatomic, strong) UIButton *recoveryBtn; //还原
@property (nonatomic, strong) UIButton *doneClipBtn;  //保存操作

@end

@implementation SQPhotoAlbumEditerViewController

- (BOOL)prefersStatusBarHidden {
    return YES;
    
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.zoomView.image = self.image;
    CGFloat maxW = self.view.frame.size.width - [SQAlbumConfigure sharedConfig].lineSpace * 2;
    CGFloat maxH = self.view.frame.size.height - [SQAlbumConfigure sharedConfig].navigationBarHeight - [SQAlbumConfigure sharedConfig].tabViewHeight;
    self.maxGridRect = CGRectMake([SQAlbumConfigure sharedConfig].lineSpace, [SQAlbumConfigure sharedConfig].navigationBarHeight, maxW, maxH);
    CGSize newSize = CGSizeMake(maxW, maxW*self.image.size.height/self.image.size.width);
    
    if (newSize.height > self.maxGridRect.size.height) {
        
        newSize = CGSizeMake(self.maxGridRect.size.height*self.image.size.width/self.image.size.height, self.maxGridRect.size.height);
        self.zoomView.frame = CGRectMake((self.view.frame.size.width-newSize.width)*0.5, [SQAlbumConfigure sharedConfig].navigationBarHeight, newSize.width, newSize.height);
    }else {
        self.zoomView.frame = CGRectMake([SQAlbumConfigure sharedConfig].lineSpace, (self.view.frame.size.height-newSize.height)*0.5, newSize.width, newSize.height);
    }
    
    [self.view addSubview:self.zoomView];
    self.originalRect = self.zoomView.frame;
    self.gridView.gridRect = self.zoomView.frame;
    self.gridView.maxGridRect = self.maxGridRect;
    [self.view addSubview:self.gridView];
    [self.view addSubview:self.cancleClipBtn];
    [self.view addSubview:self.recoveryBtn];
    [self.view addSubview:self.doneClipBtn];
}


#pragma mark - Getter
- (SQPhotoAlbumImageZoomView *)zoomView {
    if (!_zoomView) {
        _zoomView = [[SQPhotoAlbumImageZoomView alloc] init];
        _zoomView.zoomViewDelegate = self;
    }
    return _zoomView;
}
- (SQPhotoAlbumGridView *)gridView {
    if (!_gridView) {
        _gridView = [[SQPhotoAlbumGridView alloc] initWithFrame:self.view.bounds];
        _gridView.delegate = self;
    }
    return _gridView;
}

- (UIButton *)cancleClipBtn {
    if (_cancleClipBtn == nil) {
        _cancleClipBtn = [[UIButton alloc] initWithFrame:CGRectMake(30, self.view.frame.size.height - 30 - 20, 40, 30)];
        [_cancleClipBtn setTitle:@"取消" forState:UIControlStateNormal];
        _cancleClipBtn.titleLabel.font = [SQAlbumConfigure sharedConfig].naviItemFont;
        [_cancleClipBtn addTarget:self action:@selector(cancleClipClicked:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _cancleClipBtn;
}
- (UIButton *)recoveryBtn {
    if (_recoveryBtn == nil) {
        _recoveryBtn = [[UIButton alloc] initWithFrame:CGRectMake(0, 0, 40, 30)];
        _recoveryBtn.center = CGPointMake(self.view.frame.size.width/2.0, self.cancleClipBtn.center.y);
        [_recoveryBtn setTitle:@"还原" forState:UIControlStateNormal];
        [_recoveryBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _recoveryBtn.titleLabel.font = [SQAlbumConfigure sharedConfig].naviItemFont;
        [_recoveryBtn addTarget:self action:@selector(recoveryClicked:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _recoveryBtn;
}
- (UIButton *)doneClipBtn {
    if (_doneClipBtn == nil) {
        _doneClipBtn = [[UIButton alloc] initWithFrame:CGRectMake(self.view.frame.size.width - 30 - 40, self.view.frame.size.height - 30 - 20, 40, 30)];
        [_doneClipBtn setTitle:@"确定" forState:UIControlStateNormal];
        _doneClipBtn.titleLabel.font = [SQAlbumConfigure sharedConfig].naviItemFont;
        [_doneClipBtn addTarget:self action:@selector(doneClipClicked:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _doneClipBtn;
}

#pragma mark - HelpMethods
//重置最小缩放系数  只要改变了zoomView大小就重置
- (void)resetMinimumZoomScale {
    CGRect rotateoriginalRect = CGRectApplyAffineTransform(self.originalRect, self.zoomView.transform);
    if (CGSizeEqualToSize(rotateoriginalRect.size, CGSizeZero)) {
        /** size为0时候不能继续，否则minimumZoomScale=+Inf，会无法缩放 */
        return;
    }
    //设置最小缩放系数
    CGFloat zoomScale = MAX(CGRectGetWidth(self.zoomView.frame) / CGRectGetWidth(rotateoriginalRect), CGRectGetHeight(self.zoomView.frame) / CGRectGetHeight(rotateoriginalRect));
    self.zoomView.minimumZoomScale = zoomScale;
}
//获取网格区域在图片上的相对位置
- (CGRect)rectOfGridOnImageByGridRect:(CGRect)cropRect {
    CGRect rect = [self.view convertRect:cropRect toView:self.zoomView.imageView];
    return rect;
}


#pragma mark - EventsHandle
- (void)cancleClipClicked:(id)sender {
    [self dismissViewControllerAnimated:NO completion:nil];
}
//还原
- (void)recoveryClicked:(id)sender {
    self.zoomView.minimumZoomScale = 1;
    self.zoomView.zoomScale = 1;
    self.zoomView.transform = CGAffineTransformIdentity;
    self.zoomView.frame = self.originalRect;
    self.gridView.gridRect = self.zoomView.frame;
    _rotateAngle = 0;
}
//完成编辑
- (void)doneClipClicked:(id)sender {
    UIImage *clipImage = [[SQAlbumConfigure sharedConfig] sqImageByView:self.zoomView.imageView inRect:[self rectOfGridOnImageByGridRect:_gridView.gridRect]];
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfConfirmWithData:)]) {
        [self.delegate delegateOfConfirmWithData:clipImage];
    }
    [self dismissViewControllerAnimated:NO completion:nil];
}



#pragma mark - SQPhotoAlbumGridView
//开始调整
- (void)gridViewDidBeginResizing:(SQPhotoAlbumGridView *)gridView {
    CGPoint contentOffset = self.zoomView.contentOffset;
    if (self.zoomView.contentOffset.x < 0) contentOffset.x = 0;
    if (self.zoomView.contentOffset.y < 0) contentOffset.y = 0;
    [self.zoomView setContentOffset:contentOffset animated:NO];
}
//正在调整
- (void)gridViewDidResizing:(SQPhotoAlbumGridView *)gridView {
}
// 结束调整
- (void)gridViewDidEndResizing:(SQPhotoAlbumGridView *)gridView {
}

#pragma mark - SQPhotoAlbumImageZoomView
- (void)zoomViewDidBeginMoveImage:(SQPhotoAlbumImageZoomView *)zoomView {
    self.gridView.showMaskLayer = NO;
}
- (void)zoomViewDidEndMoveImage:(SQPhotoAlbumImageZoomView *)zoomView {
    self.gridView.showMaskLayer = YES;
}




@end
