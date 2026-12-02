//
//  SQDeviceExpand.h
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/15.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQDeviceExpand : NSObject

/** 手动转屏  注意: appdelegate必须实现方法:supportedInterfaceOrientationsForWindow!!!!!!*/
+ (void)changeOrientation:(UIInterfaceOrientation)orientation;

/** 获取uuid */
+ (NSString *)getDeviceUDID;

/** 通过Safari打开网页 */
+ (void)openInSystembrowserWithUrl:(NSString *)url;

/** 屏幕常亮 */
+ (void)keepScreenLightNormallyOn:(BOOL)on;

@end

NS_ASSUME_NONNULL_END
