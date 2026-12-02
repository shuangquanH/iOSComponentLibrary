//
//  SQLogServer.m
//  erp-pda-ios
//
//  Created by 爵耳 on 2021/8/20.
//

#import "SQLogServer.h"

static NSInteger smaxCount = 10;
static BOOL scoverOldLog = NO;
static NSString *filePath;

@implementation SQLogServer

+ (void)setMaxCount:(NSInteger)maxCount {
    smaxCount = maxCount;
}

+ (NSInteger)maxCount {
    return smaxCount;
}

+ (void)setCoverOldLog:(BOOL)coverOldLog {
    scoverOldLog = coverOldLog;
}

+ (BOOL)coverOldLog {
    return scoverOldLog;
}

+ (void)initialize {
    if (self == [SQLogServer class]) {
        NSString *path = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
        filePath = [path stringByAppendingPathComponent:@"Log"];
    }
}

+ (void)writeLogWithTitle:(NSString *)title {
    NSFileManager *manager = [NSFileManager defaultManager];
    if (![manager fileExistsAtPath:filePath]) {
        [manager createDirectoryAtPath:filePath withIntermediateDirectories:YES attributes:nil error:nil];
    }
    [self removeLogsWhenExpire];
    NSString *logPath = [filePath stringByAppendingPathComponent:[NSString stringWithFormat:@"%@.txt",title]];
    if ([manager fileExistsAtPath:logPath] && scoverOldLog) {
        [manager removeItemAtPath:logPath error:nil];
    }
    freopen([logPath cStringUsingEncoding:NSASCIIStringEncoding],"a+", stdout);
    freopen([logPath cStringUsingEncoding:NSASCIIStringEncoding], "a+", stderr);
    //异常日志报告
    NSSetUncaughtExceptionHandler(&caughtExceptionHandler);
}

+ (void)clearLog {
    NSArray *pathArr = [self logPaths];
    NSFileManager *manager = [NSFileManager defaultManager];
    for (NSString *path in pathArr) {
        [manager removeItemAtPath:path error:nil];
    }
}

+ (void)clearLogWithTitle:(NSString *)title {
    NSFileManager *manager = [NSFileManager defaultManager];
    NSString *logPath = [filePath stringByAppendingPathComponent:[NSString stringWithFormat:@"%@.txt",title]];
    if ([manager fileExistsAtPath:logPath]) {
        [manager removeItemAtPath:logPath error:nil];
    }
    
}

+ (NSString *)logPath {
    return [self logPaths].lastObject;
}

+ (NSArray <NSString *> *)logPaths {
    NSArray *arr = [self logFileNames];
    NSMutableArray *pathArr = [NSMutableArray array];
    for (NSString *name in arr) {
        [pathArr addObject:[filePath stringByAppendingPathComponent:name]];
    }
    return pathArr;
}

+ (void)closeLogWrite {
    fclose(stdout);
    fclose(stderr);
}

#pragma mark private:
void caughtExceptionHandler(NSException *exception){
    //获取异常崩溃信息
    NSArray *callStack = [exception callStackSymbols];
    NSString *reason = [exception reason];
    NSString *name = [exception name];
    NSString *content = [NSString stringWithFormat:@"======程序发生异常:\nname:%@\nreason:\n%@\ncallStackSymbols:\n%@======",name,reason,[callStack componentsJoinedByString:@"\n"]];
    NSLog(@"%@",content);
}

+ (void)removeLogsWhenExpire {
    NSArray *pathArr = [self logPaths];
    if (pathArr.count<=smaxCount) return;
    NSFileManager *manager = [NSFileManager defaultManager];
    [manager removeItemAtPath:pathArr.firstObject error:nil];
}

+ (NSArray <NSString *> *)logFileNames {
    NSFileManager *manager = [NSFileManager defaultManager];
    if (![manager fileExistsAtPath:filePath]) return nil;
    NSArray *filesArray = [manager contentsOfDirectoryAtPath:filePath error:nil];
    NSArray *array = [filesArray sortedArrayUsingComparator:^NSComparisonResult(NSString*  _Nonnull file1, NSString *  _Nonnull file2) {
        //file1 file2全路径
        NSString *file1Path = [filePath stringByAppendingPathComponent:file1];
        NSString *file2Path = [filePath stringByAppendingPathComponent:file2];
        
        //file1 file2 Info
        NSDictionary *file1Dict = [[NSFileManager defaultManager] attributesOfItemAtPath:file1Path error:nil];
        NSDictionary *file2Dict = [[NSFileManager defaultManager] attributesOfItemAtPath:file2Path error:nil];
        
        //file1CreatTime file2CreatTime
        NSDate *file1Date = [file1Dict objectForKey:NSFileCreationDate];
        NSDate *file2Date = [file2Dict objectForKey:NSFileCreationDate];
        //升序
        return [file1Date compare:file2Date];
    }];
    return  array;
}


@end
