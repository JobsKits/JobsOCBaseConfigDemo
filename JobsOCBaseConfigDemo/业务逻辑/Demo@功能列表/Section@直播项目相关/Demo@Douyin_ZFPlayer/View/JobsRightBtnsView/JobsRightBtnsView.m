//
//  JobsRightBtnsView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "JobsRightBtnsView.h"
#import "../../../../../Common/App工具类/测试支持/JobsOCCoverageGestureProbe/JobsOCCoverageGestureProbe.h"

@interface JobsRightBtnsView ()

/// UI
Prop_strong()BaseButton *loveBtn;/// 点赞
Prop_strong()BaseButton *commentBtn;/// 评论
Prop_strong()BaseButton *shareBtn;/// 分享
Prop_strong()JobsPresentationCtrl *commentPresentationController;
/// Data
Prop_strong()NSMutableArray <__kindof UIButton *>*masonryViewArr;
Prop_assign()BOOL isSelected;

@end

@implementation JobsRightBtnsView

/// AppToolsProtocol
@synthesize viewModel = _viewModel;
#pragma mark —— BaseProtocol
/// 单例化和销毁
+(void)destroySingleton{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockClassMethodIMP(JobsRightBtnsView.class, @selector(jobsDestroySingleton)))(self, @selector(jobsDestroySingleton));
    if (action) action();
}

+(jobsByVoidBlock _Nonnull)jobsDestroySingleton{
    return ^{
        static_rightBtnsViewOnceToken = 0;
        static_rightBtnsView = nil;
    };
}

static JobsRightBtnsView *static_rightBtnsView = nil;
static dispatch_once_t static_rightBtnsViewOnceToken;
+(instancetype)sharedManager{
    JobsRetIDByVoidBlock action = ((JobsRetIDByVoidBlock (*)(__typeof__(self), SEL))JobsBlockClassMethodIMP(JobsRightBtnsView.class, @selector(jobsSharedManager)))(self, @selector(jobsSharedManager));
    return action ? action() : nil;
}

+(JobsRetIDByVoidBlock _Nonnull)jobsSharedManager{
    return ^id{
        dispatch_once(&static_rightBtnsViewOnceToken, ^{
            static_rightBtnsView = JobsRightBtnsView.new;
        });return static_rightBtnsView;
    };
}
#pragma mark —— SysMethod
-(instancetype)init{
    if (self = [super init]) {
    };return self;
}

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        @jobs_weakify(self)
        [self addNotificationName:语言切换
                            block:^(id _Nullable weakSelf,
                                    id _Nullable arg) {
            @jobs_strongify(self)
            NSNotification *notification = (NSNotification *)arg;
            if([notification.object isKindOfClass:NSNumber.class]){
                NSNumber *b = notification.object;
                JobsLog(@"SSS = %d",b.boolValue);
            }JobsLog(@"通知传递过来的 = %@",notification.object);
        }];
    };return self;
}

-(void)drawRect:(CGRect)rect{
    jobsByFrameBlock action = ((jobsByFrameBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsRightBtnsView.class, @selector(jobsDrawRect)))(self, @selector(jobsDrawRect));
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
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsRightBtnsView.class, @selector(jobsLayoutSubviews)))(self, @selector(jobsLayoutSubviews));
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
/// 具体由子类进行复写【数据尺寸】【如果所传参数为基本数据类型，那么包装成对象NSNumber进行转化承接】
+(JobsRetCGSizeByIDBlock _Nonnull)viewSizeByModel{
    return ^CGSize(id _Nullable data){
        return CGSizeMake(JobsWidth(50), JobsMainScreen_HEIGHT()/ 4);
    };
}
#pragma mark —— BaseViewProtocol
/// 具体由子类进行复写【数据定UI】【如果所传参数为基本数据类型，那么包装成对象NSNumber进行转化承接】
-(jobsByIDBlock _Nonnull)jobsRichViewByModel{
    @jobs_weakify(self)
    return ^(UIViewModel *_Nullable model) {
        @jobs_strongify(self)
        self.byViewModel(model);
        self.loveBtn.byAlpha(1);
        self.commentBtn.byAlpha(1);
        self.shareBtn.byAlpha(1);
        [self 子视图垂直等间距排列];
    };
}
#pragma mark —— 一些公有方法
-(JobsRetNSMutableArrayUIButtonByVoidBlock _Nonnull)getButtonArr{
    @jobs_weakify(self)
    return ^NSMutableArray <__kindof UIButton *>*{
        @jobs_strongify(self)
        if (!self) return nil;
        return self.masonryViewArr;
    };
}
#pragma mark —— 一些私有方法
/// 垂直方向排列、固定控件高度、控件间隔不定
-(void)子视图垂直等间距排列{
    /// 实现masonry垂直方向固定控件高度方法
    self.masonryViewArr.installByMasonryModel2(jobsMakeMasonryModel(^(__kindof MasonryModel * _Nullable data) {
        data.byAxisType(MASAxisTypeVertical)
        .byFixedItemLength(JobsRightBtnsView.viewSizeByModel(nil).width)
            .byLeadSpacing(JobsWidth(0))
            .byTailSpacing(JobsWidth(0));
    })).installByMasonryBlock(^(MASConstraintMaker *_Nonnull make){/// 设置array的水平方向的约束
        make.centerX.equalTo(self);
        make.width.mas_equalTo(JobsRightBtnsView.viewSizeByModel(nil).width);
    });
    [self layoutIfNeeded];
}
#pragma mark —— Set方法
-(void)setIsSelected:(BOOL)isSelected{
    _isSelected = isSelected;
    self.loveBtn.bySelected(_isSelected);
    self.loveBtn.jobsResetBtnTitle(@"");
    self.loveBtn.jobsResetImagePlacement_Padding(NSDirectionalRectEdgeTop,0);
}
#pragma mark —— lazyLoad
-(BaseButton *)loveBtn{
    if(!_loveBtn){
        @jobs_weakify(self)
        _loveBtn = BaseButton.initByStyleTop(@"",
                                             UIFontWeightRegularSize(12),
                                             JobsClearColor,
                                             @"视频未点赞".img,
                                             0)
            .bgColorBy(JobsClearColor.colorWithAlphaComponentBy(0))
            .onClickBy(^(UIButton *x){
                JobsLog(@"我是点赞");
                x.bySelected(!x.selected);
                @jobs_weakify(x)
                x.imageView.addViewAnimationWithCompletionBlock(^(id data) {
                    @jobs_strongify(self)
                    @jobs_strongify(x)
                    x.byTag(MKRightBtnViewBtnType_loveBtn);//写在block外部，此值异常
                    if (self.objBlock) self.objBlock(x);
                });
            }).onLongPressGestureBy(^(id data){
                JobsOCCoverageLongPressDelivered(data);
                JobsLog(@"");
            });
        _loveBtn.addOn(self);
        self.byLayoutIfNeeded();
    }
    _loveBtn.jobsResetBtnImage(_loveBtn.selected ? @"视频未点赞".img : @"视频未点赞".img);
    JobsOCCoveragePrepareIndexedLongPressButton(_loveBtn, @"jobs.coverage.longPress.JobsRightBtnsView.loveBtn");
    return _loveBtn;
}

