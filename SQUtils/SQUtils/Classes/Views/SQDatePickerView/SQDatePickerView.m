//
//  SQDatePickerView.m
//  QingYouProject
//
//  Created by qwuser on 2019/6/11.
//  Copyright © 2019 ccyouge. All rights reserved.
//

#import "SQDatePickerView.h"
#import "SQMacroFile.h"
#import "UIView+SQExtension.h"
#import "NSString+SQExtension.h"

#define KRLMargin       10//左右间距
#define KViewHeight     280//高度
#define KPickerHeight   240//选择框高度
#define KPickerRow      40//行高
#define KPickerTitle    @"请选择时间"
#define KPickerCancle   @"取消"
#define KPickerCommit   @"确定"

@interface SQDatePickerView () <UIPickerViewDelegate, UIPickerViewDataSource>

@property (nonatomic, copy)     NSString        *formatter;
@property (strong, nonatomic)   UIPickerView    *pickerView; // 选择器
@property (nonatomic, strong)   UILabel         *topTitleLabel;
@property (nonatomic, strong)   UIButton        *cancelButton;
@property (nonatomic, strong)   UIButton        *sureButton;
@property (nonatomic, strong)   UIView          *partLine;

@property (nonatomic, strong)   NSMutableArray        *dataSourceArr;
@property (nonatomic, strong)   NSMutableArray        *selDateArr;


@end
@implementation SQDatePickerView


- (instancetype)initWithFormatter:(NSString *)formatter
{
    self = [super init];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        self.formatter = formatter;
        [self addPickerView];
        [self addTopToolBar];
        [self setupFrame];
    }
    return self;
}

- (void)addPickerView {
    _pickerView = [[UIPickerView alloc] init];
    _pickerView.backgroundColor = [UIColor whiteColor];
    _pickerView.dataSource = self;
    _pickerView.delegate = self;
    _pickerView.showsSelectionIndicator = YES;
    [self addSubview:_pickerView];
}

- (void)addTopToolBar {
    _topTitleLabel = [[UILabel alloc] init];
    _topTitleLabel.textAlignment = NSTextAlignmentCenter;
    _topTitleLabel.text = KPickerTitle;
    [self addSubview:_topTitleLabel];
    
    _cancelButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [_cancelButton setTitle:KPickerCancle forState:UIControlStateNormal];
    _cancelButton.titleLabel.font = [UIFont systemFontOfSize:14];
    [_cancelButton setTitleColor:kCOLOR_999 forState:UIControlStateNormal];
    [self addSubview:_cancelButton];
    [_cancelButton addTarget:self action:@selector(closeView) forControlEvents:UIControlEventTouchUpInside];
    
    _sureButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [_sureButton setTitle:KPickerCommit forState:UIControlStateNormal];
    _sureButton.titleLabel.font = [UIFont systemFontOfSize:14];
    [_sureButton setTitleColor:KCOLOR_MAIN forState:UIControlStateNormal];
    [self addSubview:_sureButton];
    [_sureButton addTarget:self action:@selector(sureAction) forControlEvents:UIControlEventTouchUpInside];
    
    _partLine = [[UIView alloc] init];
    [self addSubview:_partLine];
}

- (void)setupFrame {
    CGFloat width = KAPP_WIDTH;
    self.frame = CGRectMake(0, 0, width, KViewHeight);
    _pickerView.frame = CGRectMake(KRLMargin, KViewHeight-KPickerHeight,
                                   self.frame.size.width-2*KRLMargin, KPickerHeight);
    
    _topTitleLabel.frame = CGRectMake(0, 0, self.frame.size.width, 40);
    _cancelButton.frame = CGRectMake(KRLMargin, 0, 40, 40);
    _sureButton.frame = CGRectMake(self.frame.size.width-KRLMargin-40, 0, 40, 40);
    _partLine.frame = CGRectMake(0, 39.5, self.frame.size.width, 0.5);
}



- (void)sureAction {
    if (self.delegate) {
        [self.delegate didSelectedDate:self.selDateArr];
    }
    [self closeView];
}

