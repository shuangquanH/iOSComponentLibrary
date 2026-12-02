//
//  SQLogServer.h
//  erp-pda-ios
//
//  Created by 爵耳 on 2021/8/20.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQLogServer : NSObject

//最多保存日志条数,默认保存最近的10条日志记录
@property(class, nonatomic) NSInteger maxCount;

//若同名是否需要覆盖旧日志,若不覆盖则在原有日志基础上继续写入日志,默认不覆盖
@property(class, nonatomic) BOOL coverOldLog;

//开始写入数据,建议在app开始运行后执行
+ (void)writeLogWithTitle:(NSString *)title;

//清除所有日志文件
+ (void)clearLog;

//根据名称清除日志文件
+ (void)clearLogWithTitle:(NSString *)title;

//获取最新日志文件路径
+ (NSString *)logPath;

//获取所有日志文件路径
+ (NSArray <NSString *> *)logPaths;

//停止写入日志文件
+ (void)closeLogWrite;


@end

NS_ASSUME_NONNULL_END
