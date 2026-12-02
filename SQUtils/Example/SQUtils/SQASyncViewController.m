//
//  SQASyncViewController.m
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/7.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQASyncViewController.h"
#import "SQAsyncDraw.h"
#import "NSString+SQExtension.h"

static NSString *asyncText = @"这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的这个是异步绘制的";

@interface SQASyncViewController ()
@property (nonatomic,strong) UIImageView *imageView;
@end

@implementation SQASyncViewController

- (void)viewWillLayoutSubviews {
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.greenColor;
    self.imageView = [[UIImageView alloc] initWithFrame:self.view.frame];
    [self.view addSubview:self.imageView];
    
    [self.imageView sqShowPlaceholdWithImage:[UIImage imageNamed:@"contentImg"] withText:@"网络出错了..." topOffet:KNAV_HEIGHT imageMargin:40 withRefreshButton:@"刷新" refreshTarget:self refreshSelect:@selector(refresh)];
    
//    [self.imageView sqShowPlaceholdWithText:@"网络错误..." topOffet:KAPP_HEIGHT/2.0 withRefreshButton:@"刷新" refreshTarget:self refreshSelect:@selector(refresh)];
}

- (void)refresh {
    [self draw];
    [self.imageView sqDisMissPlaceholdView];
}


- (void)draw {
    WeakSelf(weak_self);
    
    SQAsyncDraw *asyncd = [[SQAsyncDraw alloc] init];
    
    NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc] init];
    paragraphStyle.lineSpacing = 10;// 字体的行间距
    paragraphStyle.firstLineHeadIndent = 20.0f;//首行缩进
    paragraphStyle.alignment = NSTextAlignmentJustified;//（两端对齐的）文本对齐方式：（左，中，右，两端对齐，自然）
//    paragraphStyle.lineBreakMode = NSLineBreakByTruncatingTail;//结尾部分的内容以……方式省略 ( "...wxyz" ,"abcd..." ,"ab...yz")
//    paragraphStyle.headIndent = 20;//整体缩进(首行除外)
//    paragraphStyle.tailIndent = 20;//
    paragraphStyle.minimumLineHeight = 10;//最低行高
    paragraphStyle.maximumLineHeight = 20;//最大行高
    paragraphStyle.paragraphSpacing = 15;//段与段之间的间距
    paragraphStyle.paragraphSpacingBefore = 20;//段首行空白空间/* Distance between the bottom of the previous paragraph (or the end of its paragraphSpacing, if any) and the top of this paragraph. */
    paragraphStyle.baseWritingDirection = NSWritingDirectionLeftToRight;//从左到右的书写方向（一共➡️三种）
    paragraphStyle.lineHeightMultiple = 15;/* Natural line height is multiplied by this factor (if positive) before being constrained by minimum and maximum line height. */
    paragraphStyle.hyphenationFactor = 0;//连字属性 在iOS，唯一支持的值分别为0和1
    
    NSDictionary *attributes = @{
        NSParagraphStyleAttributeName:paragraphStyle,
        NSFontAttributeName:[UIFont systemFontOfSize:16],
        NSForegroundColorAttributeName:UIColor.blueColor,
    };
    
    
    [asyncd asyncDrawWithImage:[UIImage imageNamed:@"timage.png"] frame:CGRectMake(0, KNAV_HEIGHT, KAPP_WIDTH, KAPP_WIDTH+50)];
    
//    CGFloat heght = [asyncText sqGetHeightWithFont:[UIFont systemFontOfSize:16] width:KAPP_WIDTH-40 lineSpace:10];
    
    CGFloat heght = [asyncText sqGetHeightWithFont:[UIFont systemFontOfSize:16] width:KAPP_WIDTH-40 paragraphStyle:paragraphStyle]+10;
    
    [asyncd asyncDrawWithText:asyncText frame:CGRectMake(20, KNAV_HEIGHT+KAPP_WIDTH+60, KAPP_WIDTH-40, heght) attribute:attributes];
    
    [asyncd asyncDrawLineWithStart:CGPointMake(0, KNAV_HEIGHT+KAPP_WIDTH+60+heght) end:CGPointMake(KAPP_WIDTH, KNAV_HEIGHT+KAPP_WIDTH+60+heght) lineWidth:1.2 color:UIColor.redColor];
    
    [asyncd startDrawFrame:self.view.bounds complete:^(UIImage * _Nonnull img) {
        weak_self.imageView.image = img;
    }];
}



- (void)dealloc {
    NSLog(@"%@已经销毁了!", self);
}


@end
