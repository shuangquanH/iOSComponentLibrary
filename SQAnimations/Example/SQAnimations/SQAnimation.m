//
//  SQAnimation.m
//  SQAnimations_Example
//
//  Created by 爵耳 on 2020/12/14.
//  Copyright © 2020 黄双全. All rights reserved.
//

#import "SQAnimation.h"
#import <Lottie/Lottie-Swift.h>
#import <Masonry/Masonry.h>
#import "UIView+SQAnimations.h"

@interface SQAnimation ()

@property(nonatomic, strong)CompatibleAnimationView *animationView;
@property(nonatomic, strong)CompatibleAnimation *animation;

@end

@implementation SQAnimation

- (instancetype)initWithJsonName:(NSString *)jsonName
{
    self = [super init];
    if (self) {
        NSBundle *bundel = [NSBundle mainBundle];
        self.animation = [[CompatibleAnimation alloc] initWithName:jsonName bundle:bundel];
        self.animationView = [[CompatibleAnimationView alloc] init];
        self.animationView.compatibleAnimation = self.animation;
        self.animationView.loopAnimationCount = -1;
        
        
    }
    return self;
}

- (void)setParentView:(UIView *)parentView {
    _parentView = parentView;
    [parentView addSubview:self.animationView];
    
    [self.animationView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.center.mas_equalTo(0);
        make.width.height.mas_equalTo(160);
    }];
    
}

- (void)setWhSize:(CGFloat)whSize {
    [UIView animateWithDuration:2.3 animations:^{
        [self.animationView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.center.mas_equalTo(0);
            make.width.height.mas_equalTo(whSize);
        }];
        [self.animationView layoutIfNeeded];
    }];
}

- (void)setShowOrDismiss:(bool)showOrDismiss {
    _showOrDismiss = showOrDismiss;
    [UIView animateWithDuration:1.4 animations:^{
        self.animationView.alpha = showOrDismiss?0:1;
    }];
}

- (void)setShowWater:(bool)showWater {
    [self.animationView sqShowRoateAnimation];
    
}

- (void)setShowQ:(bool)showQ {
    [self.animationView sqShowQAnimate];
}




- (void)play {
    if (self.parentView) {
        [self.animationView play];
    }
}
- (void)stop {
    [self.animationView stop];
    [self.animationView removeFromSuperview];
}



- (void)dealloc {
    NSLog(@"%@动画控件已经移除", self);
}
@end
