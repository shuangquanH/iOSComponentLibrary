//
//  SQSocialOpen.h
//  SQSocialShare
//
//  Created by 爵耳 on 2021/7/22.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQSocialOpen : NSObject

/**
 会自动判断URL为网络文件还是本地文件
 1.如果是网络文件,先下载到本地保存到磁盘,在通过其他app打开
 2 如果是本地文件,直接通过其他app打开
 */
- (instancetype)initWithUrl:(NSURL *)url;


/** 跳转分享方法 */
- (void)presentSocialOpenWithViewController:(UIViewController *)viewController;



@end

NS_ASSUME_NONNULL_END
