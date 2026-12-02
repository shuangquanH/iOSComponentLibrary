//
//  SQPhotoAlbumBaseViewsController.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/1.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumBaseViewsController.h"

@interface SQPhotoAlbumBaseViewsController ()
@end

@implementation SQPhotoAlbumBaseViewsController
- (instancetype)initWithManager:(SQPhotoAlbumManager *)manager {
    self = [super init];
    if (self) {
        self.manager = manager;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
}

- (void)actionOfCloseWithoutAnimation:(BOOL)animation {
    [self.navigationController dismissViewControllerAnimated:!animation completion:nil];
}
- (void)actionOfPopWithoutAnimation:(BOOL)animation {
    [self.navigationController popViewControllerAnimated:!animation];
}

- (void)setLeftBarButtonWithText:(NSString *)text target:(id)target selecter:(SEL)selecter {
    self.navigationItem.leftBarButtonItem = [self creatBarButtonItemWithText:text target:target selecter:selecter];
}

- (void)setLeftBarButtonWithImage:(UIImage *)image target:(id)target selecter:(SEL)selecter {
    self.navigationItem.leftBarButtonItem = [self creatBarButtonItemWithImage:image edgeInsets:UIEdgeInsetsMake(0, 0, 0, 0) target:target selecter:selecter];
}
- (void)setRightBarButtonWithText:(NSString *)text target:(id)target selecter:(SEL)selecter {
    self.navigationItem.rightBarButtonItem = [self creatBarButtonItemWithText:text target:target selecter:selecter];
}

- (void)setLeftBarButtonWithImage:(UIImage *)image edgeInsets:(UIEdgeInsets)insets target:(id)target selecter:(SEL)selecter {
    self.navigationItem.leftBarButtonItem = [self creatBarButtonItemWithImage:image edgeInsets:UIEdgeInsetsMake(0, 0, 0, 0) target:target selecter:selecter];
}
- (void)setRightBarButtonWithImage:(UIImage *)image target:(id)target selecter:(SEL)selecter {
    self.navigationItem.rightBarButtonItem = [self creatBarButtonItemWithImage:image edgeInsets:UIEdgeInsetsMake(0, 0, 0, 0) target:target selecter:selecter];
}

- (void)setRightBarButtonWithImage:(UIImage *)image edgeInsets:(UIEdgeInsets)insets target:(id)target selecter:(SEL)selecter {
    self.navigationItem.rightBarButtonItem = [self creatBarButtonItemWithImage:image edgeInsets:insets target:target selecter:selecter];
}


- (UIBarButtonItem *)creatBarButtonItemWithImage:(UIImage *)image target:(id)target selecter:(SEL)selecter {
    return [self creatBarButtonItemWithImage:image edgeInsets:UIEdgeInsetsMake(0, 0, 0, 0) target:target selecter:selecter];
}
- (UIBarButtonItem *)creatBarButtonItemWithText:(NSString *)text target:(id)target selecter:(SEL)selecter {
    UIBarButtonItem *buttonItem = [[UIBarButtonItem alloc] initWithTitle:text style:UIBarButtonItemStylePlain target:target action:selecter];
    return buttonItem;
}
- (UIBarButtonItem *)creatBarButtonItemWithImage:(UIImage *)image edgeInsets:(UIEdgeInsets)insets target:(id)target selecter:(SEL)selecter {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    button.imageEdgeInsets = insets;
    [button setImage:image forState:UIControlStateNormal];
    [button addTarget:target action:selecter forControlEvents:UIControlEventTouchUpInside];
    UIBarButtonItem *buttonItem = [[UIBarButtonItem alloc] initWithCustomView:button];
    return buttonItem;
}

- (void)dealloc
{
    NSLog(@"%@已经销毁", self);
}


@end
