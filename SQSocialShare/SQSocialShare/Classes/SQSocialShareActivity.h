//
//  SQSocialShareActivity.h
//  SQSocialShare_Example
//
//  Created by 爵耳 on 2021/7/21.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQSocialShareActivity : UIActivity

- (instancetype)initWithTitie:(NSString *)title
            activityImage:(UIImage *)image
                          url:(NSURL *)url;

@end

NS_ASSUME_NONNULL_END
