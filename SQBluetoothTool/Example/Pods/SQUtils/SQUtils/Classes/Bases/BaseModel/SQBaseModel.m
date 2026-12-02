//
//  SQBaseModel.m
//  SQAPPSTART
//
//  Created by apple on 2018/4/25.
//  Copyright © 2018年 apple. All rights reserved.
//

#import "SQBaseModel.h"
//#import "YYModel.h"
@implementation SQBaseModel

+ (NSDictionary *)modelCustomPropertyMapper {
    return @{@"mid" : @[@"id",@"ID"]};
}


// 直接添加以下代码即可自动完成(归档，解档，copy，hash，equal，description)
//- (void)encodeWithCoder:(NSCoder *)aCoder { [self yy_modelEncodeWithCoder:aCoder]; }
//- (id)initWithCoder:(NSCoder *)aDecoder { self = [super init]; return [self yy_modelInitWithCoder:aDecoder]; }
//- (id)copyWithZone:(NSZone *)zone { return [self yy_modelCopy]; }
//- (NSUInteger)hash { return [self yy_modelHash]; }
//- (BOOL)isEqual:(id)object { return [self yy_modelIsEqual:object]; }
//- (NSString *)description { return [self yy_modelDescription]; }

@end