- (void)showView {
    if ([NSString isNullStr:self.formatter]) {
        NSLog(@"请传入时间格式!!");
        return;
    }
    [self refreshDay];
    [self.dataSourceArr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSDictionary *dic = self.dataSourceArr[idx];
        NSArray *dataArr = dic[@"data"];
        NSInteger selIdx = [self.selDateArr[idx] integerValue];
        NSInteger rowIndex = [dataArr indexOfObject:[NSString stringWithFormat:@"%ld", selIdx]];
        if ([self haveYear]&&idx==0) {
            [self.pickerView selectRow:rowIndex inComponent:idx animated:YES];
        } else {
            [self.pickerView selectRow:rowIndex+dataArr.count*50 inComponent:idx animated:YES];
        }
    }];
    [self animationWithShowOrClose:YES];
}
- (void)closeView {
    [self animationWithShowOrClose:NO];
    if (self.delegate && [self.delegate respondsToSelector:@selector(cancelSelectDate)]) {
        [self.delegate cancelSelectDate];
    }
}
- (void)animationWithShowOrClose:(BOOL)isShow {
    if (isShow) {
        UIView *keyView = [UIApplication sharedApplication].keyWindow;
        [keyView addSubview:self];
        self.sqCenterY = KAPP_HEIGHT;
        //动画效果:动画时间,延迟时间,d弹性效果(越大越弱),动画速度
        [UIView animateWithDuration:.3 delay:0 usingSpringWithDamping:0.8 initialSpringVelocity:0.1 options:UIViewAnimationOptionAllowUserInteraction animations:^{
            self.center = keyView.center;
        } completion:nil];
        
    } else {
        [self removeFromSuperview];
    }
}

/** 设置时间格式  */
- (void)setFormatter:(NSString *)formatter {
    _formatter = formatter;
    _dataSourceArr = [NSMutableArray array];
    
    if ([self haveYear]) {
        NSMutableDictionary *dic = @{@"data":[self getYearArr],@"type":@"年"}.mutableCopy;
        [_dataSourceArr addObject:dic];
    }
    
    if ([self haveMonth]) {
        NSMutableDictionary *dic = @{@"data":[self getMonthArr], @"type":@"月"}.mutableCopy;
        [_dataSourceArr addObject:dic];
    }
    
    if ([self haveDay]) {
        NSMutableDictionary *dic = @{@"data":[self getDayArr], @"type":@"日"}.mutableCopy;
        [_dataSourceArr addObject:dic];
    }
    
    if ([self haveHour]) {
        NSMutableDictionary *dic = @{@"data":[self getHourArr], @"type":@"时"}.mutableCopy;
        [_dataSourceArr addObject:dic];
    }
    if ([self haveMinute]) {
        NSMutableDictionary *dic = @{@"data":[self getMinuteArr], @"type":@"分"}.mutableCopy;
        [_dataSourceArr addObject:dic];
    }
    
    [self setCurrentSelectDate];
}
- (void)setCurrentSelectDate {
    if (!_selDate) {
        NSDate *date = [NSDate date];
        NSDateFormatter* dateFormatter = [[NSDateFormatter alloc]init];
        [dateFormatter setDateFormat:self.formatter];
        self.selDate = [dateFormatter stringFromDate:date];//获取当前时间
    }
}

/** 设置选中的时间  */
- (void)setSelDate:(NSString *)selDate {
    _selDate = selDate;
    NSString *newDate = [[selDate stringByReplacingOccurrencesOfString:@"-" withString:@" "] stringByReplacingOccurrencesOfString:@":" withString:@" "];
    self.selDateArr = [NSMutableArray arrayWithArray:[newDate componentsSeparatedByString:@" "]];
}


- (BOOL)haveYear {
    if ([_formatter containsString:@"y"]) {
        return YES;
    }
    return NO;
}
- (BOOL)haveMonth {
    if ([_formatter containsString:@"M"]) {
        return YES;
    }
    return NO;
}
- (BOOL)haveDay {
    if ([_formatter containsString:@"d"]) {
        return YES;
    }
    return NO;
}
- (BOOL)haveHour {
    if ([_formatter containsString:@"H"]) {
        return YES;
    }
    return NO;
}
- (BOOL)haveMinute {
    if ([_formatter containsString:@"m"]) {
        return YES;
    }
    return NO;
}



/// 获取年份
- (NSMutableArray *)getYearArr {
    NSMutableArray *yearArr = [NSMutableArray array];
    for (int i = 1970; i < 2099; i ++) {
        [yearArr addObject:[NSString stringWithFormat:@"%d", i]];
    }
    return yearArr;
}

