//
//  MSMineView2.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "MSMineView2.h"
#import "../../../../Commons/App工具类/测试支持/JobsOCCoverageGestureProbe/JobsOCCoverageGestureProbe.h"

@interface MSMineView2 ()

/// UI
Prop_strong()BaseButton *btn1;
Prop_strong()BaseButton *btn2;

@end

@implementation MSMineView2

#pragma mark —— BaseProtocol
/// 单例化和销毁
+(void)destroySingleton{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockClassMethodIMP(MSMineView2.class, @selector(jobsDestroySingleton)))(self, @selector(jobsDestroySingleton));
    if (action) action();
}

+(jobsByVoidBlock _Nonnull)jobsDestroySingleton{
    return ^{
        static_mineView2OnceToken = 0;
        static_mineView2 = nil;
    };
}

static MSMineView2 *static_mineView2 = nil;
static dispatch_once_t static_mineView2OnceToken;
+(instancetype)sharedManager{
    JobsRetIDByVoidBlock action = ((JobsRetIDByVoidBlock (*)(__typeof__(self), SEL))JobsBlockClassMethodIMP(MSMineView2.class, @selector(jobsSharedManager)))(self, @selector(jobsSharedManager));
    return action ? action() : nil;
}

+(JobsRetIDByVoidBlock _Nonnull)jobsSharedManager{
    return ^id{
        dispatch_once(&static_mineView2OnceToken, ^{
            static_mineView2 = MSMineView2.new;
        });return static_mineView2;
    };
}
#pragma mark —— SysMethod
-(instancetype)init{
    if (self = [super init]) {
        self.byBgColor(JobsSecondarySystemBackgroundColor);
    };return self;
}

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
//        @jobs_weakify(self)
        [self addNotificationName:语言切换
                            block:^(id _Nullable weakSelf,
                                    id _Nullable arg) {
//            @jobs_strongify(self)
            NSNotification *notification = (NSNotification *)arg;
            if([notification.object isKindOfClass:NSNumber.class]){
                NSNumber *b = notification.object;
                JobsLog(@"SSS = %d",b.boolValue);
            }JobsLog(@"通知传递过来的 = %@",notification.object);
        }];
    };return self;
}

-(void)drawRect:(CGRect)rect{
    jobsByFrameBlock action = ((jobsByFrameBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(MSMineView2.class, @selector(jobsDrawRect)))(self, @selector(jobsDrawRect));
    if (action) action(rect);
}

-(jobsByFrameBlock _Nonnull)jobsDrawRect{
    @jobs_weakify(self)
    return ^(CGRect rect){
        @jobs_strongify(self)
        if (!self) return;
        [super drawRect:rect];
    };
}

-(void)layoutSubviews{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(MSMineView2.class, @selector(jobsLayoutSubviews)))(self, @selector(jobsLayoutSubviews));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsLayoutSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super layoutSubviews];
    };
}
#pragma mark —— BaseViewProtocol
- (instancetype)initWithSize:(CGSize)thisViewSize{
    if (self = [super init]) {
    };return self;
}
/// 具体由子类进行复写【数据定UI】【如果所传参数为基本数据类型，那么包装成对象NSNumber进行转化承接】
-(jobsByIDBlock _Nonnull)jobsRichViewByModel{
    @jobs_weakify(self)
    return ^(UIViewModel *_Nullable model) {
        @jobs_strongify(self)
        self.byBgColor(JobsSecondarySystemBackgroundColor);
        self.btn1.byAlpha(1);
        self.btn2.byAlpha(1);
    };
}
/// 具体由子类进行复写【数据尺寸】【如果所传参数为基本数据类型，那么包装成对象NSNumber进行转化承接】
+(JobsRetCGSizeByIDBlock _Nonnull)viewSizeByModel{
    return ^CGSize(id _Nullable data){
        return CGSizeMake(JobsWidth(355), JobsWidth(36));
    };
}
#pragma mark —— lazyLoad
-(BaseButton *)btn1{
    @jobs_weakify(self)
    if(!_btn1){
        _btn1 = BaseButton.initByStyleLeft(@"入职Mata".jobsTr(),
                                           UIFontWeightRegularSize(14),
                                           JobsLabelColor,
                                           @"入职Mata".img,
                                           JobsWidth(10))
            .bgColorBy(UIColor.tertiarySystemGroupedBackgroundColor)
            .cornerRadiusValueBy(JobsWidth(8))
            .onClickBy(^(UIButton *x){
                @jobs_strongify(self)
                if (self.objBlock) self.objBlock(x);
            }).onLongPressGestureBy(^(id data){
                JobsOCCoverageLongPressDelivered(data);
                JobsLog(@"");
            })
            .addOn(self)
            .byAdd(^(MASConstraintMaker *make) {
                make.width.mas_lessThanOrEqualTo(134);
                make.width.mas_greaterThanOrEqualTo(104).priorityHigh();
                make.height.mas_equalTo(40);
                make.right.lessThanOrEqualTo(self.btn2.mas_left).offset(-6);
                make.centerY.equalTo(self);
                make.left.equalTo(self).offset(JobsWidth(6));
            });
    }
    JobsOCCoveragePrepareLongPressButton(_btn1, @"jobs.coverage.longPress.MSMineView2.btn1");
    return _btn1;
}

-(UIButton *)btn2{
    if(!_btn2){
        @jobs_weakify(self)
        _btn2 = BaseButton.initByStyle1(@"立即进入".jobsTr(),
                                                     UIFontWeightRegularSize(14),
                                                     JobsWhiteColor)
            .bgColorBy(@"#EA2918".jobsCor())
            .cornerRadiusValueBy(JobsWidth(14))
            .onClickBy(^(UIButton *x){
                @jobs_strongify(self)
                if (self.objBlock) self.objBlock(x);
            }).onLongPressGestureBy(^(id data){
                JobsOCCoverageLongPressDelivered(data);
                JobsLog(@"");
            })
            .addOn(self)
            .byAdd(^(MASConstraintMaker *make) {
                make.size.mas_equalTo(CGSizeMake(JobsWidth(88), JobsWidth(28)));
                make.centerY.equalTo(self);
                make.right.equalTo(self).offset(JobsWidth(-5));
            });
    }
    JobsOCCoveragePrepareLongPressButton(_btn2, @"jobs.coverage.longPress.MSMineView2.btn2");
    return _btn2;
}

@end
