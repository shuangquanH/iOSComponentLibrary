//
//  LogServer.m
//  erp-pda-ios
//
//  Created by 爵耳 on 2021/8/19.
//

#import "LogServer.h"
#import "SQSocialOpen.h"

#define MaxCount   4    //只保留最近的10条数据
#define MaxSize    (1024*4)   //4M

@interface LogServer (){
    NSString *_filePath;  //文件存放路径
}
@property (nonatomic,strong) SQSocialOpen *open;
@end

static LogServer * instance = nil;

@implementation LogServer

+(instancetype)shareInstance{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[LogServer alloc] init];
        [instance initLogServer];
    });
    return instance;
}

-(void)initLogServer{
    NSString *path = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
    //初始化log路径
    _filePath = [path stringByAppendingPathComponent:@"Log"];
    NSFileManager *manager = [NSFileManager defaultManager];
    if (![manager fileExistsAtPath:_filePath]) {
        //如果Log文件夹不存在，就创建文件夹
        [manager createDirectoryAtPath:_filePath withIntermediateDirectories:YES attributes:nil error:nil];
    }
}

-(void)writeLog{
    // Do any additional setup after loading the view.
    //如果文件有zip格式则直接移除掉 可能是上次打包上传的
//    [self removeZipFile];
    
    //如果文件夹中的文件超过最大限制 咋移除旧数据
    [self removeExpireFile];
    
    //加密文件
//    [self encryptLastFile];
    
    //将日志写入到文件中
    NSString *filePath = [_filePath stringByAppendingPathComponent:[NSString stringWithFormat:@"%@.text",[self fileNameAtTime]]];
    freopen([filePath cStringUsingEncoding:NSASCIIStringEncoding],"a+", stdout);
    freopen([filePath cStringUsingEncoding:NSASCIIStringEncoding], "a+", stderr);

    
    NSLog(@"filePath:%@",filePath);
    //异常日志报告
//    NSSetUncaughtExceptionHandler(&caughtExceptionHandler);
}

-(void)uploadLog{
    [self.open presentSocialOpenWithViewController:[UIApplication sharedApplication].keyWindow.rootViewController];
    return;
    NSArray *sortArray = [self sortFileAscending];
    if (sortArray.count<1) {    return; }
    for (int i = 0; i<sortArray.count; i++) {
        NSString *fileName = sortArray[i];
        NSString *filePath = [_filePath stringByAppendingPathComponent:fileName];
        NSLog(@"第%d个文件%@", i, filePath);
    }
}

-(void)clearLog{
    NSFileManager *manager = [NSFileManager defaultManager];
    if ([manager fileExistsAtPath:_filePath]) {
        NSError *error = nil;
        [manager removeItemAtPath:_filePath error:&error];
        if (error) {
            NSLog(@"日志清空失败：%@",error);
        }else{
            NSLog(@"日志清空成功");
        }
    }
}

#pragma mark - private
#pragma mark 异常处理日志
//void caughtExceptionHandler(NSException *exception){
//    //获取异常崩溃信息
//    NSArray *callStack = [exception callStackSymbols];
//    NSString *reason = [exception reason];
//    NSString *name = [exception name];
//    NSString *content = [NSString stringWithFormat:@"========异常错误报告========\nname:%@\nreason:\n%@\ncallStackSymbols:\n%@",name,reason,[callStack componentsJoinedByString:@"\n"]];
//    NSLog(@"%@",content);
//}

#pragma mark 获取文件大小
-(long long)getFileSize:(NSString *)path{
    unsigned long long fileLength = 0;
    NSNumber *fileSize;
    NSFileManager *fileManager = [NSFileManager defaultManager];
    if([fileManager fileExistsAtPath:path]){
        NSDictionary *fileAttributes = [fileManager attributesOfItemAtPath:path error:nil];
        if ((fileSize = [fileAttributes objectForKey:NSFileSize])) {
            fileLength = [fileSize unsignedLongLongValue]; //单位是 B
        }
        return fileLength / 1024;
    }
    return 0;
}

#pragma mark 用时间创建文件名
-(NSString *)fileNameAtTime{
    NSDate *date = [NSDate date];
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"yyyy-MM-dd-HH-mm-ss";
    NSString *timeStr = [formatter stringFromDate:date];
    return timeStr;
}

#pragma mark 加密文件内容
-(void)encryptLastFile{
    //这里根据自己的需要将文件内容进行加密
    NSFileManager *manager = [NSFileManager defaultManager];
    NSArray *sortArray = [self sortFileAscending];
    if (sortArray.count > 0) {
        NSString *lastPath = sortArray.lastObject;
        NSString *lastFilePath = [_filePath stringByAppendingPathComponent:lastPath];
        NSData *data = [manager contentsAtPath:lastFilePath];
        NSString *base64String = [data base64EncodedStringWithOptions:0];
        [base64String writeToFile:lastFilePath atomically:YES];
    }
}

#pragma mark 移除过期数据
-(void)removeExpireFile{
    NSFileManager *manager = [NSFileManager defaultManager];
    //将文件中数据排序
    NSArray *sortFileArray = [self sortFileAscending];
    if(sortFileArray.count > MaxCount){
        NSInteger count = sortFileArray.count - MaxCount;
        //因为是升序排在前面的都是比较老的数据 移除前面的count个数据即可
        for (int i = 0; i < count; i++) {
            NSString *path = sortFileArray[i];
            NSString *filePath = [_filePath stringByAppendingPathComponent:path];
            [manager removeItemAtPath:filePath error:nil];
        }
    }
}

#pragma mark 移除zip格式文件
-(void)removeZipFile{
    NSFileManager *manager = [NSFileManager defaultManager];
    if ([manager fileExistsAtPath:_filePath]) {  //如果文件夹存在
        NSArray *filesArray = [manager contentsOfDirectoryAtPath:_filePath error:nil];
        NSString *filePath = _filePath;
        [filesArray enumerateObjectsUsingBlock:^(NSString *  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (![obj containsString:@".text"]) {
                NSString *nPath = [filePath stringByAppendingPathComponent:obj];
                [manager removeItemAtPath:nPath error:nil];
            }
        }];
    }
}

#pragma mark 将文件夹中的文件按照创建时间进行排序
-(NSArray *)sortFileAscending{
    //拿到文件
    NSFileManager *manager = [NSFileManager defaultManager];
    if ([manager fileExistsAtPath:_filePath]) {  //如果文件夹存在
        NSArray *filesArray = [manager contentsOfDirectoryAtPath:_filePath error:nil];
        NSString *filePath = _filePath;
        //便利文件夹中的所有文件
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
    return nil;
}

- (SQSocialOpen *)open {
    if (!_open) {
        NSArray *sortArray = [self sortFileAscending];
        NSString *filePath = [_filePath stringByAppendingPathComponent:sortArray.lastObject];
        NSURL *url = [NSURL fileURLWithPath:filePath];
        _open = [[SQSocialOpen alloc] initWithUrl:url];
    }
    return _open;
}


@end
