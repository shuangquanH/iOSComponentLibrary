//
//  SQAnimation.h
//  SQAnimations_Example
//
//  Created by 爵耳 on 2020/12/14.
//  Copyright © 2020 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQAnimation : NSObject

@property (nonatomic,weak) UIView *parentView;

@property (nonatomic,assign) bool isPlaying;

@property (nonatomic,assign) CGFloat whSize;
@property (nonatomic,assign) bool showOrDismiss;
@property (nonatomic,assign) bool showWater;
@property (nonatomic,assign) bool showQ;



- (instancetype)initWithJsonName:(NSString *)jsonName;
- (void)play;
- (void)stop;

@end

NS_ASSUME_NONNULL_END
