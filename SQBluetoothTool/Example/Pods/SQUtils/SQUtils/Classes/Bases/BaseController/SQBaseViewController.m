//
//  SQBaseViewController.m
//  SQAPPSTART
//
//  Created by apple on 2018/4/25.
//  Copyright © 2018年 apple. All rights reserved.
//

#import "SQBaseViewController.h"


@implementation SQBaseViewController

- (void)viewDidLoad {
    [super viewDidLoad];
}
- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
}
- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
}

- (BOOL)loginOrNot {
    return YES;
}


- (void)setNavTitleString:(NSString *)string {
    self.navigationItem.title = string;
}


- (void)pop {
    if (self.navigationController) {
        [self.navigationController popViewControllerAnimated:YES];
    }
}

- (void)popToRootVc {
    if (self.navigationController) {
        [self.navigationController popToRootViewControllerAnimated:YES];
    }
}

- (void)popToVc:(UIViewController *)vc {
    if ([self judgeViewController:vc]&&self.navigationController&&[self.navigationController.viewControllers containsObject:vc]) {
        [self.navigationController popToViewController:vc animated:YES];
    }
}

- (void)dismiss {
    [self dismissViewControllerAnimated:YES completion:nil];
}


- (void)presentVc:(UIViewController *)vc {
    [self presentVc:vc completion:nil];
}

- (void)presentVc:(UIViewController *)vc completion:(void (^)(void))completion {
    if ([self judgeViewController:vc]) {
     [self presentViewController:vc animated:YES completion:completion];
    }
}

- (void)pushVc:(UIViewController *)vc {
    if ([self judgeViewController:vc]&&self.navigationController) {
        [self.navigationController pushViewController:vc animated:YES];
    }
}

- (void)removeChildVc:(UIViewController *)childVc {
    if ([self judgeViewController:childVc]) {
        [childVc.view removeFromSuperview];
        [childVc willMoveToParentViewController:nil];
        [childVc removeFromParentViewController];
    }
}

- (void)addChildVc:(UIViewController *)childVc {
    if ([self judgeViewController:childVc]) {
        [childVc willMoveToParentViewController:self];
        [self addChildViewController:childVc];
        [self.view addSubview:childVc.view];
        childVc.view.frame = self.view.bounds;
    }
}
- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    NSLog(@"【【【控制器:[%@]--已经销毁了】】】", self);
}

- (BOOL)judgeViewController:(UIViewController *)viewController {
    Class vcClass = [UIViewController class];
    if ([viewController isKindOfClass:vcClass]) {
        return YES;
    } else {
        return NO;
    }
}



- (void)addLeftBarbuttonItemIsImage:(BOOL)isImage title:(NSString *)title selector:(SEL)selector {
    UIBarButtonItem *item = [self creatBarbuttonItemIsImage:isImage isLeft:YES title:title selector:selector];
    self.navigationItem.leftBarButtonItem = item;
}
- (void)addRightBarbuttonItemIsImage:(BOOL)isImage title:(NSString *)title selector:(SEL)selector {
    UIBarButtonItem *item = [self creatBarbuttonItemIsImage:isImage isLeft:NO title:title selector:selector];
    self.navigationItem.rightBarButtonItem = item;
}
- (UIBarButtonItem *)creatBarbuttonItemIsImage:(BOOL)isImage isLeft:(BOOL)left title:(NSString *)title selector:(SEL)selector {
    UIButton *barButton = [[UIButton alloc] initWithFrame:CGRectMake(0, 0, 40, 40)];
    if (left) {
        barButton.imageEdgeInsets = UIEdgeInsetsMake(0, -15, 0, 0);
    } else {
        barButton.imageEdgeInsets = UIEdgeInsetsMake(0, 0, 0, -15);
    }
    if (isImage) {
        [barButton setImage:[UIImage imageNamed:title] forState:UIControlStateNormal];
    } else {
        [barButton setTitle:title forState:UIControlStateNormal];
        [barButton setTitleColor:[UIColor redColor] forState:UIControlStateNormal];
        barButton.titleLabel.font = [UIFont systemFontOfSize:14];
    }
    [barButton addTarget:self action:selector forControlEvents:UIControlEventTouchUpInside];
    UIBarButtonItem *barButtonItem = [[UIBarButtonItem alloc] initWithCustomView:barButton];
    return barButtonItem;
}

- (void)hiddenStatusBar:(BOOL)hidden {
    [[UIApplication sharedApplication] setStatusBarHidden:hidden animated:YES];
}

@end
