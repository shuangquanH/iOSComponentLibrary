//
//  SQSocialShare.h
//  SQSocialShare_Example
//
//  Created by 爵耳 on 2021/7/21.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@protocol SQSocialShareDelegate <NSObject>

- (void)delegateOfCompleteShare;
- (void)delegateOfCancelShare;

@end

@interface SQSocialShare : NSObject

/** 分享回调代理 */
@property (nonatomic,weak) id <SQSocialShareDelegate> delegate;

/** 禁止分享的type eg: @[UIActivityTypeAirDrop]*/
@property (nonatomic,strong) NSArray <UIActivityType> *excludedActivityTypes;



/** 初始化方法 */
- (instancetype)initWithTitie:(NSString *)title
             activityImageUrl:(NSURL *)imageUrl
                      linkUrl:(NSURL *)linkUrl;

/** 初始化方法 */
- (instancetype)initWithTitie:(NSString *)title
             activityImage:(UIImage *)image
                      linkUrl:(NSURL *)linkUrl;

/** 跳转分享方法 */
- (void)presentSocialShareWithViewController:(UIViewController *)viewController;



@end

NS_ASSUME_NONNULL_END
