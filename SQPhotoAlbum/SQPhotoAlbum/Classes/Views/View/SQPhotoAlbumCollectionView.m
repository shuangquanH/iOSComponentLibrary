//
//  SQPhotoAlbumCollectionView.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumCollectionView.h"
#import "SQPhotoAlbumManager.h"
#import "SQPhotoAlbumCollectionViewCell.h"
#import "SQAlbumConfigure.h"

@interface SQPhotoAlbumCollectionView () <UICollectionViewDelegate, UICollectionViewDataSource, SQPhotoAlbumCollectionViewCellDelegate>
@property (nonatomic,weak) SQPhotoAlbumManager *manager;
@end

@implementation SQPhotoAlbumCollectionView

- (instancetype)initWithManager:(SQPhotoAlbumManager *)manager
{
    CGFloat itemW = ([SQAlbumConfigure sharedConfig].screenSize.width - ([SQAlbumConfigure sharedConfig].numberOfLine + 1) * [SQAlbumConfigure sharedConfig].lineSpace - 1) / [SQAlbumConfigure sharedConfig].numberOfLine;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(itemW, itemW);
    layout.minimumLineSpacing = [SQAlbumConfigure sharedConfig].lineSpace;
    layout.minimumInteritemSpacing = [SQAlbumConfigure sharedConfig].lineSpace;
    layout.sectionInset = UIEdgeInsetsMake([SQAlbumConfigure sharedConfig].lineSpace, [SQAlbumConfigure sharedConfig].lineSpace, [SQAlbumConfigure sharedConfig].lineSpace, [SQAlbumConfigure sharedConfig].lineSpace);
    
    self = [super initWithFrame:CGRectZero collectionViewLayout:layout];
    
    if (self) {
        self.manager = manager;
        
        self.backgroundColor = [UIColor whiteColor];
        self.showsVerticalScrollIndicator = NO;
        
        self.delegate = self;
        self.dataSource = self;
        [self registerClass:[SQPhotoAlbumCollectionViewCell class] forCellWithReuseIdentifier:@"photoCell"];
        
    }
    return self;
}
- (void)reloadCellWithIndex:(NSInteger)index {
    [self reloadItemsAtIndexPaths:@[[NSIndexPath indexPathForRow:index inSection:0]]];
}

#pragma mark - UICollectionViewDataSource & UICollectionViewDelegate
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.manager.getCurrentAlbumPhotoCounts;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    SQPhotoAlbumCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"photoCell" forIndexPath:indexPath];
    cell.delegate = self;
    cell.index = indexPath.row;
    [self.manager requestCurrentAlbumImageWithSynchronous:NO needHighQuality:YES index:indexPath.row imageSize:[SQAlbumConfigure sharedConfig].thumbnailSize complete:^(UIImage * _Nullable result) {
        cell.img = result;
    }];
    cell.isSelect = [self.manager getCellIsSelectedWithIndex:indexPath.row];
    cell.showVideoIcon = [self.manager getCellImageIsVideoWithIndex:indexPath.row];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if (self.albumCollectionDelegate&&[self.albumCollectionDelegate respondsToSelector:@selector(delegateOfSelectedIndex:)]) {
        [self.albumCollectionDelegate delegateOfSelectedIndex:indexPath.row];
    }
}

- (void)delegateOfSetCellSelected:(BOOL)selected withIndex:(NSInteger)index {
    [self.manager setCellSelected:selected withIndex:index];
}


- (void)dealloc {
    NSLog(@"collectionView已经销毁");
}

@end
