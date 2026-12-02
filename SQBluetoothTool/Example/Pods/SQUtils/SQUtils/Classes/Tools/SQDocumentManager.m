//
//  SQDocumentManager.m
//  APPSTART
//
//  Created by qwuser on 2019/8/1.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import "SQDocumentManager.h"
#import "UIImage+SQExtension.h"
#import <AVKit/AVKit.h>

@implementation SQDocumentManager

+ (NSString *)getDocumentFilePathWithPath:(NSString *)path {
    NSArray *paths=NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [paths objectAtIndex:0];//去处需要的路径
    return path?[NSString stringWithFormat:@"%@/%@", documentsDirectory, path]:documentsDirectory;
}

+ (NSArray  *)getDocumentFileNameWithPath:(NSString *_Nullable)path {
    NSString *documentsDirectory = [self getDocumentFilePathWithPath:path];
    NSLog(@"\n Need Get Files Path Is :\n %@\n", documentsDirectory);
    NSFileManager *fileManager = [NSFileManager defaultManager];
    NSArray *fileNamearr = [fileManager contentsOfDirectoryAtPath:documentsDirectory error:nil];
    
    NSMutableArray *returnarr = [NSMutableArray array];
    for (NSString *ttname in fileNamearr) {
        if (![ttname containsString:@".DS_Store"]) {
            [returnarr addObject:ttname];
        }
    }
    return returnarr;
}

+ (NSArray  *)getDocumentFilePathsWithPath:(NSString *_Nullable)path {
    NSMutableArray  *filesPaths = [NSMutableArray array];
    NSArray *filesNameArr = [self getDocumentFileNameWithPath:path];
    for (NSString *fileName in filesNameArr) {
        NSString    *filePath = [NSString stringWithFormat:@"%@/%@", [self getDocumentFilePathWithPath:path], fileName];
        [filesPaths addObject:filePath];
    }
    return filesPaths;
}

+ (UIImage  *)getFirstImageWithFilePath:(NSString   *)filePath {
    SQDocumentFileType ttype = [self getFileTypeWithFileName:filePath];
    if (ttype==SQDocumentTypeNull) {
        return [UIImage sqCreateImageWithText:@"位置文件" withFont:10];
        
    } else if (ttype==SQDocumentTypeFolder) {
        return [UIImage sqCreateImageWithText:@"文件夹" withFont:10];
        
    } else if (ttype==SQDocumentTypeMusic) {
        return [UIImage sqCreateImageWithText:@"音乐文件" withFont:10];
        
    } else if (ttype==SQDocumentTypeImage) {
        return [UIImage imageWithContentsOfFile:filePath];
        
    } else if (ttype==SQDocumentTypeVideo) {
        NSURL *fileurl = [NSURL fileURLWithPath:filePath];
        AVURLAsset *asset = [[AVURLAsset alloc] initWithURL:fileurl options:nil];
        AVAssetImageGenerator *assetGen = [[AVAssetImageGenerator alloc] initWithAsset:asset];
        assetGen.appliesPreferredTrackTransform = YES;
        CMTime time = CMTimeMakeWithSeconds(0.0, 600);
        NSError *error = nil;
        CMTime actualTime;
        CGImageRef image = [assetGen copyCGImageAtTime:time actualTime:&actualTime error:&error];
        UIImage *videoImage = [[UIImage alloc] initWithCGImage:image];
        CGImageRelease(image);
        return videoImage;
    }
    return nil;
}

+ (SQDocumentFileType)getFileTypeWithFileName:(NSString *)fileName {
    if ([fileName hasSuffix:@".jpg"]||
        [fileName hasSuffix:@".JPG"]||
        [fileName hasSuffix:@".jpeg"]||
        [fileName hasSuffix:@".JPEG"]||
        [fileName hasSuffix:@".png"]||
        [fileName hasSuffix:@".PNG"]) {
        return SQDocumentTypeImage;
    } else if ([fileName hasSuffix:@".mp4"]||
               [fileName hasSuffix:@".MP4"]||
               [fileName hasSuffix:@".avi"]||
               [fileName hasSuffix:@".rmvb"]) {
        return SQDocumentTypeVideo;
    } else if ([fileName hasSuffix:@".mp3"]||
               [fileName hasSuffix:@".MP3"]||
               [fileName hasSuffix:@".flac"]||
               [fileName hasSuffix:@".wav"]) {
        return SQDocumentTypeMusic;
    } else {
        if ([fileName containsString:@"."]) {
            return SQDocumentTypeNull;
        } else {
            return SQDocumentTypeFolder;
        }
    }
}

+ (NSString *)creatFolderWithFolderName:(NSString *)name withPath:(NSString *_Nullable)path {
    if (name==nil) {    return nil; }
    NSString *documentsDirectory = [self getDocumentFilePathWithPath:path];
    NSString *patientPhotoFolder = [documentsDirectory stringByAppendingPathComponent:name];
    // Create the folder if necessary
    BOOL isDir = NO;
    NSFileManager *fileManager = [[NSFileManager alloc] init];
    if (![fileManager fileExistsAtPath:patientPhotoFolder
                           isDirectory:&isDir] && isDir == NO) {
        [fileManager createDirectoryAtPath:patientPhotoFolder
               withIntermediateDirectories:NO
                                attributes:nil
                                     error:nil];
    }
    return patientPhotoFolder;
}

+ (void)deleteFolderWithFolderName:(NSString *)name withPath:(NSString *_Nullable)path {
    NSString *documentsDirectory = [self getDocumentFilePathWithPath:path];
    NSString *patientPhotoFolder = [documentsDirectory stringByAppendingPathComponent:name];
    
    [[NSFileManager defaultManager] removeItemAtPath:patientPhotoFolder error:nil];
}

+ (void)reNameFolderOrFileWithOldName:(NSString *)oldName withNewName:(NSString *)newName withPath:(NSString *)path {
    if ([oldName isEqualToString:newName]) {    return; }
    
    NSString *rootDocumentPath = [self getDocumentFilePathWithPath:path];

    NSString *oldPath = [rootDocumentPath stringByAppendingPathComponent:oldName];
    
    if ([oldPath containsString:@"."]) {
        NSArray * arr = [oldPath componentsSeparatedByString:@"."];
        NSString *newFileName = [NSString stringWithFormat:@"%@.%@", newName, arr.lastObject];
        
        NSString *newPath = [rootDocumentPath stringByAppendingPathComponent:newFileName];
        [[NSFileManager defaultManager] moveItemAtPath:oldPath toPath:newPath error:nil];
        
    } else {
        NSString *newPath = [rootDocumentPath stringByAppendingPathComponent:newName];
        [[NSFileManager defaultManager] moveItemAtPath:oldPath toPath:newPath error:nil];
    }
    
    [[NSFileManager defaultManager] removeItemAtPath:oldPath error:nil];
    
}

+ (void)saveData:(NSData *)data withDataName:(NSString *)dataName toDocumentWithPath:(NSString *_Nullable)path {
    NSString *extention = [self getDocumentFilePathWithPath:path];
    NSString *tpath = [extention stringByAppendingPathComponent:dataName];
    [data writeToFile:tpath atomically:YES];
}

+ (void)saveImage:(UIImage *)image withImageName:(NSString *)imageName toDocumentWithPath:(NSString *_Nullable)path {
    NSData *imageData = UIImagePNGRepresentation(image);
    [self saveData:imageData withDataName:imageName toDocumentWithPath:path];
}

@end
