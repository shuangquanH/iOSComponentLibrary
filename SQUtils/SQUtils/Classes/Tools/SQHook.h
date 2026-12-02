//
//  SQHook.h
//  SQUtils_Example
//
//  Created by 爵耳 on 2022/1/11.
//  Copyright © 2022 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SQHook : NSObject
/** 交换方法
 classObject:被交换class对象
 fromSelector:被交换方法
 toClass:待交换class对象
 toSelector:待交换方法
 fromeClassIsClassMethod:被交换方法是否为类方法
 toClassisClassMethod:待交换方法是否为类方法
 */
+ (void)hookClass:(Class)classObject fromSelector:(SEL)fromSelector fromeClassIsClassMethod:(BOOL)fromeClassIsClassMethod toClass:(Class)toClass toSelector:(SEL)toSelector toClassisClassMethod:(BOOL)toClassisClassMethod;

/** 添加属性 */
+ (void)hookSetAssociatedObject:(NSObject *)object propertyName:(NSString *)name protertyValue:(NSString *)value;

/** 获取属性 */
+ (NSString *)hookGetAssociatedObject:(NSObject *)object propertyName:(NSString *)name;

@end

NS_ASSUME_NONNULL_END
