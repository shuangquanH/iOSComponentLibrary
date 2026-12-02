//
//  SQSocialShareActivity.m
//  SQSocialShare_Example
//
//  Created by 爵耳 on 2021/7/21.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQSocialShareActivity.h"

@implementation SQSocialShareActivity {
    NSString *_title;
    UIImage *_image;
    NSURL   *_url;
}


- (instancetype)initWithTitie:(NSString *)title
            activityImage:(UIImage *)image
                          url:(NSURL *)url {
    
    if(self == [super init]){
        _title = title;
        _image = image;
        _url = url;
    }
    return self;
    
}

+ (UIActivityCategory)activityCategory{
    // 决定在UIActivityViewController中显示的位置，最上面是AirDrop，中间是Share，下面是Action
    return UIActivityCategoryAction;
}

- (NSString *)activityTitle {
    return _title;
}

- (UIImage *)activityImage {
    return _image;
}


- (NSURL *)activityUrl{
    return _url;
}

- (BOOL)canPerformWithActivityItems:(NSArray *)activityItems {
    if (activityItems.count > 0) {
        return YES;
    }
    return NO;
}

//准备分享所进行的方法，通常在这个方法里面，把item中的东西保存下来,items就是要传输的数据
- (void)prepareWithActivityItems:(NSArray *)activityItems {
     NSLog(@"准备开始分享");
}

// if no view controller, this method is called. call activityDidFinish when done. default calls
- (void)performActivity {
    //用safari打开网址
    [[UIApplication sharedApplication] openURL:_url];
    //这里就可以关联外面的app进行分享操作了
    //也可以进行一些数据的保存等操作
    //操作的最后必须使用下面方法告诉系统分享结束了
    [self activityDidFinish:YES];
}

- (void)dealloc {
    NSLog(@"分享activity已经销毁");
}

@end
