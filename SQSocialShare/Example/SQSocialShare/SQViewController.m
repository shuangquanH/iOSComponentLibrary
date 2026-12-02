//
//  SQViewController.m
//  SQSocialShare
//
//  Created by 黄双全 on 07/21/2021.
//  Copyright (c) 2021 黄双全. All rights reserved.
//

#import "SQViewController.h"

#import "SQSocialShare.h"

#import "SQSocialOpen.h"

#import "SQSocialUnits.h"


static NSString *urlstr1 = @"https://download.nikonimglib.com/archive4/gkrTv00sNLRk04tUSXw938hOfC75/Z5_FU1.1_addendumPRC_(Sc)01.pdf";

static NSString *urlstr2 = @"https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fgss0.baidu.com%2F-Po3dSag_xI4khGko9WTAnF6hhy%2Fzhidao%2Fpic%2Fitem%2F4034970a304e251fae75ad03a786c9177e3e534e.jpg&refer=http%3A%2F%2Fgss0.baidu.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1629438120&t=3d5aac538f8e61afe7c1b40f48407a48";


@interface SQViewController ()
@property (nonatomic,strong) NSDictionary *dataDic;
@end

@implementation SQViewController {
    SQSocialShare *share;
    SQSocialOpen *open;
}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.redColor;
    
    NSDictionary *dic = @{@"Sinaweibo":@(Sinaweibo),
                          @"Whatspp":@(Whatspp),
                          @"weixin":@(weixin),
                          @"Facebook":@(Facebook),
                          @"Twitter":@(Twitter),
                          @"mqq":@(mqq),
                          @"dingtalk":@(dingtalk),
                          @"alipay":@(alipay),
                          @"taobao":@(taobao),
                          @"jdmobile":@(jdmobile),
    };
    self.dataDic = dic;
    
    UIButton *button1 = [UIButton buttonWithType:UIButtonTypeCustom];
    [button1 setTitle:@"分享到其他app" forState:UIControlStateNormal];
    button1.frame = CGRectMake(0, 500, 200, 50);
    button1.backgroundColor = UIColor.lightGrayColor;
    [self.view addSubview:button1];
    [button1 addTarget:self action:@selector(shareToOtherApp) forControlEvents:UIControlEventTouchUpInside];
    
    UIButton *button2 = [UIButton buttonWithType:UIButtonTypeCustom];
    [button2 setTitle:@"通过其他app打开文件" forState:UIControlStateNormal];
    button2.frame = CGRectMake(0, 600, 200, 50);
    button2.backgroundColor = UIColor.lightGrayColor;
    [self.view addSubview:button2];
    [button2 addTarget:self action:@selector(openByOtherApp) forControlEvents:UIControlEventTouchUpInside];
    
    [self.dataDic.allKeys enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [self creatButtonsWithY:idx title:obj];
    }];
}


- (void)creatButtonsWithY:(NSInteger)y title:(NSString *)title {
    UIButton *button1 = [UIButton buttonWithType:UIButtonTypeCustom];
    [button1 setTitle:title forState:UIControlStateNormal];
    button1.frame = CGRectMake(0, 100 + y * 40, 100, 20);
    button1.backgroundColor = UIColor.lightGrayColor;
    [self.view addSubview:button1];
    [button1 addTarget:self action:@selector(actionOfJudge:) forControlEvents:UIControlEventTouchUpInside];
}


- (void)shareToOtherApp {
    share = [[SQSocialShare alloc] initWithTitie:@"哈哈哈" activityImageUrl:[NSURL URLWithString:urlstr2] linkUrl:[NSURL URLWithString:urlstr1]];
    [share presentSocialShareWithViewController:self];
}

- (void)openByOtherApp {
    //这里一定要强持有!!!不然无法分享
    NSString *str = @"https://yiqibao.oss-cn-zhangjiakou.aliyuncs.com/yiqb50b03177a247f9c1950172ed904cf752/2021/08/30/1630295380766jKPOf/%E8%B4%B9%E7%94%A8%E7%B1%BB%E5%9E%8B.xls";
    open = [[SQSocialOpen alloc] initWithUrl:[NSURL URLWithString:str]];
    [open presentSocialOpenWithViewController:self];
    
}

- (void)actionOfJudge:(UIButton *)btn {

    NSString *title = btn.titleLabel.text;
    NSLog(@"%@", title);
    APPType ttype = [self.dataDic[title] integerValue];
    BOOL isinstall = [SQSocialUnits judgeIsInstallThirdAppWithType:ttype];
    NSLog(@"%d", isinstall);
    
    
}


@end
