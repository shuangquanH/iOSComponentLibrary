//
//  SQPhotoAlbumViewsPresenter.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/25.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumViewsPresenter.h"

#import "SQPhotoAlbumManager.h"

#import "SQAlbumConfigure.h"

#import "SQPhotoAlbumViewController.h"

#import "SQPhotoListViewController.h"


@interface SQPhotoAlbumNavigationController : UINavigationController
@property (nonatomic,weak) SQPhotoAlbumManager *manager;
@end


@implementation SQPhotoAlbumNavigationController
- (instancetype)initWithRootViewController:(UIViewController *)rootViewController manager:(SQPhotoAlbumManager *)manager {
    self = [super initWithRootViewController:rootViewController];
    if (self) {
        self.manager = manager;
        self.navigationBar.barTintColor = [SQAlbumConfigure sharedConfig].naviBgColor;
        self.navigationBar.tintColor = [SQAlbumConfigure sharedConfig].naviTitleColor;
        self.navigationBar.titleTextAttributes = @{NSForegroundColorAttributeName:[SQAlbumConfigure sharedConfig].naviTitleColor};
    }
    return self;
}

@end




@interface SQPhotoAlbumViewsPresenter()

@property (nonatomic,weak) SQPhotoAlbumManager *manager;

@end

@implementation SQPhotoAlbumViewsPresenter

- (instancetype)initWihtManager:(SQPhotoAlbumManager *)manager {
    self = [super init];
    if (self) {
        self.manager = manager;
    }
    return self;
}


- (void)presentAlbumViewController {
    
    SQPhotoAlbumViewController *albumViewController = [[SQPhotoAlbumViewController alloc] initWithManager:self.manager];
    
    SQPhotoAlbumNavigationController *navigationController = [[SQPhotoAlbumNavigationController alloc] initWithRootViewController:albumViewController manager:self.manager];
    
    SQPhotoListViewController *photoListViewController = [[SQPhotoListViewController alloc] initWithManager:self.manager];
    
    [navigationController pushViewController:photoListViewController animated:NO];
    
    navigationController.modalPresentationStyle = UIModalPresentationFullScreen;
    
    [[UIApplication sharedApplication].keyWindow.rootViewController dismissViewControllerAnimated:YES completion:nil];
    [[UIApplication sharedApplication].keyWindow.rootViewController presentViewController:navigationController animated:YES completion:nil];
}

@end
