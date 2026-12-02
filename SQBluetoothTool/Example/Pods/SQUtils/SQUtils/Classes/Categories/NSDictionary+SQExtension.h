//
//  NSDictionary+SQExtension.h
//  erp-pda-ios
//
//  Created by 爵耳 on 2021/8/24.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSDictionary (SQExtension)

- (int)intValueForKey:(NSString *)key;
- (double)doubleValueForKey:(NSString *)key;
- (long)longValueForKey:(NSString *)key;
- (NSString *)stringValueForKey:(NSString *)key;

@end

NS_ASSUME_NONNULL_END
