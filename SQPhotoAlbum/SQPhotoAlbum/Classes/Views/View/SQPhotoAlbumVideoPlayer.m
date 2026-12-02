//
//  SQPhotoAlbumVideoPlayer.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/6.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumVideoPlayer.h"
#import "SQAlbumConfigure.h"
#import <AVFoundation/AVFoundation.h>


@interface SQPhotoAlbumVideoPlayer()
@property (nonatomic,assign) BOOL           isPlaying;
@property (nonatomic,strong) AVPlayer      *player;
@property (nonatomic,strong) AVPlayerLayer *playerLayer;
@property (nonatomic,strong) UIButton      *playControl;
@end

@implementation SQPhotoAlbumVideoPlayer

- (instancetype)init {
    self = [super init];
    if (self) {
        self.backgroundColor = UIColor.blackColor;
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(showPlayerControllerButton)];
        [self addGestureRecognizer:tap];
        self.alpha = 0;
    }
    return self;
}

- (void)showPlayerControllerButton {
    _playControl.hidden = NO;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.frame = self.superview.bounds;
    _playerLayer.frame = self.bounds;
    _playControl.frame = CGRectMake((self.bounds.size.width - 44) / 2.0,
                                    (self.bounds.size.height - 44) / 2.0,
                                    44, 44);
}

- (void)playInContainer:(UIView *)container url:(NSURL *)url {
    if (self.superview!=container) {
        [container addSubview:self];
    }
    
    [UIView animateWithDuration:.6 animations:^{
        self.alpha = 1;
    }];
    
    AVPlayerItem *item = [[AVPlayerItem alloc] initWithAsset:[AVPlayerItem playerItemWithURL:url].asset];
    
    if (item.error) {   NSLog(@"%@", item.error);   return; }
    
    _player = [AVPlayer playerWithPlayerItem:item];
    if (!_playerLayer) {
        _playerLayer = [AVPlayerLayer playerLayerWithPlayer:_player];
        [self.layer addSublayer:_playerLayer];
    } else {
        _playerLayer.player = _player;
    }
    
    if (!_playControl) {
        _playControl = [[UIButton alloc] init];
        [_playControl addTarget:self action:@selector(click_videoControl) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_playControl];
    }
    
    [_playControl setBackgroundImage:[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_video_play"] forState:UIControlStateNormal];
    
    [self addNotification];
    
}



- (void)play {
    if (!self.isPlaying) {
        [_player play];
        [_playControl setBackgroundImage:[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_video_pause"] forState:UIControlStateNormal];
        _isPlaying = YES;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            _playControl.hidden = YES;
        });
    }
}

- (void)stop {
    if (self.isPlaying) {
        [_player pause];
        [_playControl setBackgroundImage:[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_video_play"] forState:UIControlStateNormal];
        _isPlaying = NO;
    }
}

- (void)click_videoControl {
    if (self.isPlaying) {
        [self stop];
    } else {
        [self play];
    }
}



#pragma mark - Observer & Notification
- (void)addNotification {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(appDidEnterBackground) name:UIApplicationWillResignActiveNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(appDidEnterPlayGround) name:UIApplicationDidBecomeActiveNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(moviePlayDidEnd:) name:AVPlayerItemDidPlayToEndTimeNotification object:_player.currentItem];
    [_player addObserver:self forKeyPath:@"status" options:NSKeyValueObservingOptionNew context:nil];
}

- (void)removeNotification {
    [[NSNotificationCenter defaultCenter] removeObserver:self name:UIApplicationDidBecomeActiveNotification object:nil];
    [[NSNotificationCenter defaultCenter] removeObserver:self name:UIApplicationWillResignActiveNotification object:nil];
    [[NSNotificationCenter defaultCenter] removeObserver:self name:AVPlayerItemDidPlayToEndTimeNotification object:_player.currentItem];
    [_player removeObserver:self forKeyPath:@"status"];
}

- (void)appDidEnterBackground {
    if (self.isPlaying) {
        [_playControl setBackgroundImage:[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_video_play"] forState:UIControlStateNormal];
        [_player pause];
    }
}

- (void)appDidEnterPlayGround {
    if (self.isPlaying) {
        [_playControl setBackgroundImage:[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_video_pause"] forState:UIControlStateNormal];
        [_player play];
    }
}

- (void)moviePlayDidEnd:(NSNotification *)notification {
    _isPlaying = NO;
    [_playControl setBackgroundImage:[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_video_play"] forState:UIControlStateNormal];
    [_player seekToTime:CMTimeMake(0, 1) toleranceBefore:kCMTimeZero toleranceAfter:kCMTimeZero completionHandler:^(BOOL finished) {}];
    [self showPlayerControllerButton];
}

- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary<NSKeyValueChangeKey,id> *)change context:(void *)context {
    if ([keyPath isEqualToString:@"status"]) {
        AVPlayerStatus status = [change[NSKeyValueChangeNewKey] integerValue];
        if (status == AVPlayerStatusReadyToPlay) {
            [self click_videoControl];
        }
    }
}

- (void)cancelPlay {
    [self removeFromSuperview];
    [self removeNotification];
    [_player pause];
    _player = nil;
}

- (void)dealloc {
    NSLog(@"视频播放器已经销毁");
}

@end
