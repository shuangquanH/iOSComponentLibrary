//
//  SQPlayerViewController.m
//  APPSTART
//
//  Created by qwuser on 2019/8/2.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "SQPlayerViewController.h"
#import <MediaPlayer/MediaPlayer.h>

@interface SQPlayerViewController ()
@property (nonatomic, strong)   NSArray        *listArr;
@property (nonatomic, assign)   NSInteger        playIndex;

@end

@implementation SQPlayerViewController

- (instancetype)initWithUrl:(NSURL *)url
{
    self = [super init];
    if (self) {
        AVPlayerItem *playerItem = [AVPlayerItem playerItemWithURL:url];
        self.player = [[AVPlayer alloc] initWithPlayerItem:playerItem];
    }
    return self;
}

- (instancetype)initWithUrlList:(NSArray <NSURL *>*)list withPlayIndex:(NSInteger)index
{
    self = [super init];
    if (self) {
        self.playIndex = index;
        self.listArr = list;
        AVPlayerItem *playerItem = [AVPlayerItem playerItemWithURL:list[self.playIndex]];
        self.player = [[AVPlayer alloc] initWithPlayerItem:playerItem];
    }
    return self;
}


- (void)viewDidLoad {
    [super viewDidLoad];
    [self.player play];
    
    [[UIApplication sharedApplication] beginReceivingRemoteControlEvents];
    [self becomeFirstResponder]; //成为FristResponder
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(moviePlayDidEnd:) name:AVPlayerItemDidPlayToEndTimeNotification object:nil];
}





- (void)moviePlayDidEnd:(NSNotification *)notification{
    //视频播放完毕操作
    NSLog(@"播放完毕");
    self.playIndex = self.playIndex+1;
    if (self.playIndex>self.listArr.count-1) {
        self.playIndex = 0;
    }
    AVPlayerItem *playerItem = [AVPlayerItem playerItemWithURL:self.listArr[self.playIndex]];
    [self.player replaceCurrentItemWithPlayerItem:playerItem];
    [self.player play];
}









- (void)dealloc {
    NSLog(@"---播放器已经销毁了---");
    [[UIApplication sharedApplication] endReceivingRemoteControlEvents];
    [self resignFirstResponder];
}

@end
