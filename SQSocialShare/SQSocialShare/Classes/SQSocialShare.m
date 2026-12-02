//
//  SQSocialShare.m
//  SQSocialShare_Example
//
//  Created by 爵耳 on 2021/7/21.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQSocialShare.h"
#import "SQSocialShareActivity.h"
#import "SQSocialUnits.h"

@interface SQSocialShare ()
@property (nonatomic,strong) SQSocialShareActivity *activity;
@property (nonatomic,strong) UIActivityViewController *activityViewController;
@end

@implementation SQSocialShare

/** 初始化方法 */
- (instancetype)initWithTitie:(NSString *)title
             activityImage:(UIImage *)image
                      linkUrl:(NSURL *)linkUrl {
    self = [super init];
    
    if (self) {
        if (!image) {   return nil; }
        self.activity = [[SQSocialShareActivity alloc] initWithTitie:title activityImage:image url:linkUrl];
        NSArray *activityItems = @[image, title, linkUrl];
        NSArray *activities = @[self.activity];
        
        self.activityViewController = [[UIActivityViewController alloc] initWithActivityItems:activityItems applicationActivities:activities];
        
        /** 兼容性 */
        if([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0){
            //初始化回调方法
            UIActivityViewControllerCompletionWithItemsHandler myBlock = ^(NSString *activityType,BOOL completed,NSArray *returnedItems,NSError *activityError) {
                if (completed) {
                    [self completed];
                } else {
                    [self canceled];
                }
            };
            // 初始化completionHandler，当post结束之后（无论是done还是cancell）该blog都会被调用
            self.activityViewController.completionWithItemsHandler = myBlock;
            
        }else{
            UIActivityViewControllerCompletionHandler myBlock = ^(NSString *activityType,BOOL completed) {
                if (completed) {
                    [self completed];
                } else {
                    [self canceled];
                }
            };
            // 初始化completionHandler，当post结束之后（无论是done还是cancell）该blog都会被调用
            self.activityViewController.completionHandler = myBlock;
        }
        
    }
    return self;
}


/** 初始化方法 */
- (instancetype)initWithTitie:(NSString *)title
             activityImageUrl:(NSURL *)imageUrl
                      linkUrl:(NSURL *)linkUrl {
    
    self = [super init];
    
    if (self) {
        UIImage *shareImage;
        NSURL *localImageUrl = [SQSocialUnits fileDataIsInLocalWithUrl:imageUrl];
        if (localImageUrl) {
            shareImage = [UIImage imageWithData:[NSData dataWithContentsOfURL:localImageUrl]];
        } else {
            shareImage = [SQSocialUnits imageFromUrl:imageUrl];
        }
        if (!shareImage) {
            NSLog(@"没有获取到图片数据,请检查url是否为图片地址,如果非图片格式,请使用socialOpen打开!");
            return nil;
        }
        UIImage *image = [SQSocialUnits imageCompressToData:shareImage withMaxSize:100];
        self.activity = [[SQSocialShareActivity alloc] initWithTitie:title activityImage:image url:linkUrl];
        NSArray *activityItems = @[image, title, linkUrl];
        NSArray *activities = @[self.activity];
        
        self.activityViewController = [[UIActivityViewController alloc] initWithActivityItems:activityItems applicationActivities:activities];
        
        /** 兼容性 */
        if([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0){
            //初始化回调方法
            UIActivityViewControllerCompletionWithItemsHandler myBlock = ^(NSString *activityType,BOOL completed,NSArray *returnedItems,NSError *activityError) {
                if (completed) {
                    [self completed];
                } else {
                    [self canceled];
                }
            };
            // 初始化completionHandler，当post结束之后（无论是done还是cancell）该blog都会被调用
            self.activityViewController.completionWithItemsHandler = myBlock;
            
        }else{
            UIActivityViewControllerCompletionHandler myBlock = ^(NSString *activityType,BOOL completed) {
                if (completed) {
                    [self completed];
                } else {
                    [self canceled];
                }
            };
            // 初始化completionHandler，当post结束之后（无论是done还是cancell）该blog都会被调用
            self.activityViewController.completionHandler = myBlock;
        }
        
    }
    return self;
}

- (void)completed {
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfCompleteShare)]) {
        [self.delegate delegateOfCompleteShare];
    }
    
}
- (void)canceled {
    if (self.delegate && [self.delegate respondsToSelector:@selector(delegateOfCancelShare)]) {
        [self.delegate delegateOfCancelShare];
    }
}

/** 跳转分享方法 */
- (void)presentSocialShareWithViewController:(UIViewController *)viewController {
    
    self.activityViewController.excludedActivityTypes = self.excludedActivityTypes; //关闭系统的一些activity类型
    
    [viewController presentViewController:self.activityViewController animated:YES completion:nil];
    
}




- (void)dealloc {
    NSLog(@"分享组件已经销毁");
}

@end
