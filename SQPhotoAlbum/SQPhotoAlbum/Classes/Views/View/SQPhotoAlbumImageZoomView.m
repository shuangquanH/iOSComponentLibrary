//
//  SQPhotoAlbumImageZoomView.m
//  SQPhotoAlbum
//
//  Created by 爵耳 on 2021/7/16.
//

#import "SQPhotoAlbumImageZoomView.h"

@interface SQPhotoAlbumImageZoomView () <UIScrollViewDelegate>

@property (nonatomic,assign) BOOL isMoving;

@property (nonatomic,strong) UITapGestureRecognizer *doubleTapGesture;

@end

@implementation SQPhotoAlbumImageZoomView


- (instancetype)init
{
    self = [super init];
    if (self) {
        [self configure];
    }
    return self;
}

- (void)setFrame:(CGRect)frame {
    [super setFrame:frame];
    self.imageView.frame = self.bounds;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.imageView.frame = self.bounds;
        [self configure];
    }
    return self;
}

- (void)configure {
    self.delegate = self;
    self.clipsToBounds = NO;
    if (@available(iOS 11.0, *)) {
        self.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }
    self.maximumZoomScale = MAXFLOAT;
    self.minimumZoomScale = 1;
    self.showsVerticalScrollIndicator = NO;
    self.showsHorizontalScrollIndicator = NO;
    [self addSubview:self.imageView];
    
    [self addGestureRecognizer:self.doubleTapGesture];
}

#pragma mark - Getter
- (UIImageView *)imageView {
    if (!_imageView) {
        _imageView = [[UIImageView alloc] initWithFrame:self.bounds];
        _imageView.contentMode = UIViewContentModeScaleAspectFit;
        _imageView.userInteractionEnabled = YES;
    }
    return _imageView;
}
- (BOOL)isMoving {
    if (!self.isDecelerating && !self.isZooming && !self.isZoomBouncing && !self.isDragging) {
        return YES;
    }else {
        return NO;
    }
}
- (UITapGestureRecognizer *)doubleTapGesture {
    if (!_doubleTapGesture) {
        _doubleTapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleDoubleTap:)];
        _doubleTapGesture.numberOfTapsRequired = 2;
        _doubleTapGesture.numberOfTouchesRequired = 1;
    }
    return _doubleTapGesture;
}
#pragma mark - Events
- (void)handleDoubleTap:(UITapGestureRecognizer *)sender {
    if (self.zoomScale>1.0) {
        [self setZoomScale:1.0 animated:YES];
    } else {
        [self setZoomScale:2.0 animated:YES];
    }
}
#pragma mark - Setter
- (void)setImage:(UIImage *)image {
    _image = image;
    self.imageView.image = image;
}

#pragma mark - UIScrollViewDelegate
- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
}
- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    if (!self.isMoving) {
        if ([self.zoomViewDelegate respondsToSelector:@selector(zoomViewDidBeginMoveImage:)]) {
            [self.zoomViewDelegate zoomViewDidBeginMoveImage:self];
        }
    }
}
- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    if (!decelerate) {
        if (self.isMoving ) {
            if ([self.zoomViewDelegate respondsToSelector:@selector(zoomViewDidEndMoveImage:)]) {
                [self.zoomViewDelegate zoomViewDidEndMoveImage:self];
            }
        }
    }
}
//结束减速
- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    if (self.isMoving ) {
        if ([self.zoomViewDelegate respondsToSelector:@selector(zoomViewDidEndMoveImage:)]) {
            [self.zoomViewDelegate zoomViewDidEndMoveImage:self];
        }
    }
}

//返回缩放视图
- (UIView *)viewForZoomingInScrollView:(UIScrollView *)scrollView {
    return self.imageView;
}
//开始缩放
- (void)scrollViewWillBeginZooming:(UIScrollView *)scrollView withView:(UIView *)view{
    if (!self.isMoving) {
        if ([self.zoomViewDelegate respondsToSelector:@selector(zoomViewDidBeginMoveImage:)]) {
            [self.zoomViewDelegate zoomViewDidBeginMoveImage:self];
        }
    }
}
//结束缩放
- (void)scrollViewDidEndZooming:(UIScrollView *)scrollView withView:(UIView *)view atScale:(CGFloat)scale{
    if (self.isMoving ) {
        if ([self.zoomViewDelegate respondsToSelector:@selector(zoomViewDidEndMoveImage:)]) {
            [self.zoomViewDelegate zoomViewDidEndMoveImage:self];
        }
    }
}
//缩放中
- (void)scrollViewDidZoom:(UIScrollView *)scrollView {
    if (scrollView.isZooming || scrollView.isZoomBouncing) {
        // 延中心点缩放
        CGRect rect = CGRectApplyAffineTransform(scrollView.frame, scrollView.transform);
        CGFloat offsetX = (rect.size.width > scrollView.contentSize.width) ? ((rect.size.width - scrollView.contentSize.width) * 0.5) : 0.0;
        CGFloat offsetY = (rect.size.height > scrollView.contentSize.height) ? ((rect.size.height - scrollView.contentSize.height) * 0.5) : 0.0;
        self.imageView.center = CGPointMake(scrollView.contentSize.width * 0.5 + offsetX, scrollView.contentSize.height * 0.5 + offsetY);
    }
}


@end
