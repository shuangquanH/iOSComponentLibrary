//
//  SQASyncTableViewController.m
//  SQUtils_Example
//
//  Created by 爵耳 on 2021/9/14.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQASyncTableViewController.h"
#import "SQAsyncDraw.h"
#import "SQDeviceExpand.h"
#import "YYWebImage.h"


@interface AsyncTableViewCell : SQBaseTableViewCell

@property (nonatomic,strong) UIImage *contentImage;

@end

@implementation AsyncTableViewCell {
    UIImageView *_timageView;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        _timageView = [[UIImageView alloc] init];
        _timageView.contentMode = UIViewContentModeCenter;
        [self addSubview:_timageView];
    }
    return self;
}


- (void)layoutSubviews {
    _timageView.frame = self.bounds;
}

- (void)setContentImage:(UIImage *)contentImage {
    _timageView.image = contentImage;
}

- (void)dealloc {
    NSLog(@"cell销毁了...");
}
@end








@interface SQASyncTableViewController () <UITableViewDelegate, UITableViewDataSource>

@property (nonatomic,strong) SQBaseTableView *tableView;

@property (nonatomic,strong) NSMutableArray *data;

@property (nonatomic,strong) NSMutableArray *heightData;


@end

@implementation SQASyncTableViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = @"高性能列表";
    self.view = self.tableView;
    [self initData];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.data.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSNumber *number = self.heightData[indexPath.row];
    return [number intValue];
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(AsyncTableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    [cell sqShowCellAnimation];
}
- (void)tableView:(UITableView *)tableView didEndDisplayingCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
}

- (SQBaseTableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    AsyncTableViewCell *cell = [AsyncTableViewCell cellWithTableView:tableView];
    if ([self.data[indexPath.row] isKindOfClass:UIImage.class]) {
        cell.contentImage = self.data[indexPath.row];
    }
    return cell;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
}



#pragma mark lazyLoads:
- (SQBaseTableView *)tableView {
    if (!_tableView) {
        _tableView = [[SQBaseTableView alloc] initWithFrame:self.view.bounds];
        _tableView.contentInset = UIEdgeInsetsMake(KNAV_HEIGHT, 0, 0, 0);
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.rowHeight = 300;
    }
    return _tableView;
}

- (NSMutableArray *)data {
    if (!_data) {
        _data = [NSMutableArray array];
    }
    return _data;
}

- (NSMutableArray *)heightData {
    if (!_heightData) {
        _heightData = [NSMutableArray array];
    }
    return _heightData;
}








