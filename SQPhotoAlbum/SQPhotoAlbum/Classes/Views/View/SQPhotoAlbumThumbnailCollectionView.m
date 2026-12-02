//
//  SQPhotoAlbumThumbnailCollectionView.m
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/14.
//

#import "SQPhotoAlbumThumbnailCollectionView.h"
#import "SQPhotoAlbumManager.h"
#import "SQAlbumConfigure.h"

@interface SQPhotoAlbumThumbnailCollectionViewCell : UICollectionViewCell
@property (nonatomic,assign) BOOL showCornerLayer;
@property (nonatomic, strong) UIImageView        *imageView;
@end

@implementation SQPhotoAlbumThumbnailCollectionViewCell

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat space = [SQAlbumConfigure sharedConfig].lineSpace;
    _imageView.frame = CGRectMake(space, space, self.frame.size.width - space*2, self.frame.size.height - space*2);
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = UIColor.blackColor;
        _imageView = [[UIImageView alloc] init];
        _imageView.backgroundColor = UIColor.blackColor;
        _imageView.contentMode = UIViewContentModeScaleAspectFill;
        _imageView.layer.masksToBounds = YES;
        [self addSubview:_imageView];
    }
    return self;
}

@end



@interface SQPhotoAlbumThumbnailCollectionView () <UICollectionViewDelegate, UICollectionViewDataSource>

@property (nonatomic,weak) SQPhotoAlbumManager *manager;

@property (nonatomic,strong) CALayer *cornerLayer;

@end

@implementation SQPhotoAlbumThumbnailCollectionView




- (instancetype)initWithManager:(SQPhotoAlbumManager *)manager {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = [SQAlbumConfigure sharedConfig].thumbnailCellSize;
    layout.minimumLineSpacing = 0.f;
    layout.minimumInteritemSpacing = 0.f;
    self = [super initWithFrame:CGRectZero collectionViewLayout:layout];
    
    if (self) {
        self.backgroundColor = [SQAlbumConfigure sharedConfig].bottomBarColorWhileCollect;
        self.manager = manager;
        self.showsHorizontalScrollIndicator = NO;
        self.delegate = self;
        self.dataSource = self;
        [self registerClass:[SQPhotoAlbumThumbnailCollectionViewCell class] forCellWithReuseIdentifier:@"SQPhotoAlbumThumbnailCollectionViewCell"];
        
        _cornerLayer = [CALayer layer];
        _cornerLayer.borderColor = [SQAlbumConfigure sharedConfig].selectColor.CGColor;
        _cornerLayer.borderWidth = [SQAlbumConfigure sharedConfig].lineSpace;
        _cornerLayer.hidden = YES;
        _cornerLayer.frame = CGRectMake(0, 0, [SQAlbumConfigure sharedConfig].thumbnailCellSize.width, [SQAlbumConfigure sharedConfig].thumbnailCellSize.height);
        [self.layer addSublayer:_cornerLayer];
    }
    return self;
    
}

- (void)setShowIndex:(NSInteger)showIndex {
    _showIndex = showIndex;
    NSArray *selectedarr = self.manager.getSelectedCellIndexArr;
    if ([selectedarr containsObject:@(showIndex)]) {
        
        NSInteger index = [selectedarr indexOfObject:@(showIndex)];
        
        CGRect layerframe = CGRectMake([SQAlbumConfigure sharedConfig].thumbnailCellSize.width*index, 0, [SQAlbumConfigure sharedConfig].thumbnailCellSize.width, [SQAlbumConfigure sharedConfig].thumbnailCellSize.height);
        
        self.contentSize = CGSizeMake(selectedarr.count*[SQAlbumConfigure sharedConfig].thumbnailCellSize.width, [SQAlbumConfigure sharedConfig].thumbnailCellSize.height);
        [UIView animateWithDuration:.2 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
            _cornerLayer.frame = layerframe;
        } completion:^(BOOL finished) {
            if (_cornerLayer.hidden) {
                _cornerLayer.hidden = NO;
            }
            [self scrollRectToVisible:layerframe animated:YES];
        }];
        
        
        
    } else {
        _cornerLayer.hidden = YES;
    }
}


#pragma mark - UICollectionViewDataSource & UICollectionViewDelegate
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.manager.getSelectedCellIndexArr.count;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    SQPhotoAlbumThumbnailCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"SQPhotoAlbumThumbnailCollectionViewCell" forIndexPath:indexPath];
    NSInteger imageIndex = [self.manager.getSelectedCellIndexArr[indexPath.row] integerValue];
    [self.manager requestCurrentAlbumImageWithSynchronous:NO needHighQuality:YES index:imageIndex imageSize:[SQAlbumConfigure sharedConfig].thumbnailSize complete:^(UIImage * _Nullable result) {
        cell.imageView.image = result;
    }];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if (self.thumbnailDelegate && [self.thumbnailDelegate respondsToSelector:@selector(delegateOfDidSelectedThumbnailWithIndex:)]) {
        NSInteger tindex = [self.manager.getSelectedCellIndexArr[indexPath.row] integerValue];
        [self.thumbnailDelegate delegateOfDidSelectedThumbnailWithIndex:tindex];
    }
}



@end
