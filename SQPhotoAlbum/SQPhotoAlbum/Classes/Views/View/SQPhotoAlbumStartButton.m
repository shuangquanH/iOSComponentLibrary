//
//  SQPhotoAlbumStartButton.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/8.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumStartButton.h"
#import "SQAlbumConfigure.h"

@implementation NSTimer (BlcokTimer)
+ (NSTimer *)sq_scheduledTimerWithTimeInterval:(NSTimeInterval)interval block:(void (^)(void))block repeats:(BOOL)repeats {
    return [self scheduledTimerWithTimeInterval:interval target:self selector:@selector(sq_blockSelector:) userInfo:[block copy] repeats:repeats];
}
+ (void)sq_blockSelector:(NSTimer *)timer {
    void(^block)(void) = timer.userInfo;
    if (block) {
        block();
    }
}
@end



@interface SQPhotoAlbumStartButton ()

@property (nonatomic,strong) UIVisualEffectView *bgEffectView;
@property (nonatomic,strong) UIButton           *circleButton;
@property (nonatomic,strong) CAShapeLayer       *progressLayer;
@property (nonatomic,strong) NSTimer *timer;

@property (nonatomic,weak) id target;
@property (nonatomic,assign) SEL selector;
@property (nonatomic,copy) void(^complete)(SQPhotoAlbumVideoCaptureType);
@property (nonatomic,assign) CGFloat recordedTime;

@end



@implementation SQPhotoAlbumStartButton

- (void)layoutSubviews {
    [super layoutSubviews];
    self.layer.cornerRadius = self.bounds.size.width * 0.5;
    _bgEffectView.frame = self.bounds;
    _circleButton.frame = CGRectMake(0, 0, self.frame.size.width-26, self.frame.size.width-26);
    _circleButton.layer.cornerRadius = _circleButton.frame.size.width * 0.5;
    _circleButton.center = CGPointMake(self.bounds.size.width * 0.5, self.bounds.size.height * 0.5);
    
}


- (instancetype)initWithCaputreType:(SQPhotoAlbumCameraCaptureType)type {
    self = [super init];
    if (self) {
        self.layer.masksToBounds = YES;
        UIBlurEffect *effect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleLight];
        _bgEffectView = [[UIVisualEffectView alloc] initWithEffect:effect];
        [self addSubview:_bgEffectView];
        
        _circleButton = [UIButton buttonWithType:UIButtonTypeCustom];
        _circleButton.backgroundColor = [UIColor whiteColor];
        [self addSubview:_circleButton];
        
        if (type==OnlyTakePhoto) {
            [self addClickAction];
            
        } else if (type==OnlyTakeVideo) {
            [self addLongPressAction];
            
        } else {
            [self addClickAction];
            [self addLongPressAction];
        }
    }
    return self;
}

- (void)addClickAction {
    [_circleButton addTarget:self action:@selector(startButtonTaped) forControlEvents:UIControlEventTouchUpInside];
}

- (void)addLongPressAction {
    UILongPressGestureRecognizer *longPress = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(circleViewLongPressed:)];
    longPress.minimumPressDuration = 0.3;
    [_circleButton addGestureRecognizer:longPress];
}

- (void)addTarget:(id)target selecter:(SEL)selecter complete:(void(^)(SQPhotoAlbumVideoCaptureType))complete {
    self.target = target;
    self.selector = selecter;
    self.complete = complete;
}


- (void)startProgressLayer {
    CGFloat lineWidth = 3.0;
    CGRect pathRect = CGRectMake(0, 0, self.bounds.size.width - lineWidth, self.bounds.size.height - lineWidth);
    UIBezierPath *path = [UIBezierPath bezierPathWithRoundedRect:pathRect cornerRadius:self.frame.size.width * 0.5];
    
    _progressLayer = [[CAShapeLayer alloc] init];
    _progressLayer.bounds = CGRectMake(0, 0, self.bounds.size.width - lineWidth, self.bounds.size.width - lineWidth);
    _progressLayer.position = CGPointMake(self.bounds.size.width * 0.5, self.bounds.size.height * 0.5);
    _progressLayer.strokeColor = [SQAlbumConfigure sharedConfig].selectColor.CGColor;
    _progressLayer.fillColor = [UIColor clearColor].CGColor;
    _progressLayer.lineWidth = lineWidth;
    _progressLayer.lineCap = kCALineCapRound;
    _progressLayer.path = path.CGPath;
    _progressLayer.strokeEnd = 0.0;
    [self.layer addSublayer:_progressLayer];
}

#pragma mark - Action
- (void)startButtonTaped {
    [self showQAnimate];
    SEL selector = self.selector;
    IMP imp = [self.target methodForSelector:selector];
    void (*func)(id, SEL) = (void *)imp;
    func(self.target, selector);
}

- (void)circleViewLongPressed:(UILongPressGestureRecognizer *)longPresser {
    if (longPresser.state == UIGestureRecognizerStateBegan) {
        [UIView animateWithDuration:0.5 animations:^{
            self.transform = CGAffineTransformMakeScale(1.5, 1.5);
        } completion:^(BOOL finished) {
            [self startRecordVideo];
        }];
    }
    if (longPresser.state == UIGestureRecognizerStateEnded) {
        [self endRecordVideo];
    }
}

- (void)startRecordVideo {
    [self startProgressLayer];
    self.recordedTime = 0;
    __weak typeof(self) weakSelf = self;
    self.complete(CaptureVideoStart);
    self.timer = [NSTimer sq_scheduledTimerWithTimeInterval:0.1 block:^{
        [weakSelf delayMethod];
    } repeats:YES];
}

- (void)endRecordVideo {
    [_progressLayer removeFromSuperlayer];
    [UIView animateWithDuration:0.5 animations:^{
        self.transform = CGAffineTransformIdentity;
        _circleButton.transform = CGAffineTransformIdentity;
    } completion:^(BOOL finished) {}];
    [self.timer invalidate];
    self.timer = nil;
    self.complete(CaptureVideoStop);
}

- (void)delayMethod {
    self.recordedTime = self.recordedTime+0.1;
    CGFloat progress = self.recordedTime/[SQAlbumConfigure sharedConfig].videoMaxRecordTime;
    _progressLayer.strokeEnd = progress;
    if (progress >= 1.0) {
        [self endRecordVideo];
    }
}

-(void)showQAnimate {//需要实现的帧动画,这里根据需求自定义
    CAKeyframeAnimation *animation = [CAKeyframeAnimation animation];
    animation.keyPath = @"transform.scale";
    animation.values = @[@1.02,@1.0];
    animation.duration = 0.2;
    animation.calculationMode = kCAAnimationCubic;
    [self.layer addAnimation:animation forKey:nil];
}

- (void)dealloc {
    NSLog(@"拍摄按钮已经销毁");
}

@end
