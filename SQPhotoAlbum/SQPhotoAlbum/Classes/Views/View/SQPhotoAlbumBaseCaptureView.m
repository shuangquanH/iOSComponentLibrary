//
//  SQPhotoAlbumBaseCaptureView.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/12.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumBaseCaptureView.h"


#import "SQAlbumConfigure.h"
#import <AVFoundation/AVFoundation.h>

#import "SQPhotoAlbumStartButton.h"


@interface SQPhotoAlbumBaseCaptureView () <AVCaptureFileOutputRecordingDelegate>


@property (nonatomic,assign) SQPhotoAlbumCameraCaptureType captureType;

@property (nonatomic, strong) AVCaptureSession *captureSession;//负责输入和输出设备之间的数据传递
@property (nonatomic,strong)  AVCaptureConnection *captureConnection;//捕获流连接

@property (nonatomic, strong) AVCaptureDeviceInput *captureDeviceInput;//摄像头硬件输入
@property (nonatomic, strong) AVCaptureDeviceInput       *audioCaptureInput;//麦克风硬件输入

@property (nonatomic, strong) AVCaptureStillImageOutput *imageOutput;//照片输出流
@property (nonatomic, strong) AVCaptureMovieFileOutput   *movieOutPut;//录制视频输出
@property (nonatomic, strong) AVCaptureVideoPreviewLayer *captureVideoPreviewLayer;//实时相机拍摄预览图层



@property (nonatomic,strong) UIButton *switchButton;
@property (nonatomic,strong) SQPhotoAlbumStartButton *startButton;

@property (nonatomic,copy) void(^resultBlock)(id);

@end


@implementation SQPhotoAlbumBaseCaptureView


- (void)startRunning {
    [_captureSession startRunning];
}
- (void)stopRunning {
    [_captureSession stopRunning];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    _captureVideoPreviewLayer.frame = self.layer.bounds;
    
    CGFloat startw = 80;
    _startButton.frame =  CGRectMake((self.frame.size.width-startw)/2.0, self.frame.size.height-[SQAlbumConfigure sharedConfig].tabViewHeight-startw-10, startw, startw);
    
    CGFloat switchw = 28;
    _switchButton.frame = CGRectMake(self.frame.size.width-switchw-40, 0, switchw, switchw);
    _switchButton.center = CGPointMake(_switchButton.center.x, _startButton.center.y);
    _switchButton.layer.cornerRadius = 15;
}

- (instancetype)initWithCaptureType:(SQPhotoAlbumCameraCaptureType)type complete:(void(^)(id))complete {
    self = [super init];
    if (self) {
        self.captureType = type;
        self.resultBlock = complete;
        [self setUpCaptureViews];
    }
    return self;
}


