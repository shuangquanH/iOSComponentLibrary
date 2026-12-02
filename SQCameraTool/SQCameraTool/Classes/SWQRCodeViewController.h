//
//  SWQRCodeViewController.h
//  SWQRCode_Objc
//
//  Created by zhuku on 2018/4/4.
//  Copyright © 2018年 selwyn. All rights reserved.
//

#import "SWQRCode.h"

@protocol SQQRCodeViewControllerDelegate <NSObject>

- (void)delegateOfHandleWithValue:(NSString *)value;
- (void)delegateOfCanNotReadFromAlbumFailed;
@end

@interface SWQRCodeViewController : UIViewController
@property (nonatomic,weak) id<SQQRCodeViewControllerDelegate> delegate;
@property (nonatomic, strong) SWQRCodeConfig *codeConfig;

@end