- (void)initData {
    NSArray *titleArr = @[@"CCTV5直播世预赛关键战！国足对阵越南，2连败后能否迎来首胜?", @"K甲火豹被曝吃女性红利，靠女队拿下名额，转头全员换成男选手", @"360、蚂蚁、腾讯、美团、苏宁、百度……掀起网络小贷增资潮，50亿元起步，意欲何为？", @"统一进入倒计时？台记者问解放军演练劝降是否针对台，国台办回应"];
    
    NSArray *heightArr = @[@100, @220, @340, @460];
    
    CGFloat margin = 10;
    UIFont *titleFont = [UIFont systemFontOfSize:16];
    int lineImageCunt = 3;
    CGFloat imagesize = (KAPP_WIDTH-margin*5)/lineImageCunt;
    
    
    for (int i = 0; i<100; i++) {
        
        
        [self.data addObject:@""];
        
        int height = [heightArr[arc4random()%heightArr.count] intValue];
        
        [self.heightData addObject:@(height)];
        
        
        NSString *title = [NSString stringWithFormat:@"%d: %@", i, titleArr[arc4random()%4]];
        
        CGFloat titleHeight = [title sqGetHeightWithFont:titleFont width:KAPP_WIDTH-margin*2];
        
        SQAsyncDraw *asyncd = [[SQAsyncDraw alloc] init];
        
        [asyncd asyncDrawLineWithStart:CGPointMake(0, 0) end:CGPointMake(KAPP_WIDTH, 0) lineWidth:0.5 color:UIColor.lightGrayColor];
        
        [asyncd asyncDrawWithText:title frame:CGRectMake(margin, margin, KAPP_WIDTH-margin*2, titleHeight) attribute:@{NSFontAttributeName:titleFont, NSForegroundColorAttributeName:UIColor.blackColor}];
        
        if (height==[heightArr[1] intValue]) {
            int imageCount = arc4random()%lineImageCunt+1;
            for (int i = 0; i<imageCount; i++) {
                CGRect frame = CGRectMake(margin+(margin+imagesize)*i, titleHeight+margin*2, imagesize, imagesize);
                int imgindex = arc4random() % 2;
                if (imgindex==0) {
                    [asyncd asyncDrawWithImage:[UIImage imageNamed:@"contentImg"] frame:frame];
                } else {
                    [asyncd asyncDrawWithImage:[UIImage imageNamed:@"timage"] frame:frame];
                }
            }
        }
        
        if (height==[heightArr[2] intValue]) {
            for (int line = 0; line<2; line++) {
                int imageCount = arc4random()%lineImageCunt+1;
                if (line==0) {
                    imageCount = lineImageCunt;
                }
                for (int i = 0; i<imageCount; i++) {
                    CGRect frame = CGRectMake(margin+(margin+imagesize)*i, titleHeight+margin*2+(margin+imagesize)*line, imagesize, imagesize);
                    int imgindex = arc4random() % 3;
                    if (imgindex==0) {
                        [asyncd asyncDrawWithImage:[UIImage imageNamed:@"contentImg"] frame:frame];
                    } else {
                        [asyncd asyncDrawWithImage:[UIImage imageNamed:@"timage"] frame:frame];
                    }
                }
            }
        }
        
        if (height==[heightArr[3] intValue]) {
            for (int line = 0; line<3; line++) {
                int imageCount = arc4random()%lineImageCunt+1;
                if (line==0 || line==1) {
                    imageCount = lineImageCunt;
                }
                for (int i = 0; i<imageCount; i++) {
                    CGRect frame = CGRectMake(margin+(margin+imagesize)*i, titleHeight+margin*2+(margin+imagesize)*line, imagesize, imagesize);
                    int imgindex = arc4random() % 3;
                    if (imgindex==0) {
                        [asyncd asyncDrawWithImage:[UIImage imageNamed:@"contentImg"] frame:frame];
                    } else {
                        [asyncd asyncDrawWithImage:[UIImage imageNamed:@"timage"] frame:frame];
                    }
                }
            }
        }

        NSMutableParagraphStyle *paragraphStyle = NSMutableParagraphStyle.new;
        paragraphStyle.alignment                = NSTextAlignmentRight;
        [asyncd asyncDrawWithText:@"---新华网" frame:CGRectMake(KAPP_WIDTH-100-margin, height-margin-14, 100, 14) attribute:@{NSFontAttributeName:[UIFont systemFontOfSize:12], NSForegroundColorAttributeName:UIColor.grayColor, NSParagraphStyleAttributeName:paragraphStyle}];
        
        NSString *heightStr = [NSString stringWithFormat:@"高度:%d", height];
        [asyncd asyncDrawWithText:heightStr frame:CGRectMake(margin, height-14-margin, 100, 14) attribute:@{NSFontAttributeName:[UIFont systemFontOfSize:12], NSForegroundColorAttributeName:UIColor.blackColor}];
        
        
        [asyncd startDrawFrame:CGRectMake(0, 0, KAPP_WIDTH, height) complete:^(UIImage * _Nonnull img) {
            _data[i] = img;
            NSIndexPath *index = [NSIndexPath indexPathForRow:i inSection:0];
            AsyncTableViewCell *cell = [self.tableView cellForRowAtIndexPath:index];
            if (cell) {
                cell.contentImage = img;
                NSLog(@"%@--%@", index, cell);
            }
        }];
    }
}

- (void)dealloc
{
    NSLog(@"列表销毁了");
}

@end
