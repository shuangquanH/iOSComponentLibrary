//
//  SQSocialOpen.m
//  SQSocialShare
//
//  Created by 爵耳 on 2021/7/22.
//

#import "SQSocialOpen.h"
#import "SQSocialUnits.h"


@interface SQSocialOpen () <UIDocumentInteractionControllerDelegate>
@property (nonatomic,strong) UIDocumentInteractionController *docIntController;
@end

@implementation SQSocialOpen

- (instancetype)initWithUrl:(NSURL *)url {
    self = [super init];
    if (self) {
        NSURL *localUrl = [SQSocialUnits fileDataIsInLocalWithUrl:url];
        if (localUrl) {//是否存在本地
            self.docIntController.URL = localUrl;
        } else {
            NSString *localPath = [SQSocialUnits localPathForUrl:url];
            NSURL *localUrl = [NSURL fileURLWithPath:localPath];
            NSData *fileData = [SQSocialUnits downloadFileDataWithUrl:url];
            [SQSocialUnits saveData:fileData toLocalPath:localPath];
            self.docIntController.URL = localUrl;
        }
    }
    return self;
}

/** 跳转分享方法 */
- (void)presentSocialOpenWithViewController:(UIViewController *)viewController {
    BOOL ret = NO;
    ret = [self.docIntController presentOpenInMenuFromRect:viewController.view.bounds inView:viewController.view animated:YES];
    if (!ret) {
        NSLog(@"没有可打开的应用");
    }
}


#pragma mark lazyLoad:
- (UIDocumentInteractionController *)docIntController {
    if (!_docIntController) {
        _docIntController = [[UIDocumentInteractionController alloc] init];
        _docIntController.delegate = self;
    }
    return _docIntController;
}



@end
