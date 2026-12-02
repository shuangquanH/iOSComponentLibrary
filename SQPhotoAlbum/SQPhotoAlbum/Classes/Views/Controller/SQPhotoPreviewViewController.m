//
//  SQPhotoPreviewViewController.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/7/5.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoPreviewViewController.h"

#import "SQPhotoAlbumPreviewCollectionView.h"

#import "SQPhotoAlbumPerViewTab.h"

#import "SQAlbumConfigure.h"

#import "SQPhotoAlbumThumbnailCollectionView.h"

#import "SQPhotoAlbumEditerViewController.h"


@interface SQPhotoPreviewViewController ()
<
UIScrollViewDelegate,
UIGestureRecognizerDelegate,
SQPhotoAlbumPerViewTabDelegate,
SQPhotoAlbumPreviewCollectionViewDelegate,
SQPhotoAlbumThumbnailCollectionViewDelegate,
SQPhotoAlbumEditerViewControllerDelegate
>
@property (nonatomic,strong) UIButton *selectedButton;
@property (nonatomic,strong) SQPhotoAlbumPreviewCollectionView *previewCollectionView;
@property (nonatomic,strong) SQPhotoAlbumPerViewTab *perViewTab;
@property (nonatomic,strong) SQPhotoAlbumThumbnailCollectionView *thumCollectionView;
@property (nonatomic,assign) NSInteger showIndex;
@end

@implementation SQPhotoPreviewViewController



- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    //collectionview
    _previewCollectionView.frame = CGRectMake(0, [SQAlbumConfigure sharedConfig].navigationBarHeight, [UIScreen mainScreen].bounds.size.width, [UIScreen mainScreen].bounds.size.height-[SQAlbumConfigure sharedConfig].navigationBarHeight-[SQAlbumConfigure sharedConfig].tabViewHeight);
    _previewCollectionView.contentOffset = CGPointMake(self.view.frame.size.width*_currentIndex, 0);
    
    //底部功能视图
    _perViewTab.frame = CGRectMake(0, self.view.bounds.size.height-[SQAlbumConfigure sharedConfig].tabViewHeight, self.view.bounds.size.width, [SQAlbumConfigure sharedConfig].tabViewHeight);
    
    //thumCollectionView
    if (self.manager.getSelectedCellIndexArr.count > 0) {
        _thumCollectionView.frame = CGRectMake(0, _perViewTab.frame.origin.y-[SQAlbumConfigure sharedConfig].thumbnailCellSize.height, self.view.frame.size.width, [SQAlbumConfigure sharedConfig].thumbnailCellSize.height);
    } else {
        _thumCollectionView.frame = CGRectMake(0, self.view.frame.size.height, self.view.frame.size.width, [SQAlbumConfigure sharedConfig].thumbnailCellSize.height);
    }
    
}


- (void)viewDidLoad {
    [super viewDidLoad];
    [self creatNavigationBarSelectButton];
    [self creatPerviewCollectionView];
    [self creatPerviewThumbnailCollectionView];
    [self creatPerviewTabbarView];
}


- (void)creatNavigationBarSelectButton {
    self.selectedButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.selectedButton.frame = CGRectMake(0, 0, 21, 21);
    self.selectedButton.layer.masksToBounds = YES;
    self.selectedButton.layer.cornerRadius = 10.5;
    [self.selectedButton addTarget:self action:@selector(actionOfSelected) forControlEvents:UIControlEventTouchUpInside];
    UIImage *selectedIcon = [[SQAlbumConfigure sharedConfig] iconImageName:@"sq_photo_select"];
    [self.selectedButton setImage:selectedIcon forState:UIControlStateNormal];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:self.selectedButton];
}

- (void)actionOfSelected {
    if (self.selectedButton.backgroundColor == UIColor.clearColor) {
        [self.manager setCellSelected:YES withIndex:_showIndex];
        self.selectedButton.backgroundColor = [SQAlbumConfigure sharedConfig].selectColor;
    } else {
        [self.manager setCellSelected:NO withIndex:_showIndex];
        self.selectedButton.backgroundColor = UIColor.clearColor;
    }
    _perViewTab.imgCount = [self.manager.getSelectedCellIndexArr count];
    
    if (_perViewTab.imgCount>0) {
        [UIView animateWithDuration:.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
            _thumCollectionView.frame = CGRectMake(0, _perViewTab.frame.origin.y-[SQAlbumConfigure sharedConfig].thumbnailCellSize.height, self.view.frame.size.width, [SQAlbumConfigure sharedConfig].thumbnailCellSize.height);
        } completion:^(BOOL finished) {
            [_thumCollectionView reloadData];
            _thumCollectionView.showIndex = _showIndex;
        }];
    }
    
    if (_perViewTab.imgCount<1) {
        [UIView animateWithDuration:.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
            _thumCollectionView.frame = CGRectMake(0, self.view.frame.size.height, self.view.frame.size.width, [SQAlbumConfigure sharedConfig].thumbnailCellSize.height);
        } completion:nil];
    }
    
}


