//
//  SQPhotoListViewController.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoListViewController.h"
#import "SQAlbumConfigure.h"

#import "SQPhotoAlbumPemValView.h"
#import "SQPhotoAlbumCollectionView.h"
#import "SQPhotoAlbumCollectionViewCell.h"
#import "SQPhotoAlbumPerViewTab.h"
#import "SQPhotoPreviewViewController.h"
#import "SQPhotoAlbumCameraViewController.h"


@interface SQPhotoListViewController ()

<SQPhotoAlbumPemValViewDelegate,
SQPhotoAlbumManagerDelegate,
SQPhotoAlbumCollectionViewDelegate,
SQPhotoAlbumPerViewTabDelegate>

@property (nonatomic,strong) SQPhotoAlbumPemValView *pemValView;

@property (nonatomic,strong) SQPhotoAlbumCollectionView *collectionView;

@property (nonatomic,strong) SQPhotoAlbumPerViewTab *perViewTab;

@end

@implementation SQPhotoListViewController


- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.collectionView reloadData];
    self.perViewTab.showOriginal = [SQAlbumConfigure sharedConfig].needHighQuality;
}

- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    _pemValView.frame = self.view.bounds;
    _collectionView.frame = self.view.bounds;
    _perViewTab.frame = CGRectMake(0, self.view.bounds.size.height-[SQAlbumConfigure sharedConfig].tabViewHeight, self.view.bounds.size.width, [SQAlbumConfigure sharedConfig].tabViewHeight);
}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.manager.delegate = self;
    //判断是否有开启相册权限
    if (self.manager.getAlbumPermission==Correct) {
        [self setupCollectionView];
        
    } else {
        self.pemValView = [[SQPhotoAlbumPemValView alloc] init];
        self.pemValView.delegate = self;
        [self.view addSubview:self.pemValView];
        [self configurePemValView];
    }
    [self configureLeftNavigationItem];
}

- (void)configureLeftNavigationItem {
    if (self.manager.getAlbumPermission == Correct) {
        [self setLeftBarButtonWithText:@"相册" target:self.navigationController selecter:@selector(popViewControllerAnimated:)];
    } else {
        [self setLeftBarButtonWithText:@"取消" target:self selecter:@selector(actionOfCancel)];
    }
    UIBarButtonItem *cancelItem = [self creatBarButtonItemWithText:@"取消" target:self selecter:@selector(actionOfCloseWithoutAnimation:)];
    UIBarButtonItem *takePicItem = [self creatBarButtonItemWithImage:[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_record_camera"]  edgeInsets:UIEdgeInsetsMake(10, 20, 10, 0) target:self selecter:@selector(actionOfTakePicture)];
    self.navigationItem.rightBarButtonItems = @[cancelItem, takePicItem];
}

- (void)actionOfCancel {
    [self.navigationController dismissViewControllerAnimated:YES completion:nil];
}

- (void)setupCollectionView {
    self.navigationItem.title = self.manager.getCurrentAlbumTitle;
    _collectionView = [[SQPhotoAlbumCollectionView alloc] initWithManager:self.manager];
    _collectionView.contentInset = UIEdgeInsetsMake(0, 0, 49, 0);
    _collectionView.albumCollectionDelegate = self;
    [self.view addSubview:_collectionView];
    
    _perViewTab = [[SQPhotoAlbumPerViewTab alloc] init];
    _perViewTab.delegate = self;
    _perViewTab.imgCount = [self.manager.getSelectedCellIndexArr count];
    [self.view addSubview:_perViewTab];
}


- (void)configurePemValView {
    if (self.manager.getAlbumPermission == NoRequest) {
        self.pemValView.image = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_auth_lock"];
        self.pemValView.buttonTitle = @"点击开启相册权限以获取照片";
    } else if (self.manager.getAlbumPermission == NoPass) {
        self.pemValView.image = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_auth_lock"];
        self.pemValView.buttonTitle = @"请去设置开启相册权限以获取照片";
    }
}


#pragma mark Actions:
- (void)actionOfTakePicture {
    SQPhotoAlbumCameraViewController *camera = [[SQPhotoAlbumCameraViewController alloc] initWithManager:self.manager];
    [self.navigationController pushViewController:camera animated:YES];
}


#pragma mark delegates:
/** SQPhotoAlbumManagerDelegate */
- (void)requestPermissionType:(SQPhotoAlbumHardwareType)pertype Success:(BOOL)result {
    if (result) {
        [self.pemValView removeFromSuperview];
        self.pemValView = nil;
        [self setupCollectionView];
    } else {
        [self configurePemValView];
    }
    [self configureLeftNavigationItem];
}

- (void)delegateOfCurrentAlbumChanged {
    NSLog(@"默认相册改变了");
}
- (void)delegateOfFullSelectedWithIndex:(NSInteger)index {
    [self.collectionView reloadCellWithIndex:index];
}
- (void)delegateOfSelectedIndexArrChanged:(NSArray *)arr {
    self.perViewTab.imgCount = arr.count;
}

/** 权限view点击代理 */
- (void)delegateOfRequestAction {
    if (self.manager.getAlbumPermission == NoRequest) {
        [self.manager requestAlbumPermission];
    } else if (self.manager.getAlbumPermission == NoPass) {
        [self.manager openSettingForAlbumPermission];
        [self actionOfCloseWithoutAnimation:YES];
    }
}



/** collectionView点击代理 */
- (void)delegateOfSelectedIndex:(NSInteger)index {
    NSLog(@"点击了cell：%ld", index);
    SQPhotoPreviewViewController *pre = [[SQPhotoPreviewViewController alloc] initWithManager:self.manager];
    pre.currentIndex = index;
    [self.navigationController pushViewController:pre animated:YES];
}



/** 底部预览、原图按钮视图代理 */
- (void)delegateOfShowPerViewOrEdit {
    NSLog(@"预览图片");
    SQPhotoPreviewViewController *pre = [[SQPhotoPreviewViewController alloc] initWithManager:self.manager];
    pre.currentIndex = [self.manager.getSelectedCellIndexArr.firstObject integerValue];
    [self.navigationController pushViewController:pre animated:YES];
}
- (void)delegateOfGetOriginal:(BOOL)getOriginal {
    [SQAlbumConfigure sharedConfig].needHighQuality = getOriginal;
    if (getOriginal) {
        NSLog(@"显示原图");
    } else {
        NSLog(@"不显示原图");
    }
}
- (void)delegateOfConfirmed {
    [self.manager confirmSelectedComplete:^(BOOL result) {
        [self dismissViewControllerAnimated:YES completion:nil];
    }];
}



@end
