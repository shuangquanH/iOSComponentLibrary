//
//  NSDictionary+SQExtension.m
//  erp-pda-ios
//
//  Created by 爵耳 on 2021/8/24.
//

#import "NSDictionary+SQExtension.h"

@implementation NSDictionary (SQExtension)

- (int)intValueForKey:(NSString *)key {
    id value = [self valueForKey:key];
    if (!value) { return 0; }
    return [value intValue];
}

- (double)doubleValueForKey:(NSString *)key {
    id value = [self valueForKey:key];
    if (!value) { return 0; }
    return [value doubleValue];
}

- (long)longValueForKey:(NSString *)key {
    id value = [self valueForKey:key];
    if (!value) { return 0; }
    return [value longValue];
}

- (NSString *)stringValueForKey:(NSString *)key {
    id value = [self valueForKey:key];
    if (!value) { return nil; }
    return [NSString stringWithFormat:@"%@", value];
}

@end
