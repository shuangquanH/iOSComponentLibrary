//
//  SQDocumentManager.h
//  APPSTART
//
//  Created by qwuser on 2019/8/1.
//  Copyright © 2019 qwuser. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN


/** 如果需要在iTunes程序中共享文件
 需要在plist文件中添加key:
 Application supports iTunes file sharing YES
 */




typedef enum : NSUInteger {
    SQDocumentTypeNull,//没有任何类型的文件
    SQDocumentTypeFolder,//文件夹
    SQDocumentTypeImage,//图片
    SQDocumentTypeVideo,//视频
    SQDocumentTypeMusic,//音乐
} SQDocumentFileType;

@interface SQDocumentManager : NSObject

/** 获取[document文件夹路径], path若为nil,则返回根目录  */
+ (NSString *)getDocumentFilePathWithPath:(NSString * _Nullable )path;

/** 获取document文件夹中所有文件的[文件名列表], path若为nil,则返回根目录中所有文件或文件夹  */
+ (NSArray  *)getDocumentFileNameWithPath:(NSString *_Nullable)path;

/** 获取document文件夹中所有文件的[路径列表], path若为nil,则返回根目录中所有文件或文件夹  */
+ (NSArray  *)getDocumentFilePathsWithPath:(NSString *_Nullable)path;

/** 根据文件名或者文件路径判断文件格式(必须传入路径或者文件名)  */
+ (SQDocumentFileType)getFileTypeWithFileName:(NSString *)fileName;

/** 根据文件路径获取文件第一帧图片(必须传入路径或者文件名)  */
+ (UIImage  *)getFirstImageWithFilePath:(NSString   *)filePath;

/** 在某个目录下新建一个文件夹(如果path=nil,则在根目录创建)  */
+ (NSString *)creatFolderWithFolderName:(NSString *)name withPath:(NSString *_Nullable)path;

/** 删除某个目录下的某个文件(如果path=nil,则在根目录查找该文件)  */
+ (void)deleteFolderWithFolderName:(NSString *)name withPath:(NSString *_Nullable)path;

/** 重新命名文件或者文件夹(如果path=nil,则在根目录查找要替换的文件名称)  */
+ (void)reNameFolderOrFileWithOldName:(NSString *)oldName withNewName:(NSString *)newName withPath:(NSString *_Nullable)path;

/** 保存数据到到相应的路径  */
+ (void)saveData:(NSData *)data withDataName:(NSString *)dataName toDocumentWithPath:(NSString *_Nullable)path;

/** 保存图片到到相应的路径  */
+ (void)saveImage:(UIImage *)image withImageName:(NSString *)imageName toDocumentWithPath:(NSString *_Nullable)path;

@end

NS_ASSUME_NONNULL_END
