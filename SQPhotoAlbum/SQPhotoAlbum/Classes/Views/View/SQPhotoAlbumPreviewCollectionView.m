//
//  SQPhotoAlbumPreviewCollectionView.m
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/14.
//

#import "SQPhotoAlbumPreviewCollectionView.h"

#import "SQPhotoAlbumManager.h"

#import "SQAlbumConfigure.h"

#import "SQPhotoPreviewCollectionViewCell.h"

#import "SQPhotoAlbumVideoPlayer.h"

@interface SQPhotoAlbumPreviewCollectionView () <UICollectionViewDelegate, UICollectionViewDataSource>

@property (nonatomic,weak) SQPhotoAlbumManager *manager;

@property (nonatomic,strong) SQPhotoAlbumVideoPlayer *player;

@end

@implementation SQPhotoAlbumPreviewCollectionView

- (instancetype)initWithManager:(SQPhotoAlbumManager *)manager {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake([UIScreen mainScreen].bounds.size.width, [UIScreen mainScreen].bounds.size.height-[SQAlbumConfigure sharedConfig].navigationBarHeight-[SQAlbumConfigure sharedConfig].tabViewHeight);
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.minimumLineSpacing = 0.f;
    layout.minimumInteritemSpacing = 0.f;
    self = [super initWithFrame:CGRectZero collectionViewLayout:layout];
    
    if (self) {
        self.manager = manager;
        self.showsHorizontalScrollIndicator = NO;
        self.delegate = self;
        self.dataSource = self;
        self.pagingEnabled = YES;
        [self registerClass:[SQPhotoPreviewCollectionViewCell class] forCellWithReuseIdentifier:@"SQPhotoPreviewCollectionViewCell"];
    }
    return self;
    
}

- (void)scrollToIndex:(NSInteger)index {
    [UIView animateWithDuration:.2 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        self.contentOffset = CGPointMake(index*self.frame.size.width, 0);
    } completion:nil];
}

#pragma mark - UICollectionViewDataSource & UICollectionViewDelegate
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.manager.getCurrentAlbumPhotoCounts;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    SQPhotoPreviewCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"SQPhotoPreviewCollectionViewCell" forIndexPath:indexPath];
    [self.manager requestCurrentAlbumImageWithSynchronous:NO needHighQuality:YES index:indexPath.row imageSize:[SQAlbumConfigure sharedConfig].perviewSize complete:^(UIImage * _Nullable result) {
        cell.image = result;
    }];
    
    cell.playImage = [self.manager getCellImageIsVideoWithIndex:indexPath.row]?[[SQAlbumConfigure sharedConfig] iconImageName:@"sq_video_play"]:nil;
    
    return cell;
}
- (void)collectionView:(UICollectionView *)collectionView didEndDisplayingCell:(SQPhotoPreviewCollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath {
    [cell cleanCell];
    [_player removeFromSuperview];
    [_player stop];
}
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    SQPhotoPreviewCollectionViewCell *cell = (SQPhotoPreviewCollectionViewCell *)[collectionView cellForItemAtIndexPath:indexPath];
    
    if ([self.manager getCellImageIsVideoWithIndex:indexPath.row]) {
        __weak typeof(self) weakSelf = self;
        [self.manager requestVideoNeedHighQuality:YES index:indexPath.row complete:^(NSURL * _Nullable result) {
            [weakSelf.player playInContainer:cell url:result];
        }];
    }
}

#pragma mark - UIScrollViewDelegate
- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    [NSObject cancelPreviousPerformRequestsWithTarget:self];
    [self performSelector:@selector(scrollViewDidEndScrollingAnimation:) withObject:nil afterDelay:0.1];
}
- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView {
    NSInteger index = self.contentOffset.x/self.frame.size.width;
    if (self.scrollDelegate && [self.scrollDelegate respondsToSelector:@selector(delegateOfScrolledToIndex:)]) {
        [self.scrollDelegate delegateOfScrolledToIndex:index];
    }
}


- (SQPhotoAlbumVideoPlayer *)player {
    if (!_player) {
        _player = [[SQPhotoAlbumVideoPlayer alloc] init];
    }
    return _player;
}

@end
