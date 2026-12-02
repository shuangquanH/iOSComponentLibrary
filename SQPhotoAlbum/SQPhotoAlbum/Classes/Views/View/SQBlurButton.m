//
//  SQBlurButton.m
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/16.
//

#import "SQBlurButton.h"

@interface SQBlurButton ()
@property (nonatomic,strong) UIVisualEffectView *bgEffectView;
@property (nonatomic,strong) UIButton *button;

@property (nonatomic,weak) id target;
@property (nonatomic,assign) SEL selector;
@end

@implementation SQBlurButton

- (void)layoutSubviews {
    [super layoutSubviews];
    self.bgEffectView.frame = self.bounds;
    CGFloat w = self.frame.size.width * self.scal;
    CGFloat h = self.frame.size.height * self.scal;
    self.button.frame = CGRectMake((self.frame.size.width-w)*0.5, (self.frame.size.height-h)*0.5, w, h);
}


- (instancetype)initWithTarget:(id)target selector:(SEL)selector {
    self = [super init];
    if (self) {
        self.backgroundColor = UIColor.whiteColor;
        self.scal = 0.7;
        self.target = target;
        self.selector = selector;
        self.layer.masksToBounds = YES;
        [self addSubview:self.bgEffectView];
        [self addSubview:self.button];
    }
    return self;
}

#pragma mark Getter
- (UIVisualEffectView *)bgEffectView {
    if (!_bgEffectView) {
        UIBlurEffect *effect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleLight];
        _bgEffectView = [[UIVisualEffectView alloc] initWithEffect:effect];
        _bgEffectView.alpha = 0.5;
    }
    return _bgEffectView;
}

- (UIButton *)button {
    if (!_button) {
        _button = [UIButton buttonWithType:UIButtonTypeCustom];
        [_button addTarget:self.target action:self.selector forControlEvents:UIControlEventTouchUpInside];
    }
    return _button;
}

#pragma mark Setter
- (void)setImage:(UIImage *)image {
    [self.button setImage:image forState:UIControlStateNormal];
}
- (void)setTitle:(NSString *)title {
    [self.button setTitle:title forState:UIControlStateNormal];
}


@end
