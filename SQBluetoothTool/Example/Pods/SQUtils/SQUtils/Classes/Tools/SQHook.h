//
//  SQHook.h
//  SQUtils_Example
//
//  Created by 爵耳 on 2022/1/11.
//  Copyright © 2022 黄双全. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^SQHookMessageDidSendCallback) (NSArray * _Nonnull);

@interface SQHook : NSObject


/** 交换方法 */
+ (void)hookClass:(Class)classObject fromSelector:(SEL)fromSelector toSelector:(SEL)toSelector;

/** 添加属性 */
+ (void)hookSetAssociatedObject:(NSObject *)object propertyName:(NSString *)name protertyValue:(NSString *)value;

/** 获取属性 */
+ (NSString *)hookGetAssociatedObject:(NSObject *)object propertyName:(NSString *)name;

/** 监听方法调用:
 target:监听对象
 method:监听方法
 protocol:是否为代理方法,
 callback:回调
 */
+ (void)listenTarget:(id)target method:(SEL)selector in:(Protocol *)protocol with:(SQHookMessageDidSendCallback)callback;


@end

NS_ASSUME_NONNULL_END
