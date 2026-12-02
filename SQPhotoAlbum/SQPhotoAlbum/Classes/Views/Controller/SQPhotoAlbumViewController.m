//
//  SQPhotoAlbumViewController.m
//  SQPhotoAlbum_Example
//
//  Created by 爵耳 on 2021/6/28.
//  Copyright © 2021 黄双全. All rights reserved.
//

#import "SQPhotoAlbumViewController.h"
#import "SQPhotoListViewController.h"
#import "SQAlbumConfigure.h"

@interface SQPhotoAlbumViewCell : UITableViewCell


@property (nonatomic,strong) CALayer *line;

@end

@implementation SQPhotoAlbumViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.imageView.contentMode = UIViewContentModeScaleAspectFill;
        self.imageView.clipsToBounds = YES;
        self.line = [CALayer layer];
        self.line.backgroundColor = [UIColor lightGrayColor].CGColor;
        [self.layer addSublayer:self.line];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat imgW = (self.frame.size.height-20);
    self.imageView.frame = CGRectMake(10, 10, imgW, imgW);
    
    self.textLabel.frame = CGRectMake(30+imgW, 20, 300, 20);
    self.detailTextLabel.frame = CGRectMake(30+imgW, 40, 300, 20);
    self.line.frame = CGRectMake(10, self.frame.size.height-0.5, self.frame.size.width-20, 0.5);
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    //不用让他常亮
}
@end



@interface SQPhotoAlbumViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic,strong) UITableView *tableView;
@end

@implementation SQPhotoAlbumViewController




- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = @"相册列表";
    [self setRightBarButtonWithText:@"取消" target:self selecter:@selector(actionOfCloseWithoutAnimation:)];
    [self configureTableView];
}

- (void)configureTableView {
    _tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStylePlain];
    _tableView.delegate = self;
    _tableView.dataSource = self;
    _tableView.rowHeight = 100;
    _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.view addSubview:_tableView];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.manager.getAllAlbumCount;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *indentifier = @"assetsCollectionCell";
    SQPhotoAlbumViewCell *cell = [tableView dequeueReusableCellWithIdentifier:indentifier];
    if (cell == nil) {
        cell = [[SQPhotoAlbumViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:indentifier];
    }
    cell.textLabel.text = [self.manager getCollectionNameWithIndex:indexPath.row];
    [self.manager requestAlbumImageWithSynchronous:YES needHighQuality:YES index:indexPath.row imageSize:[SQAlbumConfigure sharedConfig].thumbnailSize complete:^(UIImage * _Nullable result) {
        cell.imageView.image = result;
    }];
    NSInteger count = [self.manager getCollectionImageCountWithIndex:indexPath.row];
    cell.detailTextLabel.text = [NSString stringWithFormat:@"共%ld张图片", count];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self.manager setCurrentAlbumWithIndex:indexPath.row];
    SQPhotoListViewController *vc = [[SQPhotoListViewController alloc] initWithManager:self.manager];
    vc.title = self.manager.getCurrentAlbumTitle;
    [self.navigationController pushViewController:vc animated:YES];
}

@end
