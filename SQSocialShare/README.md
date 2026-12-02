# SQSocialShare

[![CI Status](https://img.shields.io/travis/黄双全/SQSocialShare.svg?style=flat)](https://travis-ci.org/黄双全/SQSocialShare)
[![Version](https://img.shields.io/cocoapods/v/SQSocialShare.svg?style=flat)](https://cocoapods.org/pods/SQSocialShare)
[![License](https://img.shields.io/cocoapods/l/SQSocialShare.svg?style=flat)](https://cocoapods.org/pods/SQSocialShare)
[![Platform](https://img.shields.io/cocoapods/p/SQSocialShare.svg?style=flat)](https://cocoapods.org/pods/SQSocialShare)

## Example

所有下载数据不会重复下载

第三方应用打开:
/**
 会自动判断URL为网络文件还是本地文件
 1.如果是网络文件,先下载到本地保存到磁盘,在通过其他app打开
 2 如果是本地文件,直接通过其他app打开
 */
- (instancetype)initWithUrl:(NSURL *)url;


/** 跳转分享方法 */
- (void)presentSocialOpenWithViewController:(UIViewController *)viewController;


第三方应用分享:

/** 初始化方法 */
- (instancetype)initWithTitie:(NSString *)title
             activityImageUrl:(NSURL *)imageUrl
                      linkUrl:(NSURL *)linkUrl;


/** 跳转分享方法 */
- (void)presentSocialShareWithViewController:(UIViewController *)viewController;



To run the example project, clone the repo, and run `pod install` from the Example directory first.

## Requirements

## Installation

SQSocialShare is available through [CocoaPods](https://cocoapods.org). To install
it, simply add the following line to your Podfile:

```ruby
pod 'SQSocialShare', :git => 'http://git2.superboss.cc/erp-pda-ios-components/sqsocialshare.git'
```

## Author

黄双全, jueer.hsq@raycloud.com

## License

SQSocialShare is available under the MIT license. See the LICENSE file for more info.
