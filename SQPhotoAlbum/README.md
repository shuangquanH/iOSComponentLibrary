# SQPhotoAlbum

[![CI Status](https://img.shields.io/travis/黄双全/SQPhotoAlbum.svg?style=flat)](https://travis-ci.org/黄双全/SQPhotoAlbum)
[![Version](https://img.shields.io/cocoapods/v/SQPhotoAlbum.svg?style=flat)](https://cocoapods.org/pods/SQPhotoAlbum)
[![License](https://img.shields.io/cocoapods/l/SQPhotoAlbum.svg?style=flat)](https://cocoapods.org/pods/SQPhotoAlbum)
[![Platform](https://img.shields.io/cocoapods/p/SQPhotoAlbum.svg?style=flat)](https://cocoapods.org/pods/SQPhotoAlbum)

1.面向对象,即用即销毁
2.高性能低功耗高流畅度
3.相册\图片选择
4.图片编辑
5.拍摄照片录制视频
6.图像处理(保存相册\压缩)




## Example

To run the example project, clone the repo, and run `pod install` from the Example directory first.

/** 图片选择器实例 */
- (SQPhotoAlbum *)albun {
    if (!_albun) {
        _albun = [[SQPhotoAlbum alloc] init];
        _albun.isIncludeVideo = YES;
        _albun.allowTakeVideo = YES;
        _albun.maxSelectCount = 9;
        _albun.numberOfLine = 4;
    }
    return _albun;
}

/** 选择图片媒体 */
- (void)actionOfGetPhotosBySystem:(UIButton *)sender {
    [self.albun presentAlbumViewControllerWithDelegate:self];
}
/** 图片选择代理 */
- (void)delegateOfSelectedData:(NSArray *)data {
    NSLog(@"获取到图片或者视频:%@", data);
}



## Requirements
1.plist文件中需要添加相册权限:Privacy - Photo Library Usage Description,否则无法使用
2.plist文件中需要添加相机权限:Privacy - Camera Usage Description,否则无法拍摄视频图像
3.plist文件中需要添加麦克风权限:Privacy - Microphone Usage Description,否则录制的视频没有声音

## Installation

SQPhotoAlbum is available through [CocoaPods](https://cocoapods.org). To install
it, simply add the following line to your Podfile:

```ruby
pod 'SQPhotoAlbum', :git => 'http://git2.superboss.cc/erp-pda-ios-components/sqphotoalbum.git'
```

## Author

黄双全, jueer.hsq@raycloud.com

## License

SQPhotoAlbum is available under the MIT license. See the LICENSE file for more info.
