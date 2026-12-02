//
//  SQDatePickerView.h
//  QingYouProject
//
//  Created by qwuser on 2019/6/11.
//  Copyright © 2019 ccyouge. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol SQDatePickerViewDelegate <NSObject>
/** 返回[@"2019", @"10", @"12", @"19"]  */
- (void)didSelectedDate:(NSArray *)dateArr;
- (void)cancelSelectDate;
@end


@interface SQDatePickerView : UIView

/** 初始化方法  */
//formatter:时间格式:
/** eg:
        @"yyyy-MM-dd HH:mm"
        @"yyyy-MM-dd HH"
        @"yyyy-MM-dd"
        @"yyyy-MM"
 */
- (instancetype)initWithFormatter:(NSString *)formatter;

/**
 回调代理:
 */
@property (nonatomic, weak)  id <SQDatePickerViewDelegate>  delegate;




/** 传入默认选中时间: (同属性formatter的格式一致)
        eg:
            @"2019-03-12 12:33"
            @"2019-03-12 12"
            @"2019-03-12"
            @"2019-03"
 */
/** 非必填,    默认为当前时间  */
@property (nonatomic, copy)   NSString        *selDate;




- (void)showView;
- (void)closeView;

@end

NS_ASSUME_NONNULL_END
