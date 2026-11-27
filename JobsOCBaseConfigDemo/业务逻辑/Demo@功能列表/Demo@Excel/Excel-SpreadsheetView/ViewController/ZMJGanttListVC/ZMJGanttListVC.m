//
//  ZMJGanttListVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "ZMJGanttListVC.h"

@interface ZMJGanttListVC ()
/// UI
Prop_strong()SpreadsheetView *spreadsheetView;
Prop_strong()ZMJTipView *tipView;
Prop_strong()ZMJPreferences *preferences;
Prop_strong()ZMJTaskView *taskView;
/// Data
Prop_assign()ZMJDisplayMode displayMode;
Prop_strong()NSDate *startDate;
Prop_strong()NSDate *endDate;
Prop_strong()NSMutableArray<NSDate *> *years;
Prop_strong()NSMutableArray<NSDate *> *weeks;
Prop_strong()NSMutableArray<NSDate *> *months;
Prop_strong()NSMutableArray<NSDate *> *days;
Prop_strong()NSMutableArray<ZMJTask *> *tasks;
Prop_strong()NSMutableArray<UIColor *> *colors;

@end

@implementation ZMJGanttListVC
- (void)dealloc{
    JobsNotificationCenter.remove(self);
    JobsLog(@"%@",JobsLocalFunc);
}

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsLoadView{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super loadView];
        if ([self.requestParams isKindOfClass:UIViewModel.class]) {
            self.byViewModel((UIViewModel *)self.requestParams);
            if(self.viewModel.pushOrPresent != ComingStyle_Unknown){
                self.byPushOrPresent(self.viewModel.pushOrPresent);
            }
        }
        self.viewModel
            .byBackBtnTitleModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"返回".jobsTr());
            })
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data
                    .byTextCor(JobsLabelColor)
                    .byText(@"ZMJGanttList".jobsTr())
                    .byFont(UIFontWeightRegularSize(18));
            })
            // 使用原则：底图有 + 底色有 = 优先使用底图数据
            // 以下2个属性的设置，涉及到的UI结论 请参阅父类（BaseViewController）的私有方法：-(void)setBackGround
            // self.viewModel.bgImage = @"内部招聘导航栏背景图".img;/// self.gk_navBackgroundImage 和 self.bgImageView
            .byBgCor(RGBA_COLOR(255, 238, 221, 1))
            .byBgImage(@"新首页的底图".img)
            .byNavBgCor(RGBA_COLOR(255, 238, 221, 1));// self.gk_navBackgroundColor 和 self.view.backgroundColor        .byNavBgImage(@"导航栏左侧底图".img);
    };
}

- (void)viewDidLoad {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
            [super viewDidLoad];
            self.view.byBgColor(JobsSystemBackgroundColor);
            self.makeNavByAlpha(1);
        //    [self.bgImageView removeFromSuperview];
            self.spreadsheetView.byAlpha(1);
    };
}

-(void)viewWillAppear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(jobsViewWillAppear)))(self, @selector(jobsViewWillAppear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewWillAppear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
            [super viewWillAppear:animated];
        //    [self updateStatusBarCor:JobsOrangeColor];/// 在具体子类实现，不要写在父类
    };
}

-(void)viewWillLayoutSubviews{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(jobsViewWillLayoutSubviews)))(self, @selector(jobsViewWillLayoutSubviews));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewWillLayoutSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewWillLayoutSubviews];
        JobsLog(@"");
    };
}

-(void)viewDidLayoutSubviews{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(jobsViewDidLayoutSubviews)))(self, @selector(jobsViewDidLayoutSubviews));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLayoutSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLayoutSubviews];
        JobsLog(@"");
    };
}

-(void)viewDidAppear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(jobsViewDidAppear)))(self, @selector(jobsViewDidAppear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewDidAppear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidAppear:animated];
    };
}

-(void)viewWillDisappear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(jobsViewWillDisappear)))(self, @selector(jobsViewWillDisappear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewWillDisappear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
            [super viewWillDisappear:animated];
        //    [self restoreStatusBarCor];
    };
}

-(void)viewDidDisappear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(jobsViewDidDisappear)))(self, @selector(jobsViewDidDisappear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewDidDisappear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidDisappear:animated];
    };
}

-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
}