- (void)creatPerviewCollectionView {
    _previewCollectionView = [[SQPhotoAlbumPreviewCollectionView alloc] initWithManager:self.manager];
    _previewCollectionView.scrollDelegate = self;
    [self.view addSubview:_previewCollectionView];
}


- (void)creatPerviewTabbarView {
    _perViewTab = [[SQPhotoAlbumPerViewTab alloc] init];
    _perViewTab.showEdit = [SQAlbumConfigure sharedConfig].canClip;
    _perViewTab.delegate = self;
    _perViewTab.imgCount = [self.manager.getSelectedCellIndexArr count];
    _perViewTab.showOriginal = [SQAlbumConfigure sharedConfig].needHighQuality;
    [self.view addSubview:_perViewTab];
}


- (void)creatPerviewThumbnailCollectionView {
    _thumCollectionView = [[SQPhotoAlbumThumbnailCollectionView alloc] initWithManager:self.manager];
    _thumCollectionView.thumbnailDelegate = self;
    [self.view addSubview:_thumCollectionView];
}


#pragma mark: delegates
//缩略图代理
- (void)delegateOfDidSelectedThumbnailWithIndex:(NSInteger)index {
    [_previewCollectionView scrollToIndex:index];
}
/** collectionview代理 */
- (void)delegateOfScrolledToIndex:(NSInteger)index {
    _showIndex = index;
    _thumCollectionView.showIndex = index;
    
    if ([self.manager getCellIsSelectedWithIndex:index]) {
        self.selectedButton.backgroundColor = [SQAlbumConfigure sharedConfig].selectColor;
    } else {
        self.selectedButton.backgroundColor = UIColor.clearColor;
    }
    
    BOOL video = [self.manager getCellImageIsVideoWithIndex:index];
    if ([SQAlbumConfigure sharedConfig].canClip&&!video) {
        _perViewTab.showEdit = YES;
    } else {
        _perViewTab.showEdit = NO;
    }
}


/** 编辑 */
- (void)delegateOfShowPerViewOrEdit {
    //显示loading......
    [self.manager requestCurrentAlbumImageWithSynchronous:NO needHighQuality:YES index:self.showIndex imageSize:[SQAlbumConfigure sharedConfig].perviewSize complete:^(UIImage * _Nullable result) {
        SQPhotoAlbumEditerViewController *next = [[SQPhotoAlbumEditerViewController alloc] initWithManager:self.manager];
        next.modalPresentationStyle = UIModalPresentationFullScreen;
        next.image = result;
        next.delegate = self;
        [self presentViewController:next animated:NO completion:nil];
    }];
}

/** 点击原图*/
- (void)delegateOfGetOriginal:(BOOL)getOriginal {
    [SQAlbumConfigure sharedConfig].needHighQuality = getOriginal;
    if (getOriginal) {
        if (![self.manager getCellIsSelectedWithIndex:_showIndex]) {
            [self actionOfSelected];
        }
    }
}

/** 确认选择 */
- (void)delegateOfConfirmed {
    [self.manager confirmSelectedComplete:^(BOOL result) {
        [self dismissViewControllerAnimated:YES completion:nil];
    }];
}

/** 编辑图片完成代理 */
- (void)delegateOfConfirmWithData:(UIImage *)result {
    __weak typeof(self) weakSelf = self;
    if ([self.manager getCellIsSelectedWithIndex:self.showIndex]) {
        [self.manager setCellSelected:NO withIndex:self.showIndex];
    }
    [self.manager savePhotoOrVideoIntoCollection:result complete:^(BOOL result) {
        if (result) {
            weakSelf.thumCollectionView.frame = CGRectMake(0, _perViewTab.frame.origin.y-[SQAlbumConfigure sharedConfig].thumbnailCellSize.height, self.view.frame.size.width, [SQAlbumConfigure sharedConfig].thumbnailCellSize.height);
            
            [weakSelf.previewCollectionView reloadData];
            [weakSelf.thumCollectionView reloadData];
            weakSelf.perViewTab.imgCount = [weakSelf.manager getSelectedCellIndexArr].count;
            weakSelf.previewCollectionView.contentOffset = CGPointMake(0, 0);
        } else {
            NSLog(@"保存失败了...");
        }
    }];
    
}

@end
