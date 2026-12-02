//
//  SQNetWorkReachability.h
//  SQReachability_Example
//
//  Created by 爵耳 on 2021/5/6.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@protocol SQNetWorkReachabilityDelegate <NSObject>

- (void)netWorkStatusChanged:(NSString *)status;

@end


@interface SQNetWorkReachability : NSObject

@property (nonatomic,weak) id<SQNetWorkReachabilityDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