- (void)setDisplayMode:(ZMJDisplayMode)displayMode {
    _displayMode = displayMode;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//       [self.spreadsheetView reloadDataIfNeeded];
    });
}
/// 获取指定的日期当前月的第几周
-(JobsRetIntegerByDateBlock _Nonnull)getweekdayOrdinalWithDate{
    @jobs_weakify(self)
    return ^NSInteger(NSDate * date){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        NSCalendar * calendar = [NSCalendar.alloc initWithCalendarIdentifier:NSCalendarIdentifierGregorian]; // 指定日历的算法
        NSDateComponents *comps = [calendar components:NSCalendarUnitWeekday | NSCalendarUnitWeekdayOrdinal | NSCalendarUnitWeekOfMonth | NSCalendarUnitWeekOfYear fromDate:date];
        return comps.weekdayOrdinal;
    };
}
/// 获取指定的日期当年的第几月
-(JobsRetIntegerByDateBlock _Nonnull)getmonthOrdinalWithDate{
    @jobs_weakify(self)
    return ^NSInteger(NSDate * date){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        NSCalendar *calendar = [NSCalendar.alloc initWithCalendarIdentifier:NSCalendarIdentifierGregorian]; // 指定日历的算法
        NSDateComponents *comps = [calendar components:NSCalendarUnitWeekday | NSCalendarUnitWeekdayOrdinal | NSCalendarUnitWeekOfMonth | NSCalendarUnitWeekOfYear | NSCalendarUnitMonth fromDate:date];
        return comps.month;
    };
}
/// yyyy-MM
-(JobsRetStrByDateBlock _Nonnull)formateMonthLimmited{
    @jobs_weakify(self)
    return ^NSString *(NSDate * theDay){
        @jobs_strongify(self)
        if (!self) return nil;
        NSAssert(theDay != nil, @"theDay is null.");
        static NSDateFormatter * formatter = nil;
        if (!formatter) {
            formatter = NSDateFormatter.new;
            formatter.dateFormat = @"yyyy-MM";
        };return [formatter stringFromDate:theDay];
    };
}
/// yyyy
-(JobsRetStrByDateBlock _Nonnull)formateYearLimmited{
    @jobs_weakify(self)
    return ^NSString *(NSDate * theDay){
        @jobs_strongify(self)
        if (!self) return nil;
        NSAssert(theDay != nil, @"theDay is null.");
        static NSDateFormatter *formatter = nil;
        if (!formatter) {
            formatter = NSDateFormatter.new;
            formatter.dateFormat = @"yyyy";
        };return [formatter stringFromDate:theDay];
    };
}
/// 获取两个日期之间的所有日期，精确到天
- (NSArray<NSDate *> *)getDayArrayLeftDate:(NSDate *)aLeftDate rightDate:(NSDate *)aRightDate {
    if (!aLeftDate || !aRightDate) {
        return @[];
    }
    NSCalendar *calendar = [NSCalendar.alloc initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
    NSMutableArray<NSDate *> *days = NSMutableArray.array;
    NSDate *lastDay = [calendar startOfDayForDate:aRightDate];
    for (NSDate *day = [calendar startOfDayForDate:aLeftDate];
         day && [day compare:lastDay] != NSOrderedDescending;
         day = [calendar dateByAddingUnit:NSCalendarUnitDay value:1 toDate:day options:0]) {
        [days addObject:day];
    }
    return days.copy;
}
/// 计算日历日的差值，供任务定位到列
- (NSInteger)getDistanceLeftDate:(NSDate *)aLeftDate rightDate:(NSDate *)aRightDate {
    if (!aLeftDate || !aRightDate) {
        return 0;
    }
    NSCalendar *calendar = [NSCalendar.alloc initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
    NSDate *firstDay = [calendar startOfDayForDate:aLeftDate];
    NSDate *lastDay = [calendar startOfDayForDate:aRightDate];
    return [calendar components:NSCalendarUnitDay fromDate:firstDay toDate:lastDay options:0].day;
}
/// 日和星期几拼接
-(JobsRetStrByDateBlock _Nonnull)dailyAppendWeaklyForDate{
    return ^NSString *(NSDate *date) {
        if (!date) {
            return @"";
        }
        static NSDateFormatter *formatter;
        if (!formatter) {
            formatter = NSDateFormatter.new;
            formatter.calendar = [NSCalendar.alloc initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
            formatter.dateFormat = @"dd EEEEEE";
        }
        return [formatter stringFromDate:date];
    };
}

NSDate *dateFromString(NSString *dateStr) {
    static NSDateFormatter *formatter;
    if (!formatter) {
        formatter = NSDateFormatter.new;
        formatter.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
        formatter.calendar = [NSCalendar.alloc initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
        formatter.dateFormat = @"yyyy-MM-dd";
    }
    return [formatter dateFromString:dateStr];
}

NSString *date2String(NSDate *date) {
    static NSDateFormatter *formatter = nil;
    if (!formatter) {
        formatter = NSDateFormatter.new;
        formatter.dateFormat = @"yyyy-MM-dd hh:mm";
    };return [formatter stringFromDate:date];
}

NSInteger getMinIndex(NSInteger begin, NSInteger offset) {
    for (NSInteger i = offset; i >= 0; i--) {
        if (begin - offset >= 0) {
            return begin - offset;
        }
    };return 0;
}

- (JobsRetNSIntegerByVoidBlock _Nonnull)chartFallbackOffset {
    @jobs_weakify(self)
    return ^NSInteger{
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        switch (self.displayMode) {
            /// 处理 ZMJDisplayMode_daily 分支
            case ZMJDisplayMode_daily:
                return 0;
            /// 处理 ZMJDisplayMode_weekly 分支
            case ZMJDisplayMode_weekly:
                return 2;
            /// 处理 ZMJDisplayMode_monthly 分支
            case ZMJDisplayMode_monthly:
                return 5;
        };return 0;
    };
}

- (ZMJCellRange *)chartCellRangeForTask:(ZMJTask *)task row:(NSInteger)row fallbackOffset:(NSInteger)fallbackOffset {
    if (!task.startDate && !task.dueDate) {
        return nil;
    }
    NSInteger fromColumn = 0;
    NSInteger toColumn = 0;
    if (task.startDate && task.dueDate) {
        NSInteger startColumn = [self getDistanceLeftDate:self.startDate rightDate:task.startDate];
        NSInteger dueColumn = [self getDistanceLeftDate:self.startDate rightDate:task.dueDate];
        fromColumn = MIN(startColumn, dueColumn);
        toColumn = MAX(startColumn, dueColumn);
    } else if (task.startDate) {
        fromColumn = [self getDistanceLeftDate:self.startDate rightDate:task.startDate];
        toColumn = fromColumn + fallbackOffset;
    } else {
        toColumn = [self getDistanceLeftDate:self.startDate rightDate:task.dueDate];
        fromColumn = getMinIndex(toColumn, fallbackOffset);
    };return [ZMJCellRange cellRangeFrom:[Location locationWithRow:row column:fromColumn]
                                     to:[Location locationWithRow:row column:toColumn]];
}

-(JobsRetNSArrayZMJCellRangeByNSIntegerBlock _Nonnull)chartCellRangesWithFallbackOffset{
    @jobs_weakify(self)
    return ^NSArray<ZMJCellRange *> *(NSInteger fallbackOffset){
        @jobs_strongify(self)
        if (!self) return nil;
        NSMutableArray<ZMJCellRange *> *cellRanges = NSMutableArray.array;
        @jobs_weakify(self)
        [self.tasks enumerateObjectsUsingBlock:^(ZMJTask * _Nonnull task,
                                                 NSUInteger index,
                                                 BOOL * _Nonnull stop) {
            @jobs_strongify(self)
            ZMJCellRange *cellRange = [self chartCellRangeForTask:task
                                                              row:index + 2
                                                   fallbackOffset:fallbackOffset];
            if (cellRange) {
                cellRanges.add(cellRange);
            }
        }];return cellRanges.copy;
    };
}

-(JobsRetNSIntegerByZMJTaskBlock _Nonnull)chartStartColumnForTask{
    @jobs_weakify(self)
    return ^NSInteger(ZMJTask * task){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        ZMJCellRange *cellRange = [self chartCellRangeForTask:task
                                                          row:0
                                               fallbackOffset:self.chartFallbackOffset()];
        return cellRange ? cellRange.from.column : NSNotFound;
    };
}
#pragma mark —— Generate ZMJCellRanges
-(JobsRetNSArrayZMJCellRangeByNSIntegerBlock _Nonnull)yearCellRangesWithRow{
    @jobs_weakify(self)
    return ^NSArray<ZMJCellRange *> *(NSInteger row){
        @jobs_strongify(self)
        if (!self) return nil;
        static NSMutableArray<ZMJCellRange *> *_yearCellRanges = nil;
        if (_yearCellRanges == nil) {
            _yearCellRanges = NSMutableArray.array;
        }
        if (_yearCellRanges.count != 0) {
            return _yearCellRanges.copy;
        }
        Location *fromLocation = nil;
        Location *toLocation   = nil;
        for (NSDate *fristDayOfYear in self.years) {
            for (NSDate *date in self.days) {
                if ([date isEqualToDate:fristDayOfYear] ||
                    ([date isEqualToDate:self.days.lastObject] && [fristDayOfYear isEqualToDate:self.years.lastObject])) {
                    if ([self.days indexOfObject:date] > 0) {
                        toLocation = [Location locationWithRow:row column:[self.days indexOfObject:date] - 1];
                    }
                    BOOL addFlag = NO;
                    if (fromLocation && toLocation) {
                        [_yearCellRanges addObject:[ZMJCellRange cellRangeFrom:fromLocation
                                                                            to:toLocation]];
                        toLocation = nil;
                        addFlag    = YES;
                    }
                    fromLocation = [Location locationWithRow:row column:[self.days indexOfObject:date]];
                    if (addFlag && ![fristDayOfYear isEqualToDate:self.years.lastObject]) {
                        break;
                    }
                }
            }
        };return _yearCellRanges.copy;
    };
}

- (JobsRetNSArrayZMJCellRangeByVoidBlock _Nonnull)monthCellRanges {
    @jobs_weakify(self)
    return ^NSArray<ZMJCellRange *> *{
        @jobs_strongify(self)
        if (!self) return nil;
        return self.monthCellRangesWithRow(0);
    };
}

-(JobsRetNSArrayZMJCellRangeByNSIntegerBlock _Nonnull)monthCellRangesWithRow{
    @jobs_weakify(self)
    return ^NSArray<ZMJCellRange *> *(NSInteger row){
        @jobs_strongify(self)
        if (!self) return nil;
        NSMutableArray<ZMJCellRange *> *_monthCellRanges = NSMutableArray.array;
        Location *fromLocation = nil;
        Location *toLocation   = nil;
        for (NSDate *fristDayOfmonth in self.months) {
            for (NSDate *date in self.days) {
                if ([date isEqualToDate:fristDayOfmonth] ||
                    ([date isEqualToDate:self.days.lastObject] &&
                     [fristDayOfmonth isEqualToDate:self.months.lastObject])) {
                    if ([self.days indexOfObject:date] > 0) {
                        toLocation = [Location locationWithRow:row column:[self.days indexOfObject:date] - 1];
                    }
                    if (fromLocation && toLocation) {
                        _monthCellRanges.add([ZMJCellRange cellRangeFrom:fromLocation to:toLocation]);
                        toLocation   = nil;
                    }
                    fromLocation = [Location locationWithRow:row column:[self.days indexOfObject:date]];
                }
            }
        };return _monthCellRanges.copy;
    };
}

-(JobsRetNSArrayZMJCellRangeByNSIntegerBlock _Nonnull)weekCellRangesWithRow{
    @jobs_weakify(self)
    return ^NSArray<ZMJCellRange *> *(NSInteger row){
        @jobs_strongify(self)
        if (!self) return nil;
        static NSMutableArray<ZMJCellRange *> *_weekCellRanges = nil;
        if (_weekCellRanges == nil) {
            _weekCellRanges = NSMutableArray.array;
        }
        if (_weekCellRanges.count != 0) {
            return _weekCellRanges.copy;
        }
        Location *fromLocation = nil;
        Location *toLocation   = nil;
        for (NSDate *fristDayOfWeek in self.weeks) {
            for (NSDate *date in self.days) {
                if ([date isEqualToDate:fristDayOfWeek] ||
                    ([date isEqualToDate:self.days.lastObject] &&
                     [fristDayOfWeek isEqualToDate:self.weeks.lastObject])) {
                    if ([self.days indexOfObject:date] > 0) {
                        toLocation = [Location locationWithRow:row column:[self.days indexOfObject:date] - 1];
                    }
                    BOOL addFlag = NO;
                    if (fromLocation && toLocation) {
                        _weekCellRanges.add([ZMJCellRange cellRangeFrom:fromLocation to:toLocation]);
                        toLocation = nil;
                        addFlag    = YES;
                    }
                    fromLocation = [Location locationWithRow:row column:[self.days indexOfObject:date]];
                    if (addFlag && ![fristDayOfWeek isEqualToDate:self.weeks.lastObject]) {
                        break;
                    }
                }
            }
        };return _weekCellRanges.copy;
    };
}
#pragma mark —— SpreadsheetViewDataSource
-(NSInteger)numberOfColumns:(SpreadsheetView *)spreadsheetView{
    return self.jobsNumberOfColumns(spreadsheetView);
}

-(JobsRetNSIntegerBySpreadsheetViewBlock _Nonnull)jobsNumberOfColumns{
    @jobs_weakify(self)
    return ^NSInteger(SpreadsheetView * spreadsheetView){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        return MAX(0, (NSInteger)self.days.count - 1);
    };
}

-(NSInteger)numberOfRows:(SpreadsheetView *)spreadsheetView{
    return self.jobsNumberOfRows(spreadsheetView);
}

-(JobsRetNSIntegerBySpreadsheetViewBlock _Nonnull)jobsNumberOfRows{
    @jobs_weakify(self)
    return ^NSInteger(SpreadsheetView * spreadsheetView){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        return 2 + self.tasks.count;
    };
}

- (CGFloat)spreadsheetView:(SpreadsheetView *)spreadsheetView widthForColumn:(NSInteger)column {
    switch (self.displayMode) {
        /// 处理 ZMJDisplayMode_daily 分支
        case ZMJDisplayMode_daily:
            return 50.f;
            break;
        /// 处理 ZMJDisplayMode_weekly 分支
        case ZMJDisplayMode_weekly:
            return 50.f/3;
            break;
        /// 处理 ZMJDisplayMode_monthly 分支
        case ZMJDisplayMode_monthly:
            return 50.f/6;
            break;
    }
}

- (CGFloat)spreadsheetView:(SpreadsheetView *)spreadsheetView heightForRow:(NSInteger)row {
    if (row >= 0 && row <= 1) {
        return 30.f;
    } else {
        return 34.f;
    }
}

-(NSInteger)frozenColumns:(SpreadsheetView *)spreadsheetView{
    return self.jobsFrozenColumns(spreadsheetView);
}

-(JobsRetNSIntegerBySpreadsheetViewBlock _Nonnull)jobsFrozenColumns{
    @jobs_weakify(self)
    return ^NSInteger(SpreadsheetView * spreadsheetView){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        return 0;
    };
}

-(NSInteger)frozenRows:(SpreadsheetView *)spreadsheetView{
    return self.jobsFrozenRows(spreadsheetView);
}

-(JobsRetNSIntegerBySpreadsheetViewBlock _Nonnull)jobsFrozenRows{
    @jobs_weakify(self)
    return ^NSInteger(SpreadsheetView * spreadsheetView){
        @jobs_strongify(self)
        if (!self) return (NSInteger){0};
        return 2;
    };
}

-(NSArray<ZMJCellRange *> *)mergedCells:(SpreadsheetView *)spreadsheetView{
    return self.jobsMergedCells(spreadsheetView);
}

-(JobsRetNSArrayZMJCellRangeBySpreadsheetViewBlock _Nonnull)jobsMergedCells{
    @jobs_weakify(self)
    return ^NSArray<ZMJCellRange *> *(SpreadsheetView * spreadsheetView){
        @jobs_strongify(self)
        if (!self) return nil;
        NSMutableArray<ZMJCellRange *> *result = NSMutableArray.array;
        switch (self.displayMode) {
            /// 处理 ZMJDisplayMode_daily 分支
            case ZMJDisplayMode_daily:{
                NSArray<ZMJCellRange *> *titleHeader = self.monthCellRangesWithRow(0);
                NSArray<ZMJCellRange *> *charts = self.chartCellRangesWithFallbackOffset(self.chartFallbackOffset());
                [result addObjectsFromArray:titleHeader];
                [result addObjectsFromArray:charts];
            }break;
            /// 处理 ZMJDisplayMode_weekly 分支
            case ZMJDisplayMode_weekly:{
                NSArray<ZMJCellRange *> *titleHeader     = self.monthCellRangesWithRow(0);
                NSArray<ZMJCellRange *> *weekTitleHeader = self.weekCellRangesWithRow(1);
                NSArray<ZMJCellRange *> *charts = self.chartCellRangesWithFallbackOffset(self.chartFallbackOffset());
                [result addObjectsFromArray:titleHeader];
                [result addObjectsFromArray:weekTitleHeader];
                [result addObjectsFromArray:charts];
            }break;
            /// 处理 ZMJDisplayMode_monthly 分支
            case ZMJDisplayMode_monthly:{
                NSArray<ZMJCellRange *> *titleHeader      = self.yearCellRangesWithRow(0);
                NSArray<ZMJCellRange *> *monthTitleHeader = self.monthCellRangesWithRow(1);
                NSArray<ZMJCellRange *> *charts = self.chartCellRangesWithFallbackOffset(self.chartFallbackOffset());
                [result addObjectsFromArray:titleHeader];
                [result addObjectsFromArray:monthTitleHeader];
                [result addObjectsFromArray:charts];
            }break;
        };return result.copy;
    };
}

- (ZMJCell *)spreadsheetView:(SpreadsheetView *)spreadsheetView
               cellForItemAt:(NSIndexPath *)indexPath {
    NSInteger column = indexPath.column;
    NSInteger row    = indexPath.row;
    if (row < 2) {
        ZMJHeaderCell *cell = (ZMJHeaderCell *)[spreadsheetView dequeueReusableCellWithReuseIdentifier:ZMJHeaderCell.description forIndexPath:indexPath];
        NSString *title = @"";
        @jobs_weakify(self)
        if (row == 0) {
            switch (self.displayMode) {
                /// 处理 ZMJDisplayMode_daily 分支
                case ZMJDisplayMode_daily:
                /// 处理 ZMJDisplayMode_weekly 分支
                case ZMJDisplayMode_weekly:{
                    NSDate *(^getVilabelDateBlock)(NSInteger r, NSInteger c) = ^NSDate *(NSInteger r, NSInteger c) {
                        @jobs_strongify(self)
                        for (ZMJCellRange *range in self.monthCellRangesWithRow(r)) {
                            if (range.from.row == r && range.from.column == c) {
                                return self.months[[self.monthCellRangesWithRow(r) indexOfObject:range]];
                            }
                        };return nil;
                    };
                    title = self.formateMonthLimmited(getVilabelDateBlock(row, column));
                }break;
                /// 处理 ZMJDisplayMode_monthly 分支
                case ZMJDisplayMode_monthly:{
                    NSDate *(^getVilabelDateBlock)(NSInteger r, NSInteger c) = ^NSDate *(NSInteger r, NSInteger c) {
                        @jobs_strongify(self)
                        for (ZMJCellRange *range in self.yearCellRangesWithRow(r)) {
                            if (range.from.row == r && range.from.column == c) {
                                return self.years[[self.yearCellRangesWithRow(r) indexOfObject:range]];
                            }
                        };return nil;
                    };
                    title = self.formateYearLimmited(getVilabelDateBlock(row, column));
                }break;
            }
        } else {
            switch (self.displayMode) {
                /// 处理 ZMJDisplayMode_daily 分支
                case ZMJDisplayMode_daily:
                    title = self.dailyAppendWeaklyForDate(self.days[column]);
                    break;
                /// 处理 ZMJDisplayMode_weekly 分支
                case ZMJDisplayMode_weekly:{
                    NSInteger(^getVilabelIdxBlock)(NSInteger r, NSInteger c) = ^NSInteger(NSInteger r, NSInteger c) {
                        @jobs_strongify(self)
                        for (NSInteger idx = 0; idx < self.weekCellRangesWithRow(r).count; idx++) {
                            ZMJCellRange *range = self.weekCellRangesWithRow(r)[idx];
                            if (range.from.row == r && range.from.column == c) {
                                return idx;
                            }
                        };return 0;
                    };
                    title = [NSString stringWithFormat:@"第%ld周".jobsTr(),
                                       (long)self.getweekdayOrdinalWithDate(self.weeks[getVilabelIdxBlock(row, column)])];
                }break;
                /// 处理 ZMJDisplayMode_monthly 分支
                case ZMJDisplayMode_monthly:{
                    NSInteger(^getVilabelIdxBlock)(NSInteger r, NSInteger c) = ^NSInteger(NSInteger r, NSInteger c) {
                        @jobs_strongify(self)
                        for (NSInteger idx = 0; idx < self.monthCellRangesWithRow(r).count; idx++) {
                            ZMJCellRange *range = self.monthCellRangesWithRow(r)[idx];
                            if (range.from.row == r && range.from.column == c) {
                                return idx;
                            }
                        };return 0;
                    };
                    title = [NSString stringWithFormat:@"第%ld月".jobsTr(),
                                       (long)self.getmonthOrdinalWithDate(self.years[getVilabelIdxBlock(row, column)])];
                }break;
            }
        }
        cell.byBgColor(JobsSecondarySystemBackgroundColor);
        cell.btn.byTitle(title).byTitleCor(JobsLabelColor);
        cell.gridlines.left  = [GridStyle style:GridStyle_default width:0 color:nil];
        cell.gridlines.right = [GridStyle style:GridStyle_default width:0 color:nil];
        return cell;
    } else {
        ZMJChartBarCell *cell = (ZMJChartBarCell *)[spreadsheetView dequeueReusableCellWithReuseIdentifier:ZMJChartBarCell.description forIndexPath:indexPath];
        ZMJTask *task = self.tasks[row - 2];
        NSInteger start = self.chartStartColumnForTask(task);
        if (start == column) {
            UIColor *barColor = self.colors[(row - 2) % self.colors.count];
            cell.btn.byTitle(task.taskName)
                .byTitleCor(UIColor.blackColor)
                .byBgColor(barColor);
            if (task.startDate == nil) {
                cell.direction = ZMJDashlineDirectionLeft;
            } else if (task.dueDate == nil) {
                cell.direction = ZMJDashlineDirectionRight;
            } else {
                cell.direction = ZMJDashlineDirectionNone;
            }
            if (self.displayMode != ZMJDisplayMode_daily) {
                cell.gridlines.right = GridStyle.borderStyleNone;
            }
        } else {
            cell.btn.byTitle(nil).byBgColor(JobsClearColor);
            cell.gridlines.right = [GridStyle style:GridStyle_default width:0 color:nil];
        }
        cell.gridlines.bottom  = GridStyle.borderStyleNone;
        cell.gridlines.top     = GridStyle.borderStyleNone;
        @jobs_weakify(self)
        switch (self.displayMode) {
            /// 处理 ZMJDisplayMode_daily 分支
            case ZMJDisplayMode_daily:
                break;
            /// 处理 ZMJDisplayMode_weekly 分支
            case ZMJDisplayMode_weekly:{
                BOOL(^enableLeftGridlineBlock)(NSInteger r, NSInteger c) = ^BOOL(NSInteger r, NSInteger c) {
                    @jobs_strongify(self)
                    for (ZMJCellRange *range in self.weekCellRangesWithRow(1)) {
                        if (range.from.column == c) {
                            return YES;
                        }
                    };return NO;
                };
                cell.gridlines.left = enableLeftGridlineBlock(row, column) ? [GridStyle style:GridStyle_default width:0 color:nil] : GridStyle.borderStyleNone;
            }break;
            /// 处理 ZMJDisplayMode_monthly 分支
            case ZMJDisplayMode_monthly:{
                BOOL(^enableLeftGridlineBlock)(NSInteger r, NSInteger c) = ^BOOL(NSInteger r, NSInteger c) {
                    @jobs_strongify(self)
                    for (ZMJCellRange *range in self.monthCellRangesWithRow(1)) {
                        if (range.from.column == c) {
                            return YES;
                        }
                    };return NO;
                };
                cell.gridlines.left = enableLeftGridlineBlock(row, column) ? [GridStyle style:GridStyle_default width:0 color:nil] : GridStyle.borderStyleNone;
            }break;
        };return cell;
    };return nil;
}
/// Delegate
- (void)spreadsheetView:(SpreadsheetView *)spreadsheetView
        didSelectItemAt:(NSIndexPath *)indexPath {
    JobsLog(@"Selected: (row: %ld, column: %ld)", (long)indexPath.row, (long)indexPath.column);
    ZMJCell *cell = [spreadsheetView cellForItemAt:indexPath];
    if (![cell isKindOfClass:ZMJChartBarCell.class]) {[self.tipView dismissWithCompletion:nil]; return;
    }
    ZMJTask *task = self.tasks[indexPath.row - 2];
    NSInteger start = self.chartStartColumnForTask(task);
    if (start != indexPath.column) {
        [self.tipView dismissWithCompletion:nil];
        return;
    }
    if (!self.tipView.isShowing) {
        ZMJTaskView *taskview = (ZMJTaskView *)self.tipView.fakeView;
        taskview.taskTitle = task.taskName;
        taskview.startTime = date2String(task.startDate) ?: @"--";
        taskview.endTime   = date2String(task.dueDate) ?: @"--";
        [self.tipView showAnimated:YES forView:cell withinSuperview:nil];
        spreadsheetView.scrollEnabled = NO;
    }
}
#pragma mark —— ZMJTipViewDelegate
-(void)tipViewDidDimiss:(ZMJTipView *)tipView{
    self.jobsTipViewDidDimiss(tipView);
}

-(jobsByZMJTipViewBlock _Nonnull)jobsTipViewDidDimiss{
    @jobs_weakify(self)
    return ^(ZMJTipView * tipView){
        @jobs_strongify(self)
        if (!self) return;
        self.spreadsheetView.scrollEnabled = YES;
    };
}

-(void)tipViewDidSelected:(ZMJTipView *)tipView{
    self.jobsTipViewDidSelected(tipView);
}

-(jobsByZMJTipViewBlock _Nonnull)jobsTipViewDidSelected{
    @jobs_weakify(self)
    return ^(ZMJTipView * tipView){
        @jobs_strongify(self)
        if (!self) return;
    };
}
#pragma mark —— lazyLoad
-(NSMutableArray<ZMJTask *> *)tasks{
    if(!_tasks){
        _tasks = NSMutableArray.array;
        _tasks
            .add([ZMJTask taskWithName:@"Office itinerancy" startDate:dateFromString(@"2017-12-07") endDate:dateFromString(@"2017-12-15")])
            .add([ZMJTask taskWithName:@"Office facingy" startDate:dateFromString(@"2017-12-08") endDate:dateFromString(@"2017-12-12")])
            .add([ZMJTask taskWithName:@"Office itinerancy" startDate:dateFromString(@"2017-12-10") endDate:dateFromString(@"2017-12-12")])
            .add([ZMJTask taskWithName:@"Interior office" startDate:dateFromString(@"2018-01-01") endDate:dateFromString(@"2018-01-03")])
            .add([ZMJTask taskWithName:@"Air condition check" startDate:dateFromString(@"2017-12-07") endDate:dateFromString(@"2017-12-19")])
            .add([ZMJTask taskWithName:@"Office itinerancy" startDate:dateFromString(@"2017-12-24") endDate:dateFromString(@"2017-12-30")])
            .add([ZMJTask taskWithName:@"Office facingy" startDate:dateFromString(@"2017-12-18") endDate:dateFromString(@"2018-01-02")])
            .add([ZMJTask taskWithName:@"Office facingy" startDate:nil endDate:dateFromString(@"2017-12-08")]);
    };return _tasks;
}

-(NSMutableArray<UIColor *> *)colors{
    if(!_colors){
        _colors = NSMutableArray.array;
        _colors
            .add([UIColor colorWithRed:72/255.f green:194/255.f blue:169/255.f alpha:1])
            .add([UIColor colorWithRed:255/255.f green:121/255.f blue:121/255.f alpha:1])
            .add([UIColor colorWithRed:204/255.f green:204/255.f blue:204/255.f alpha:1]);
    };return _colors;
}

-(SpreadsheetView *)spreadsheetView{
    if(!_spreadsheetView){
        _spreadsheetView = SpreadsheetView.new;
        _spreadsheetView.dataSource = self;
        _spreadsheetView.delegate = self;
        _spreadsheetView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        CGFloat hairline = 1 / UIScreen.mainScreen.scale;
        _spreadsheetView.bounces = NO;
        _spreadsheetView.intercellSpacing = CGSizeMake(hairline, hairline);
        _spreadsheetView.gridStyle = [GridStyle.alloc initWithStyle:GridStyle_solid width:hairline color:JobsSeparatorColor];
        [_spreadsheetView registerClass:ZMJHeaderCell.class forCellWithReuseIdentifier:ZMJHeaderCell.description];
        [_spreadsheetView registerClass:ZMJTaskCell.class forCellWithReuseIdentifier:ZMJTaskCell.description];
        [_spreadsheetView registerClass:ZMJChartBarCell.class forCellWithReuseIdentifier:ZMJChartBarCell.description];
        _spreadsheetView.addOn(self.view).byAdd(^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            [self make:make topOffset:10];
        });
//        if (@available(iOS 11.0, *)) {
//            _spreadsheetView.frame = self.view.safeAreaLayoutGuide.layoutFrame;
//        } else {
//            _spreadsheetView.frame = self.view.bounds;
//        }
        [_spreadsheetView flashScrollIndicators];
    };return _spreadsheetView;
}

-(NSDate *)startDate{
    if (!_startDate) {
        _startDate = dateFromString(@"2017-12-07");
    }
    return _startDate;
}

- (NSDate *)endDate {
    if (!_endDate) {
        _endDate = dateFromString(@"2018-01-07");
    }
    return _endDate;
}

- (NSArray<NSDate *> *)days {
    if (self.startDate && self.endDate) {
        return [self getDayArrayLeftDate:self.startDate rightDate:self.endDate];
    };return nil;
}

- (NSArray<NSDate *> *)years {
    return (((JobsRetNSArrayNSDateByZMJTimeUnitBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(fetchDateAccordingTimeUnit)))(self, @selector(fetchDateAccordingTimeUnit)))(ZMJTimeUnit_year);
}

- (NSArray<NSDate *> *)months {
    return (((JobsRetNSArrayNSDateByZMJTimeUnitBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(fetchDateAccordingTimeUnit)))(self, @selector(fetchDateAccordingTimeUnit)))(ZMJTimeUnit_month);
}

- (NSArray<NSDate *> *)weeks {
    return (((JobsRetNSArrayNSDateByZMJTimeUnitBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(ZMJGanttListVC.class, @selector(fetchDateAccordingTimeUnit)))(self, @selector(fetchDateAccordingTimeUnit)))(ZMJTimeUnit_week);
}

-(JobsRetNSArrayNSDateByZMJTimeUnitBlock _Nonnull)fetchDateAccordingTimeUnit{
    @jobs_weakify(self)
    return ^NSArray<NSDate *> *(ZMJTimeUnit timeUnit){
        @jobs_strongify(self)
        if (!self) return nil;
        NSCalendarUnit calendarUnit =   NSCalendarUnitYear |
                                        NSCalendarUnitMonth |
                                        NSCalendarUnitDay |
                                        NSCalendarUnitHour |
                                        NSCalendarUnitMinute |
                                        NSCalendarUnitSecond |
                                        NSCalendarUnitWeekOfMonth |
                                        NSCalendarUnitWeekday |
                                        NSCalendarUnitWeekdayOrdinal |
                                        NSCalendarUnitWeekOfMonth |
                                        NSCalendarUnitWeekOfYear;
        NSCalendar *greCalendar = [NSCalendar.alloc initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
        NSInteger  previousDate = -1;
        NSMutableArray<NSDate *> *_months = NSMutableArray.array;
        for (NSDate *date in self.days) {
            NSDateComponents *dateComponents = [greCalendar components:calendarUnit
                                                              fromDate:date];
            long long dateComponentTimeUnitValue = NSIntegerMin;
            switch (timeUnit) {
                /// 处理 ZMJTimeUnit_week 分支
                case ZMJTimeUnit_week:
                    dateComponentTimeUnitValue = dateComponents.weekdayOrdinal;
                    break;
                /// 处理 ZMJTimeUnit_month 分支
                case ZMJTimeUnit_month:
                    dateComponentTimeUnitValue = dateComponents.month;
                    break;
                /// 处理 ZMJTimeUnit_year 分支
                case ZMJTimeUnit_year:
                    dateComponentTimeUnitValue = dateComponents.year;
                    break;
            }
            if ([date isEqualToDate:self.days.firstObject] || (previousDate != dateComponentTimeUnitValue)) {
                [_months addObject:date];
                previousDate = dateComponentTimeUnitValue;
            }
        };return _months.copy;
    };
}

- (ZMJTipView *)tipView {
    if (!_tipView) {
        ZMJTipView.globalPreferences = self.preferences;
        _tipView = [ZMJTipView.alloc initWithText:nil preferences:nil delegate:self];
        _tipView.fakeView = self.taskView;
    };return _tipView;
}

-(ZMJTaskView *)taskView{
    if(!_taskView){
        _taskView = ZMJTaskView.new;
        _taskView.width = self.tipView.preferences.positioning.maxWidth;
        _taskView.taskTitle = @"ZMJTipView show task!";
        _taskView.startTime = @"2018-02-10 15:33:22";
        _taskView.endTime = @"2019-02-10 15:33:22";
    };return _taskView;
}

-(ZMJPreferences *)preferences{
    if(!_preferences){
        _preferences = ZMJPreferences.new;
        _preferences.drawing.font = [UIFont fontWithName:@"Futura-Medium" size:13];
        _preferences.drawing.foregroundColor = JobsWhiteColor;
        _preferences.drawing.backgroundColor = JobsSecondarySystemBackgroundColor;
    };return _preferences;
}

@end
