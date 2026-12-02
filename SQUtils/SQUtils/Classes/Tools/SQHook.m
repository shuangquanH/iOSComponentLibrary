//
//  SQHook.m
//  SQUtils_Example
//
//  Created by 爵耳 on 2022/1/11.
//  Copyright © 2022 黄双全. All rights reserved.
//

#import "SQHook.h"
#import <objc/runtime.h>
#import <objc/message.h>

@implementation SQHook

+ (void)hookClass:(Class)classObject fromSelector:(SEL)fromSelector fromeClassIsClassMethod:(BOOL)fromeClassIsClassMethod toClass:(Class)toClass toSelector:(SEL)toSelector toClassisClassMethod:(BOOL)toClassisClassMethod {
    Method fromMethod;
    Method toMethod;
    
    if (fromeClassIsClassMethod) {
        fromMethod = class_getClassMethod(classObject, fromSelector);
    } else {
        fromMethod = class_getInstanceMethod(classObject, fromSelector);
    }
    
    if (toClassisClassMethod) {
        toMethod = class_getClassMethod(toClass, toSelector);
    } else {
        toMethod = class_getInstanceMethod(toClass, toSelector);
    }
    
    //替换方法
    method_exchangeImplementations(fromMethod, toMethod);
}

+ (void)hookSetAssociatedObject:(NSObject *)object propertyName:(NSString *)name protertyValue:(NSString *)value {
    objc_setAssociatedObject(object, &name, value, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

+ (NSString *)hookGetAssociatedObject:(NSObject *)object propertyName:(NSString *)name {
    return objc_getAssociatedObject(object, &name);
}

@end



