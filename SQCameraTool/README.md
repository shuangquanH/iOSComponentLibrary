# SQCameraTool

[![CI Status](https://img.shields.io/travis/黄双全/SQCameraTool.svg?style=flat)](https://travis-ci.org/黄双全/SQCameraTool)
[![Version](https://img.shields.io/cocoapods/v/SQCameraTool.svg?style=flat)](https://cocoapods.org/pods/SQCameraTool)
[![License](https://img.shields.io/cocoapods/l/SQCameraTool.svg?style=flat)](https://cocoapods.org/pods/SQCameraTool)
[![Platform](https://img.shields.io/cocoapods/p/SQCameraTool.svg?style=flat)](https://cocoapods.org/pods/SQCameraTool)

## Example

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    SWQRCodeViewController *vc = [[SWQRCodeViewController alloc] init];
    vc.delegate = self;
    self.nextvc = vc;
    [self presentViewController:vc animated:YES completion:nil];
}


- (void)delegateOfHandleWithValue:(NSString *)value {
    NSLog(@"哈哈哈哈哈扫描到条码啦:%@", value);
    [self.nextvc dismissViewControllerAnimated:YES completion:nil];
    
}
- (void)delegateOfCanNotReadFromAlbumFailed {
    NSLog(@"呜呜呜呜,打开相册失败了");
}

## Requirements

## Installation

SQCameraTool is available through [CocoaPods](https://cocoapods.org). To install
it, simply add the following line to your Podfile:

```ruby
pod 'SQCameraTool', :git => 'http://git2.superboss.cc/erp-pda-ios-components/sqcameratool.git'
```

## Author

黄双全, jueer.hsq@raycloud.com

## License

SQCameraTool is available under the MIT license. See the LICENSE file for more info.
