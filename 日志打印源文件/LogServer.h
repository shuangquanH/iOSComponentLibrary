//
//  LogServer.h
//  erp-pda-ios
//
//  Created by 爵耳 on 2021/8/19.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface LogServer : NSObject

+(instancetype)shareInstance;

///开启写日志
-(void)writeLog;

///上传日志
-(void)uploadLog;

///清空本地日志
-(void)clearLog;

@end

NS_ASSUME_NONNULL_END