- (void)setUpCaptureViews {
    
    [self initAVCaptureSession];

    
    __weak typeof(self) weakSelf = self;
    _startButton = [[SQPhotoAlbumStartButton alloc] initWithCaputreType:self.captureType];
    [self addSubview:_startButton];
    
    _switchButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [_switchButton setImage:[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_record_switch"] forState:UIControlStateNormal];
    [self addSubview:_switchButton];
    [_switchButton addTarget:self action:@selector(actionOfSwitchCamera)
            forControlEvents:UIControlEventTouchUpInside];
    
    [_startButton addTarget:self selecter:@selector(actionOfTakePhoto) complete:^(SQPhotoAlbumVideoCaptureType type) {
        if (weakSelf.captureType == OnlyTakePhoto) {
            return;
        }
        if (type == CaptureVideoStart) {
            [weakSelf actionOfStartTakeVideo];
        }
        if (type == CaptureVideoStop) {
            [weakSelf actionOfStopTakeVideo];
        }
    }];
}

- (void)initAVCaptureSession {//初始化会话
    _captureSession = [[AVCaptureSession alloc] init];
    
    //设置分辨率
    if ([_captureSession canSetSessionPreset:AVCaptureSessionPreset1920x1080]) {
        [_captureSession setSessionPreset:AVCaptureSessionPreset1920x1080];
    } else if ([_captureSession canSetSessionPreset:AVCaptureSessionPreset1280x720]) {
        [_captureSession setSessionPreset:AVCaptureSessionPreset1280x720];
    } else if([_captureSession canSetSessionPreset:AVCaptureSessionPreset640x480]) {
        [_captureSession setSessionPreset:AVCaptureSessionPreset640x480];
    } else {
        NSLog(@"无法初始化session！");
        return;
    }
    
    //获得输入设备,取得后置摄像头
    AVCaptureDevice *captureDevice = [self getCameraDeviceWithPosition:AVCaptureDevicePositionBack];
    if (!captureDevice) {   NSLog(@"取得后置摄像头时出现问题"); return; }
    
    NSError *error = nil;
    //根据输入设备初始化设备输入对象，用于获得输入数据
    _captureDeviceInput = [[AVCaptureDeviceInput alloc]initWithDevice:captureDevice error:&error];
    if (error) {    NSLog(@"取得设备输入对象时出错，错误原因：%@", error.localizedDescription);  return; }
    
    //将设备输入添加到会话中
    if ([_captureSession canAddInput:_captureDeviceInput]) {
        [_captureSession addInput:_captureDeviceInput];
    }
    //添加麦克风设备
    if (self.captureType != OnlyTakePhoto && [AVCaptureDevice authorizationStatusForMediaType:AVMediaTypeAudio]==AVAuthorizationStatusAuthorized) {
        AVCaptureDevice *audioCaptureDevice = [AVCaptureDevice devicesWithMediaType:AVMediaTypeAudio].firstObject;
        _audioCaptureInput  = [[AVCaptureDeviceInput alloc] initWithDevice:audioCaptureDevice error:nil];
        if ([_captureSession canAddInput:_audioCaptureInput]) {
            [_captureSession addInput:_audioCaptureInput];
        }
    }
    
    
    //输出设置
    if (self.captureType!=OnlyTakeVideo) {
        _imageOutput = [[AVCaptureStillImageOutput alloc] init];
        NSDictionary *outputSettings = @{AVVideoCodecKey:AVVideoCodecJPEG};
        [self.imageOutput setOutputSettings:outputSettings];
        //将设备输出添加到会话中
        if ([_captureSession canAddOutput:_imageOutput]) {
            [_captureSession addOutput:_imageOutput];
        }
    }
    
    if (self.captureType != OnlyTakePhoto) {
        _movieOutPut = [[AVCaptureMovieFileOutput alloc] init];
        if ([_captureSession canAddOutput:_movieOutPut]) {
            [_captureSession addOutput:_movieOutPut];
        }
        
        [_captureSession beginConfiguration];
        AVCaptureDevice *audioCaptureDevice = [AVCaptureDevice devicesWithMediaType:AVMediaTypeAudio].firstObject;
        _audioCaptureInput  = [[AVCaptureDeviceInput alloc] initWithDevice:audioCaptureDevice error:nil];
        if ([_captureSession canAddInput:_audioCaptureInput]) {
            [_captureSession addInput:_audioCaptureInput];
        }
        [_captureSession commitConfiguration];
    }

    
    //创建视频预览层，用于实时展示摄像头状态
    _captureVideoPreviewLayer = [[AVCaptureVideoPreviewLayer alloc] initWithSession:_captureSession];
    
    //摄像头方向
    _captureConnection = [_captureVideoPreviewLayer connection];
    _captureConnection.videoOrientation = AVCaptureVideoOrientationPortrait;
    
    
    //填充模式
    _captureVideoPreviewLayer.videoGravity = AVLayerVideoGravityResizeAspectFill;
    
    //将视频预览层添加到界面中
    [self.layer addSublayer:_captureVideoPreviewLayer];
    
    [self addNotificationToCaptureDevice:captureDevice];
    [self addGenstureRecognizer];
}



#pragma mark 拍照
- (void)actionOfTakePhoto {
    
    if (self.captureType == OnlyTakeVideo) return;
    __weak typeof(self) weakSelf = self;
    
    //根据连接取得设备输出的数据
    AVCaptureConnection *captureConnection = [_imageOutput connectionWithMediaType:AVMediaTypeVideo];
    captureConnection.videoOrientation = AVCaptureVideoOrientationPortrait;
    [_imageOutput captureStillImageAsynchronouslyFromConnection:captureConnection completionHandler:^(CMSampleBufferRef imageDataSampleBuffer, NSError *error) {
        if (imageDataSampleBuffer) {
            NSData *imageData = [AVCaptureStillImageOutput jpegStillImageNSDataRepresentation:imageDataSampleBuffer];
            UIImage *image = [UIImage imageWithData:imageData];
            weakSelf.resultBlock(image);
        }
    }];
}

#pragma mark 录像
- (void)actionOfStartTakeVideo {
    NSString *path = [NSTemporaryDirectory() stringByAppendingPathComponent:@"sq_photoAlbum_record.mov"];
    NSURL *recordFilePath = [NSURL fileURLWithPath:path];
    if ([[NSFileManager defaultManager] fileExistsAtPath:path]) {
        [[NSFileManager defaultManager] removeItemAtPath:path error:nil];
    }
    [self.movieOutPut startRecordingToOutputFileURL:recordFilePath recordingDelegate:self];
    
}

- (void)actionOfStopTakeVideo {
    [self.movieOutPut stopRecording];
}


#pragma mark - AVCaptureFileOutputRecordingDelegate
- (void)captureOutput:(AVCaptureFileOutput *)output didStartRecordingToOutputFileAtURL:(NSURL *)fileURL fromConnections:(NSArray<AVCaptureConnection *> *)connections {
    NSLog(@"开始录制......");
}
- (void)captureOutput:(AVCaptureFileOutput *)output didFinishRecordingToOutputFileAtURL:(NSURL *)outputFileURL fromConnections:(NSArray<AVCaptureConnection *> *)connections error:(nullable NSError *)error {
    if (!error) {
        self.resultBlock(outputFileURL);
    }
}



#pragma mark 切换前后摄像头
- (void)actionOfSwitchCamera {
   AVCaptureDevice *currentDevice = [_captureDeviceInput device];
   AVCaptureDevicePosition currentPosition = [currentDevice position];
   [self removeNotificationFromCaptureDevice:currentDevice];
   
   AVCaptureDevice *toChangeDevice;
   AVCaptureDevicePosition toChangePosition = AVCaptureDevicePositionFront;
   if (currentPosition == AVCaptureDevicePositionUnspecified || currentPosition == AVCaptureDevicePositionFront) {
       toChangePosition = AVCaptureDevicePositionBack;
   }
   toChangeDevice = [self getCameraDeviceWithPosition:toChangePosition];
   [self addNotificationToCaptureDevice:toChangeDevice];
   //获得要调整的设备输入对象
   AVCaptureDeviceInput *toChangeDeviceInput = [[AVCaptureDeviceInput alloc] initWithDevice:toChangeDevice error:nil];
   
   //改变会话的配置前一定要先开启配置，配置完成后提交配置改变
   [self.captureSession beginConfiguration];
   //移除原有输入对象
   [self.captureSession removeInput:_captureDeviceInput];
   //添加新的输入对象
   if ([self.captureSession canAddInput:toChangeDeviceInput]) {
       [self.captureSession addInput:toChangeDeviceInput];
       _captureDeviceInput = toChangeDeviceInput;
   }
   //提交会话配置
   [self.captureSession commitConfiguration];
}




#pragma mark - 通知
//给输入设备添加通知
- (void)addNotificationToCaptureDevice:(AVCaptureDevice *)captureDevice {
    //注意添加区域改变捕获通知必须首先设置设备允许捕获
    [self changeDeviceProperty:^(AVCaptureDevice *captureDevice) {
        captureDevice.subjectAreaChangeMonitoringEnabled = YES;
    }];
    
    //捕获区域发生改变
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(areaChange:) name:AVCaptureDeviceSubjectAreaDidChangeNotification object:captureDevice];
}
 
- (void)removeNotificationFromCaptureDevice:(AVCaptureDevice *)captureDevice {
    [[NSNotificationCenter defaultCenter] removeObserver:self name:AVCaptureDeviceSubjectAreaDidChangeNotification object:captureDevice];
}
 
 
//设备连接成功
- (void)deviceConnected:(NSNotification *)notification {
    NSLog(@"设备已连接...");
}
 
//设备连接断开
- (void)deviceDisconnected:(NSNotification *)notification {
    NSLog(@"设备已断开.");
}
 
//捕获区域改变
- (void)areaChange:(NSNotification *)notification {
    NSLog(@"捕获区域改变...");
}


#pragma mark - 私有方法
//取得指定位置的摄像头
- (AVCaptureDevice *)getCameraDeviceWithPosition:(AVCaptureDevicePosition )position {
    NSArray *cameras = [AVCaptureDevice devicesWithMediaType:AVMediaTypeVideo];
    for (AVCaptureDevice *camera in cameras) {
        if ([camera position] == position) {
            return camera;
        }
    }
    return nil;
}
 
//改变设备属性的统一操作方法
- (void)changeDeviceProperty:(void (^)(AVCaptureDevice *))propertyChange {
    AVCaptureDevice *captureDevice = [_captureDeviceInput device];
    NSError *error;
    //注意改变设备属性前一定要首先调用lockForConfiguration:调用完之后使用unlockForConfiguration方法解锁
    if ([captureDevice lockForConfiguration:&error]) {
        propertyChange(captureDevice);
        [captureDevice unlockForConfiguration];
    }else {
        NSLog(@"设置设备属性过程发生错误，错误信息：%@", error.localizedDescription);
    }
}
 
//设置闪光灯模式
- (void)setFlashMode:(AVCaptureFlashMode)flashMode {
    [self changeDeviceProperty:^(AVCaptureDevice *captureDevice) {
        if ([captureDevice isFlashModeSupported:flashMode]) {
            [captureDevice setFlashMode:flashMode];
        }
    }];
}
 
//设置聚焦模式
- (void)setFocusMode:(AVCaptureFocusMode)focusMode {
    [self changeDeviceProperty:^(AVCaptureDevice *captureDevice) {
        if ([captureDevice isFocusModeSupported:focusMode]) {
            [captureDevice setFocusMode:focusMode];
        }
    }];
}
 
//设置曝光模式
- (void)setExposureMode:(AVCaptureExposureMode)exposureMode {
    [self changeDeviceProperty:^(AVCaptureDevice *captureDevice) {
        if ([captureDevice isExposureModeSupported:exposureMode]) {
            [captureDevice setExposureMode:exposureMode];
        }
    }];
}
 
//设置聚焦点
- (void)focusWithMode:(AVCaptureFocusMode)focusMode exposureMode:(AVCaptureExposureMode)exposureMode atPoint:(CGPoint)point {
    [self changeDeviceProperty:^(AVCaptureDevice *captureDevice) {
        if ([captureDevice isFocusModeSupported:focusMode]) {
            [captureDevice setFocusMode:AVCaptureFocusModeAutoFocus];
        }
        if ([captureDevice isFocusPointOfInterestSupported]) {
            [captureDevice setFocusPointOfInterest:point];
        }
        if ([captureDevice isExposureModeSupported:exposureMode]) {
            [captureDevice setExposureMode:AVCaptureExposureModeAutoExpose];
        }
        if ([captureDevice isExposurePointOfInterestSupported]) {
            [captureDevice setExposurePointOfInterest:point];
        }
    }];
}
 
//添加点按手势，点按时聚焦
- (void)addGenstureRecognizer {
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapScreen:)]];
}
 
- (void)tapScreen:(UITapGestureRecognizer *)tapGesture {
    CGPoint point = [tapGesture locationInView:self];
    //将UI坐标转化为摄像头坐标
    CGPoint cameraPoint = [self.captureVideoPreviewLayer captureDevicePointOfInterestForPoint:point];
    [self focusWithMode:AVCaptureFocusModeAutoFocus exposureMode:AVCaptureExposureModeAutoExpose atPoint:cameraPoint];
}
 

//移除所有通知
- (void)removeNotification {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)dealloc {
    NSLog(@"拍摄照片已经销毁");
    [self removeNotification];
}




@end
