//
//  SQPlayerViewController.h
//  APPSTART
//
//  Created by qwuser on 2019/8/2.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <AVKit/AVKit.h>
//视频播放器 可以播放网络视频或者本地视频:

NS_ASSUME_NONNULL_BEGIN

@interface SQPlayerViewController : AVPlayerViewController


- (instancetype)initWithUrl:(NSURL *)url;

- (instancetype)initWithUrlList:(NSArray <NSURL *>*)list withPlayIndex:(NSInteger)index;

@end

NS_ASSUME_NONNULL_END