-(BaseButton *)commentBtn{
    if(!_commentBtn){
        @jobs_weakify(self)
        _commentBtn = BaseButton.initByStyleTop(@"",
                                                UIFontWeightRegularSize(12),
                                                JobsClearColor,
                                                @"视频评论".img,
                                                0)
            .bgColorBy(JobsClearColor.colorWithAlphaComponentBy(0))
            .onClickBy(^(UIButton *x){
                JobsLog(@"我是评论");
                @jobs_weakify(x)
                x.imageView.addViewAnimationWithCompletionBlock(^(id data) {
                    @jobs_strongify(x)
                    @jobs_strongify(self)
                    x.byTag(MKRightBtnViewBtnType_commentBtn);
                    if (self.objBlock) self.objBlock(x);
                    UIViewController *presentingVC = self.jobsGetCurrentViewControllerBlock();
                    if (!presentingVC || presentingVC.presentedViewController) return;
                    JobsCommentCoreVC *jobsCommentCoreVC = JobsCommentCoreVC.new;
                    CGFloat popUpHeight = CGRectGetHeight(presentingVC.view.bounds) / 2;
                    jobsCommentCoreVC.byPopUpHeight(popUpHeight);
                    jobsCommentCoreVC.byPreferredContentSize(CGSizeMake(CGRectGetWidth(presentingVC.view.bounds), popUpHeight));
                    jobsCommentCoreVC.byPushOrPresent(ComingStyle_PRESENT);
                    self.commentPresentationController = [JobsPresentationCtrl.alloc initWithPresentedViewController:jobsCommentCoreVC
                                                                                             presentingViewController:presentingVC];
                    jobsCommentCoreVC.byTransitioningDelegate(self.commentPresentationController);
                    [presentingVC presentViewController:jobsCommentCoreVC
                                               animated:YES
                                             completion:NULL];
                    jobsCommentCoreVC.actionObjBlock(^(id data) {
                        JobsLog(@"您点击了评论");
                    });
                });
            }).onLongPressGestureBy(^(id data){
                JobsOCCoverageLongPressDelivered(data);
                JobsLog(@"");
            })
            .addOn(self);
        self.byLayoutIfNeeded();
    }
#if DEBUG
    _commentBtn.accessibilityIdentifier = @"jobs.coverage.open.JobsCommentCoreVC";
#endif
    JobsOCCoveragePrepareLongPressButton(_commentBtn, @"jobs.coverage.open.JobsCommentCoreVC");
    return _commentBtn;
}

-(BaseButton *)shareBtn{
    if(!_shareBtn){
        @jobs_weakify(self)
        _shareBtn = BaseButton.initByStyleTop(@"",
                                              UIFontWeightRegularSize(12),
                                              JobsClearColor,
                                              @"分享".img,
                                              0)
            .bgColorBy(JobsClearColor.colorWithAlphaComponentBy(0))
            .onClickBy(^(UIButton *x){
                JobsLog(@"我是分享");
                @jobs_weakify(x)
                x.imageView.addViewAnimationWithCompletionBlock(^(id data) {
                    @jobs_strongify(x)
                    @jobs_strongify(self)
                    x.byTag(MKRightBtnViewBtnType_shareBtn);
                    JobsShareView *shareView = JobsShareView.new;
                    shareView.jobsRichViewByModel(nil);
                    self.popupShowSlideWithView(shareView);
                    if (self.objBlock) self.objBlock(x);
                });
            }).onLongPressGestureBy(^(id data){
                JobsOCCoverageLongPressDelivered(data);
                JobsLog(@"");
            })
            .addOn(self);
        [self layoutIfNeeded];
    }
    JobsOCCoveragePrepareIndexedLongPressButton(_shareBtn, @"jobs.coverage.longPress.JobsRightBtnsView.shareBtn");
    return _shareBtn;
}

-(NSMutableArray<__kindof UIButton *> *)masonryViewArr{
    if (!_masonryViewArr) {
        @jobs_weakify(self)
        _masonryViewArr = jobsMakeMutArr(^(__kindof NSMutableArray * _Nullable data) {
            @jobs_strongify(self)
            data.add(self.loveBtn)
            .add(self.commentBtn)
            .add(self.shareBtn);
        });
    };return _masonryViewArr;
}

@end
