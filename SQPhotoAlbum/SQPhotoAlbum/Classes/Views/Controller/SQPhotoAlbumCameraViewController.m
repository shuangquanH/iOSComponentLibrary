//
//  SQPhotoAlbumCameraViewController.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/7.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumCameraViewController.h"
#import "SQAlbumConfigure.h"
#import "SQPhotoAlbumBaseCaptureView.h"
#import "SQPhotoAlbumPemValView.h"
#import "SQPhotoAlbumConfirmViewController.h"

@interface SQPhotoAlbumCameraViewController () <SQPhotoAlbumPemValViewDelegate, SQPhotoAlbumManagerDelegate, SQPhotoAlbumConfirmViewControllerDelegate>

@property (nonatomic,weak) id <SQPhotoAlbumManagerDelegate>managerDelegate;
@property (nonatomic,strong) SQPhotoAlbumPemValView *pemValView;
@property (nonatomic,strong) SQPhotoAlbumBaseCaptureView *takePhotoView;
@property (nonatomic,assign) id data;

@end


@implementation SQPhotoAlbumCameraViewController

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.navigationController setNavigationBarHidden:YES];
    self.managerDelegate = self.manager.delegate;
    self.manager.delegate = self;
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.navigationController setNavigationBarHidden:NO];
    self.manager.delegate = self.managerDelegate;
    [_takePhotoView stopRunning];
}

- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    _pemValView.frame = self.view.bounds;
    _takePhotoView.frame = CGRectMake(0, 0, self.view.frame.size.width, self.view.frame.size.height);
}


- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = UIColor.blackColor;
    
    if (self.manager.getCameraPermission == Correct) {
        [self creatCameraView];
    } else {
        self.pemValView = [[SQPhotoAlbumPemValView alloc] init];
        self.pemValView.delegate = self;
        [self.view addSubview:self.pemValView];
        [self configurePemValView];
    }
}

- (void)configurePemValView {
    if (self.manager.getCameraPermission == NoRequest) {
        self.pemValView.image = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_auth_lock"];
        self.pemValView.buttonTitle = @"点击开启相机权限以拍摄照片";
    } else if (self.manager.getCameraPermission == NoPass) {
        self.pemValView.image = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_auth_lock"];
        self.pemValView.buttonTitle = @"请去设置开启相机权限以拍摄照片";
    }
}

#pragma mark delegates:
/** 权限view点击代理 */
- (void)delegateOfRequestAction {
    if (self.manager.getCameraPermission == NoRequest) {
        [self.manager requestCameraPermission];
    } else if (self.manager.getCameraPermission == NoPass) {
        [self.manager openSettingForAlbumPermission];
        [self actionOfCloseWithoutAnimation:YES];
    }
}

/** SQPhotoAlbumManagerDelegate */
- (void)requestPermissionType:(SQPhotoAlbumHardwareType)pertype Success:(BOOL)result {
    if (pertype!=Camera) return;
    if (result) {
        [self.pemValView removeFromSuperview];
        self.pemValView = nil;
        [self creatCameraView];
    } else {
        [self configurePemValView];
    }
}


//跳转到确认图片视图:
- (void)presetnConfirmView:(id)result {
    SQPhotoAlbumConfirmViewController *next = [[SQPhotoAlbumConfirmViewController alloc] initWithManager:self.manager];
    next.modalPresentationStyle = UIModalPresentationFullScreen;
    next.delegate = self;
    if ([result isKindOfClass:UIImage.class]) {
        next.image = result;
    }
    if ([result isKindOfClass:NSURL.class]) {
        next.url = result;
    }
    [self presentViewController:next animated:NO completion:nil];
}



- (void)creatCameraView {
    
    __weak typeof(self) weakSelf = self;
    
    if (![SQAlbumConfigure sharedConfig].allowTakeVideo) {
        //只拍照:
        _takePhotoView = [[SQPhotoAlbumBaseCaptureView alloc] initWithCaptureType:OnlyTakePhoto complete:^(id result) {
            weakSelf.data = result;
            [weakSelf presetnConfirmView:result];
        }];
        [self.view addSubview:_takePhotoView];
        
    } else {
        
        //既可以拍照也可以录像:
        _takePhotoView = [[SQPhotoAlbumBaseCaptureView alloc] initWithCaptureType:BothCanTake complete:^(id result) {
            weakSelf.data = result;
            [weakSelf presetnConfirmView:result];
        }];
        [self.view addSubview:_takePhotoView];

    }
    
    [self addBackGroundButton];
    
    [_takePhotoView startRunning];
    
    //如果没有赋予录音权限,请求
    if (self.manager.getRecordPermission == NoRequest) {
        [self.manager requestRecordPermission];
    }
    
}


- (void)addBackGroundButton {/** 返回按钮 */
    UIButton *backButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [backButton setImage:[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_navigation_back"] forState:UIControlStateNormal];
    backButton.frame = CGRectMake(10, [SQAlbumConfigure sharedConfig].navigationBarHeight-24, 24, 24);
    [backButton addTarget:self action:@selector(actionOfPopWithoutAnimation:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:backButton];
}

- (void)delegateOfCancle {
    [_takePhotoView startRunning];
}

- (void)delegateOfConfirmWithData:(id)result {
    __weak typeof(self) weakSelf = self;
    [self.manager savePhotoOrVideoIntoCollection:self.data complete:^(BOOL result) {
        if (result) {
            [weakSelf actionOfChoose];
        } else {
            NSLog(@"保存失败了...");
        }
    }];
}


- (void)actionOfChoose {
    [self.navigationController popToViewController:(UIViewController *)self.managerDelegate animated:YES];
}


@end
