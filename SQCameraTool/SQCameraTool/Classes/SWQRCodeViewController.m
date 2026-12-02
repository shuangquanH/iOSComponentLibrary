//
//  SWQRCodeViewController.m
//  SWQRCode_Objc
//
//  Created by zhuku on 2018/4/4.
//  Copyright © 2018年 selwyn. All rights reserved.
//

#import "SWQRCodeViewController.h"
#import "SWScannerView.h"

#import "ZXingWrapper.h"

@interface SWQRCodeViewController () <UIImagePickerControllerDelegate, UINavigationControllerDelegate>

/** 扫描器UI */
@property (nonatomic, strong) SWScannerView *scannerView;

@property (nonatomic, strong) ZXingWrapper *zxingObj;

@end

@implementation SWQRCodeViewController


- (void)viewDidLoad {
    [super viewDidLoad];

    [self _setupUI];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(appDidBecomeActive:)
                                                 name:UIApplicationDidBecomeActiveNotification
                                               object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(appWillResignActive:)
                                                 name:UIApplicationWillResignActiveNotification
                                               object:nil];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self resumeScanning];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.scannerView sw_setFlashlightOn:NO];
    [self.scannerView sw_hideFlashlightWithAnimated:YES];
}

- (void)_setupUI {
    
    self.navigationItem.title = [SWQRCodeManager sw_navigationItemTitleWithType:self.codeConfig.scannerType];
    
    self.view.backgroundColor = [UIColor blackColor];
    
    [self.view addSubview:self.scannerView];
    
    
    if (self.navigationController.navigationBar.hidden) {
        UIButton *back_btn = [UIButton buttonWithType:UIButtonTypeCustom];
        [back_btn setImage:[SWQRCodeManager getBundleImageWithName:@"back_icon@2x"] forState:UIControlStateNormal];
        back_btn.frame = CGRectMake(20, [SWQRCodeManager getStatusBarHight]+10, 40, 40);
        [self.view addSubview:back_btn];
        [back_btn addTarget:self.navigationController action:@selector(popViewControllerAnimated:) forControlEvents:UIControlEventTouchUpInside];
    }
    
    if (_codeConfig.scanInAlbum) {
        UIBarButtonItem *albumItem = [[UIBarButtonItem alloc]initWithTitle:@"相册" style:UIBarButtonItemStylePlain target:self action:@selector(showAlbum)];
        [albumItem setTintColor:[UIColor blackColor]];
        self.navigationItem.rightBarButtonItem = albumItem;
    }
    
    // 校验相机权限
    [SWQRCodeManager sw_checkCameraAuthorizationStatusWithGrand:^(BOOL granted) {
        if (granted) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [self initZXing];
            });
        }
    }];
}

- (void)initZXing {
    __weak __typeof(self) weakSelf = self;
    self.zxingObj = [[ZXingWrapper alloc] initWithPreView:self.scannerView block:^(ZXBarcodeFormat barcodeFormat, NSString *str, UIImage *scanImg) {
        if (str) {
            [weakSelf sw_handleWithValue:str];
        } else {
            [weakSelf sw_didReadFromAlbumFailed];
        }
    }];
    self.zxingObj.lightIntensity = ^(CGFloat intensity) {
        if (![weakSelf.scannerView sw_flashlightOn]) {
            if (intensity < 3.0) {
                [weakSelf.scannerView sw_showFlashlightWithAnimated:YES];
            } else {
                [weakSelf.scannerView sw_hideFlashlightWithAnimated:YES];
            }
        }
    };
    [self.zxingObj start];
}



#pragma mark LazyLoad:
- (SWScannerView *)scannerView {
    if (!_scannerView) {
        _scannerView = [[SWScannerView alloc]initWithFrame:self.view.bounds config:_codeConfig];;
    }
    return _scannerView;
}


#pragma mark Actions: -- 跳转相册
- (void)showAlbum {
    // 校验相册权限
    [SWQRCodeManager sw_checkAlbumAuthorizationStatusWithGrand:^(BOOL granted) {
        if (granted) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [self imagePicker];
            });
        }
    }];
}

- (void)imagePicker {
    UIImagePickerController *imagePicker = [[UIImagePickerController alloc]init];
    imagePicker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
    imagePicker.delegate = self;
    [self presentViewController:imagePicker animated:YES completion:nil];
}

#pragma mark -- UIImagePickerControllerDelegate
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<NSString *,id> *)info {
    UIImage *pickImage = info[UIImagePickerControllerOriginalImage];
    [ZXingWrapper recognizeImage:pickImage block:^(ZXBarcodeFormat barcodeFormat, NSString *str) {
        [picker dismissViewControllerAnimated:YES completion:^{
            if (str) {
                [self sw_handleWithValue:str];
            } else {
                [self sw_didReadFromAlbumFailed];
            }
        }];
    }];
}

#pragma mark -- App 从后台进入前台
- (void)appDidBecomeActive:(NSNotification *)notify {
    [self resumeScanning];
}

#pragma mark -- App 从前台进入后台
- (void)appWillResignActive:(NSNotification *)notify {
    [self pauseScanning];
}

/** 暂停扫一扫功能 */
- (void)pauseScanning {
    [self.scannerView sw_pauseScannerLineAnimation];
}

/** 恢复扫一扫功能 */
- (void)resumeScanning {
    [self.scannerView sw_addScannerLineAnimation];
}




#pragma mark -- 扫一扫API
/**
 处理扫一扫结果
 @param value 扫描结果
 */
- (void)sw_handleWithValue:(NSString *)value {
    if (self.delegate) {
        [self.delegate delegateOfHandleWithValue:value];
    }
}

/**
 相册选取图片无法读取数据
 */
- (void)sw_didReadFromAlbumFailed {
    if (self.delegate) {
        [self.delegate delegateOfCanNotReadFromAlbumFailed];
    }
}


- (void)dealloc {
    NSLog(@"扫码页面已经销毁!");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