/// 获取月份
- (NSMutableArray *)getMonthArr {
    NSMutableArray *monthArr = [NSMutableArray array];
    for (int i = 1; i <= 12; i ++) {
        [monthArr addObject:[NSString stringWithFormat:@"%d", i]];
    }
    return monthArr;
}
/// 获取当前月的天数
- (NSMutableArray *)getDayArr {
    NSMutableArray *dayArr = [NSMutableArray array];
    for (int i = 1; i <= 31; i ++) {
        [dayArr addObject:[NSString stringWithFormat:@"%d", i]];
    }
    return dayArr;
}
/// 获取小时
- (NSMutableArray *)getHourArr {
    NSMutableArray *hourArr = [NSMutableArray array];
    for (int i = 0; i < 24; i ++) {
        [hourArr addObject:[NSString stringWithFormat:@"%d", i]];
    }
    return hourArr;
}
/// 获取分钟
- (NSMutableArray *)getMinuteArr {
    NSMutableArray *minuteArr = [NSMutableArray array];
    for (int i = 0; i < 60; i ++) {
        [minuteArr addObject:[NSString stringWithFormat:@"%d", i]];
    }
    return minuteArr;
}



#pragma mark - UIPickerViewDelegate and UIPickerViewDataSource
/// UIPickerView返回多少组
- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView{
    return self.dataSourceArr.count;
}

/// UIPickerView返回每组多少条数据
- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component{
    NSDictionary *dic = self.dataSourceArr[component];
    NSArray *dataArr = dic[@"data"];
    if ([self haveYear]&&component==0) {
        return  dataArr.count;
    } else {
        return dataArr.count*100;
    }
}
/// UIPickerView返回每一行的高度
- (CGFloat)pickerView:(UIPickerView *)pickerView rowHeightForComponent:(NSInteger)component {
    return KPickerRow;
}
/// UIPickerView返回每一行的View
-(UIView *)pickerView:(UIPickerView *)pickerView viewForRow:(NSInteger)row forComponent:(NSInteger)component reusingView:(UIView *)view {
    UILabel *label;
    if (!view) {
        label = [self creatPickLabel];
    } else {
        label = (UILabel *)view;
    }
    NSDictionary *dic   = self.dataSourceArr[component];
    NSArray *dataArr    = dic[@"data"];
    NSInteger tindex = row%dataArr.count;
    label.text = [NSString stringWithFormat:@"%@%@", dataArr[tindex], dic[@"type"]];
    return label;
}

- (UILabel  *)creatPickLabel {
    UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(0.0, 0.0, self.frame.size.width, KPickerRow)];
    label.font = [UIFont systemFontOfSize:15];
    label.textAlignment = NSTextAlignmentCenter;
    return label;
}
/// UIPickerView选择哪一行
- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component {
    NSDictionary *dic = self.dataSourceArr[component];
    NSArray *dataArr = dic[@"data"];
    NSInteger tindex = row%dataArr.count;
    [self.selDateArr replaceObjectAtIndex:component withObject:dataArr[tindex]];
    if (component==0||component==1) {
        [self refreshDay];
    }
    NSLog(@"%@", self.selDateArr);
}



/** 刷新日  */
- (void)refreshDay {
    if ([self haveDay]&&[self haveMonth]) {
        NSInteger year = [self.selDateArr[0] integerValue];
        NSInteger month = [self.selDateArr[1] integerValue];
        
        NSMutableArray *arr = [NSMutableArray array];
        for (int i = 1; i < [self getDayNumber:year month:month].integerValue + 1; i ++) {
            [arr addObject:[NSString stringWithFormat:@"%d", i]];
        }//重新设置dataArray中的天数组
        [self.dataSourceArr[2] setValue:arr forKey:@"data"];
        [self.pickerView reloadComponent:2];
    }
}

/** 获取闰月  */
- (NSString *)getDayNumber:(NSInteger)year month:(NSInteger)month{
    NSArray *days = @[@"31", @"28", @"31", @"30", @"31", @"30", @"31", @"31", @"30", @"31", @"30", @"31"];
    if (2 == month && 0 == (year % 4) && (0 != (year % 100) || 0 == (year % 400))) {
        return @"29";
    }
    return days[month - 1];
}



- (void)dealloc
{
    NSLog(@"时间选择器移除");
}
@end
