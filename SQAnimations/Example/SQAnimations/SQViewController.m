//
//  SQViewController.m
//  SQAnimations
//
//  Created by 黄双全 on 12/14/2020.
//  Copyright (c) 2020 黄双全. All rights reserved.
//

#import "SQViewController.h"
#import "SQPlayAnimationViewController.h"

@interface SQViewController () <UITableViewDelegate, UITableViewDataSource>

@property (nonatomic,strong) NSArray *animationArr;

@property (nonatomic,strong) UITableView *tableView;

@end

@implementation SQViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStyleGrouped];
    [self.view addSubview:self.tableView];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    
    
    self.animationArr = @[@"earth",
                          @"loading",
                          @"loading2",
                          @"圣诞节",
                          @"手机",
                          @"水滴",
                          @"烟花",
                          @"打扫",
                          @"corn",
                          @"waterfill",
                          @"loading3",
                          @"launchLoading"];
    
    
}



#pragma mark UITableViewDelegates:
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.animationArr.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *jsonName = self.animationArr[indexPath.row];
    static NSString *indextify = @"cell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:indextify];
    if (cell==nil) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:indextify];
        cell.textLabel.text = jsonName;
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *jsonName = self.animationArr[indexPath.row];
    SQPlayAnimationViewController *next = [[SQPlayAnimationViewController alloc] init];
    next.title = jsonName;
    [self presentViewController:next animated:YES completion:nil];
}



@end
