//
//  SQBluetoothCmd.m
//  SQBluetoothTool_Example
//
//  Created by 爵耳 on 2022/10/31.
//  Copyright © 2022 黄双全. All rights reserved.
//

#import "SQBluetoothCmd.h"
#import "UIImage+SQExtension.h"
#import "NSString+SQExtension.h"

@implementation SQBluetoothCmd

- (instancetype)init {
    self = [super init];
    if (self) {
        self.cmdData = [[NSMutableData alloc] init];
    }
    return self;
}

- (NSData *)print {
    NSData *data = [@"PRINT\r\n" sqGBKStrToData];
    [self.cmdData appendData:data];
    return data;
}
- (NSData *)form {
    NSData *data = [@"FORM\r\n" sqGBKStrToData];
    [self.cmdData appendData:data];
    return data;
}
- (NSData *)addUnit:(NSString *)unit{
    NSData *data = [[NSString stringWithFormat:@"%@\r\n",unit] sqGBKStrToData];
    [self.cmdData appendData:data];
    return data;
}
- (NSData *)pageWidth:(int)width {
    NSData *data = [[NSString stringWithFormat:@"PAGE-WIDTH %d\r\n",width] sqGBKStrToData];
    [self.cmdData appendData:data];
    return data;
}
- (NSData *)pageHeight:(int)height {
    NSData *data = [[NSString stringWithFormat:@"PAGE-HEIGHT %d\r\n",height] sqGBKStrToData];
    [self.cmdData appendData:data];
    return data;
}

- (NSData *)pageInitWithOffset:(NSInteger )offset hpx:(NSInteger )hpx vpx:(NSInteger )vpx h:(NSInteger )h qty:(NSInteger )qty {
    NSData *data = [[NSString stringWithFormat:@"! %ld %ld %ld %ld %ld\r\n",offset,hpx,vpx,h,qty] sqGBKStrToData];
    [self.cmdData appendData:data];
    return data;
}

- (NSData *)addCpclImageWithX:(NSInteger)x y:(NSInteger)y image:(UIImage *)image {
    
    if (!image) {   return nil; }
    
    NSMutableData *backData = [[NSMutableData alloc]init];
    
    CGFloat imgWidth = image.size.width;
    CGFloat imgHeigth = image.size.height;
    
    NSInteger width = floor((imgWidth + 7) / 8) * 8;
    NSInteger height = floorf(imgHeigth);
    
    uint8_t * graybits = [UIImage sqImageToGreyImage:image];
    unsigned char * formatedData = [UIImage sqFormatThreshold:graybits width:width height:height];
    
    
    NSInteger srcLen = (int)width*height;
    height = srcLen / width;
    width /= 8;
    
    NSData *codecontent = [UIImage sqPixToTscCmd:formatedData width:srcLen];
    free(graybits);
    NSString *str = [NSString stringWithFormat:@"CG %ld %ld %ld %ld ",
          width,height,x,y];
    
    [backData appendData:[str sqGBKStrToData]];
    [backData appendData:codecontent];
    [backData appendData:[@"\r\n" sqGBKStrToData]];
    
    [self.cmdData appendData:backData];
    return backData;
}


@end
