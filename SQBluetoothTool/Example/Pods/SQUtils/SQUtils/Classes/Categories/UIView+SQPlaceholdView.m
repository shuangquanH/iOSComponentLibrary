//
//  UIView+SQPlaceholdView.m
//  APPSTART
//
//  Created by qwuser on 2019/4/24.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "UIView+SQPlaceholdView.h"
#import "SQIphonePx.h"
#import "UIView+SQExtension.h"
#import <objc/runtime.h>


static NSString *placeHoldViewKey = @"sq_placeHoldViewKey";

@interface UIView (SQPlaceHoldView)
@property (nonatomic, copy) UIView *sq_placeHoldView;
@end

@implementation UIView (SQPlaceHoldView)
- (NSMutableParagraphStyle *)sq_placeHoldView {
    return objc_getAssociatedObject(self, &placeHoldViewKey);
}
- (void)setSq_placeHoldView:(NSMutableParagraphStyle *)sq_placeHoldView {
    objc_setAssociatedObject(self, &placeHoldViewKey, sq_placeHoldView, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
@end





@implementation UIView (SQPlaceholdView)

#pragma configure
- (UIColor *)placeHoldBackColor {
    return [UIColor whiteColor];
}
- (UIFont *)titleTextFont {
    return [UIFont systemFontOfSize:16];
}
- (UIColor *)titleTextColor {
    return [UIColor lightGrayColor];
}
- (UIColor *)refreshButtonColor {
    return [UIColor whiteColor];
}
- (UIFont *)refreshButtonFont {
    return [UIFont systemFontOfSize:12];
}
- (UIColor *)refreshButtonTextColor {
    return [UIColor lightGrayColor];
}


- (void)sqShowPlaceholdWithImage:(UIImage *)image topOffet:(CGFloat)offet withRefreshButton:(NSString *)refreshTitle refreshTarget:(id)target refreshSelect:(SEL)refreshAction {
    
    self.userInteractionEnabled = YES;
    
    UIView  *pview = [self placeHoldView];
    
    UIImageView *imagev = [[UIImageView alloc] initWithImage:image];
    
    imagev.frame = CGRectMake((self.frame.size.width-image.size.width)/2.0, offet, image.size.width, image.size.height);
    
    [pview addSubview:imagev];
    
    UIButton *btnre = [self addRefreshBtnWithTitle:refreshTitle refreshTarget:target refreshSelect:refreshAction];
    [pview addSubview:btnre];
    
    [self addSubview:pview];
}

- (void)sqShowPlaceholdWithText:(NSString *)text topOffet:(CGFloat)offet withRefreshButton:(NSString *)refreshTitle refreshTarget:(id)target refreshSelect:(SEL)refreshAction {
    
    self.userInteractionEnabled = YES;
    
    UIView  *pview = [self placeHoldView];
    
    UILabel *textLabel = [[UILabel alloc] initWithFrame:CGRectZero];
    
    textLabel.text = text;
    
    textLabel.font = [self titleTextFont];
    
    textLabel.textColor = [self titleTextColor];
    
    [textLabel sizeToFit];
    
    textLabel.frame = CGRectMake((self.frame.size.width-textLabel.frame.size.width)/2.0, offet, textLabel.frame.size.width, textLabel.frame.size.height);
    
    [pview addSubview:textLabel];
    
    UIButton *btnre = [self addRefreshBtnWithTitle:refreshTitle refreshTarget:target refreshSelect:refreshAction];
    
    [pview addSubview:btnre];
    
    [self addSubview:pview];
}

- (void)sqShowPlaceholdWithImage:(UIImage *)image withText:(NSString *)text topOffet:(CGFloat)offet imageMargin:(CGFloat)margin withRefreshButton:(NSString *)refreshTitle refreshTarget:(id)target refreshSelect:(SEL)refreshAction {
    
    self.userInteractionEnabled = YES;
    
    UIView  *pview = [self placeHoldView];
    
    UIImageView *imagev = [[UIImageView alloc] initWithImage:image];
    
    imagev.frame = CGRectMake((self.frame.size.width-image.size.width)/2.0, offet, image.size.width, image.size.height);
    
    [pview addSubview:imagev];
    
    UILabel *textLabel = [[UILabel alloc] initWithFrame:CGRectZero];
    
    textLabel.text = text;
    
    textLabel.font = [self titleTextFont];
    
    textLabel.textColor = [self titleTextColor];
    
    [textLabel sizeToFit];
    
    textLabel.frame = CGRectMake((self.frame.size.width-textLabel.frame.size.width)/2.0, imagev.frame.origin.y+imagev.frame.size.height+margin, textLabel.frame.size.width, textLabel.frame.size.height);
    
    [pview addSubview:textLabel];
    
    UIButton *btnre = [self addRefreshBtnWithTitle:refreshTitle refreshTarget:target refreshSelect:refreshAction];
    
    [pview addSubview:btnre];
    
    [self addSubview:pview];
    
}


- (void)sqShowPlaceholdWithImage:(UIImage *)image withText:(NSString *)text topOffet:(CGFloat)offet imageMargin:(CGFloat)margin {
    
    UIView  *pview = [self placeHoldView];
    
    UIImageView *imagev = [[UIImageView alloc] initWithImage:image];
    
    imagev.frame = CGRectMake((self.frame.size.width-image.size.width)/2.0, offet, image.size.width, image.size.height);
    
    [pview addSubview:imagev];
    
    UILabel *textLabel = [[UILabel alloc] initWithFrame:CGRectZero];
    
    textLabel.text = text;
    
    textLabel.font = [self titleTextFont];
    
    textLabel.textColor = [self titleTextColor];
    
    [textLabel sizeToFit];
    
    textLabel.frame = CGRectMake((self.frame.size.width-textLabel.frame.size.width)/2.0, imagev.frame.origin.y+imagev.frame.size.height+margin, textLabel.frame.size.width, textLabel.frame.size.height);
    
    [pview addSubview:textLabel];
    
    [self addSubview:pview];
}

- (UIButton *)addRefreshBtnWithTitle:(NSString *)title refreshTarget:(id)target refreshSelect:(SEL)refreshAction {
    
    UIButton *btnRefresh = [UIButton buttonWithType:UIButtonTypeCustom];
    
    [btnRefresh setTitle:title forState:UIControlStateNormal];
    
    btnRefresh.backgroundColor = [self refreshButtonColor];
    
    [btnRefresh setTitleColor:[self refreshButtonTextColor] forState:UIControlStateNormal];
    
    btnRefresh.titleLabel.font = [self refreshButtonFont];
    
    [btnRefresh sizeToFit];
    
    CGFloat neww = btnRefresh.sqWidth +14;
    CGFloat newh = btnRefresh.sqHeight + 4;
    CGFloat bottom_margin = [SQIphonePx shareInstance].isiPhoneX?60:40;
    
    btnRefresh.frame = CGRectMake((self.sqWidth-neww)/2.0, self.sqHeight-newh-bottom_margin, neww, newh);
    
    [btnRefresh sqSetCircleRadius:10];
    [btnRefresh sqSetBorderWidth:0.5 borderColor:[self refreshButtonTextColor]];
    
    
    
    [btnRefresh addTarget:target action:refreshAction forControlEvents:UIControlEventTouchUpInside];
    
    return btnRefresh;
}

- (void)sqDisMissPlaceholdView {
    UIView *pview = [self placeHoldView];
    [pview removeFromSuperview];
}

- (UIView   *)placeHoldView {
    if (self.sq_placeHoldView) {
        [self.sq_placeHoldView.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
        return self.sq_placeHoldView;
    } else {
        UIView *pview = [[UIView alloc] initWithFrame:self.bounds];
        pview.backgroundColor = [self placeHoldBackColor];
        self.sq_placeHoldView = pview;
        return pview;
    }
}
@end
