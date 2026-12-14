//
//  JobsSwiftParityDashboardDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月23日，星期四.
//

#import "JobsSwiftParityDashboardDemoVC.h"

static const CGFloat JobsDashboardStartAngle = -M_PI * 1.25;
static const CGFloat JobsDashboardSweep = M_PI * 1.5;

@interface JobsSwiftParityDashboardDemoVC ()

Prop_strong()UIView *dialView;
Prop_strong()CAShapeLayer *trackLayer;
Prop_strong()CAShapeLayer *progressLayer;
Prop_strong()CAShapeLayer *tickLayer;
Prop_strong()CAShapeLayer *needleLayer;
Prop_strong()CAShapeLayer *pivotLayer;
Prop_strong()JobsTimer *dialTimer;

-(jobsByCGFloatBlock _Nonnull)applyDialProgress;
-(jobsByVoidBlock _Nonnull)jobsViewDidLayoutSubviews;

@end

@implementation JobsSwiftParityDashboardDemoVC

-(JobsRetStrByVoidBlock _Nonnull)demoNavigationTitle{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"仪表盘";
    };
}

-(JobsRetStrByVoidBlock _Nonnull)demoDescription{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"随机生成仪表盘进度并同步更新数值与动画。";
    };
}

-(JobsRetStrByVoidBlock _Nonnull)demoIconName{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"speedometer";
    };
}

-(JobsRetStrByVoidBlock _Nonnull)primaryActionTitle{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"刷新仪表盘数据";
    };
}

-(BOOL)showsInlineStatus {
    return NO;
}

-(jobsByVoidBlock _Nonnull)configureDemo{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.previewImageView.byHidden(YES);
        self.previewTitleLab
            .byFont([UIFontMetrics.defaultMetrics scaledFontForFont:UIFontWeightSemiboldSize(22)])
            .byAdjustsFontForContentSizeCategory(YES)
            .byAccessibilityIdentifier(@"jobs.dashboard.value");
        self.dialView.byHidden(NO);
        [self.previewView bringSubviewToFront:self.previewTitleLab];
        [self.previewTitleLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self.dialView).inset(JobsWidth(16));
            make.top.equalTo(self.dialView.mas_centerY).offset(JobsWidth(12));
        }];
        self.applyDialProgress((20 + arc4random_uniform(81)) / 100.0);
        [JobsThemeCenter.shared bindObject:self
                                     slot:@"JobsSwiftParityDashboard.dial"
                                    apply:^(__kindof JobsSwiftParityDashboardDemoVC *controller, JobsThemeCenter *center) {
            UIColor *background = center.resolvedColorForKey(JobsThemeColorKeyBackgroundSecondary);
            UIColor *primary = center.resolvedColorForKey(JobsThemeColorKeyTextPrimary);
            controller.previewView.byBgColor(background);
            controller.previewTitleLab.byTextCor(primary);
            UIColor *secondary = center.resolvedColorForKey(JobsThemeColorKeyTextSecondary);
            UIColor *track = [secondary colorWithAlphaComponent:0.32];
            UITraitCollection *traits = [UITraitCollection traitCollectionWithUserInterfaceStyle:
                center.isDarkMode ? UIUserInterfaceStyleDark : UIUserInterfaceStyleLight];
            UIColor *accent = [UIColor.systemBlueColor resolvedColorWithTraitCollection:traits];
            [CATransaction begin];
            [CATransaction setDisableActions:YES];
            controller.trackLayer.byStrokeColor(track.CGColor);
            controller.progressLayer.byStrokeColor(accent.CGColor);
            controller.tickLayer.byStrokeColor(secondary.CGColor);
            controller.needleLayer.byStrokeColor(primary.CGColor);
            controller.pivotLayer.byFillColor(primary.CGColor);
            [CATransaction commit];
        }];
    };
}

-(jobsByVoidBlock _Nonnull)performPrimaryAction{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        CGFloat start = self.progressLayer.strokeEnd;
        NSUInteger current = lround(start * 100);
        NSUInteger next = 20 + arc4random_uniform(80);
        if (next >= current) {
            next++;
        }
        CGFloat target = next / 100.0;
        if (self->_dialTimer) {
            self->_dialTimer.jobsStop();
            self->_dialTimer = nil;
        }
        if (UIAccessibilityIsReduceMotionEnabled()) {
            self.applyDialProgress(target);
            return;
        }

        CFTimeInterval duration = 0.6;
        self->_dialTimer = jobsMakeTimer(^(JobsTimer *timer) {
            __weak JobsTimer *activeTimer = timer;
            timer.byTimerType(JobsTimerTypeDisplayLink)
                .byTimerStyle(TimerStyle_anticlockwise)
                .byTimeInterval(1.0 / 60.0)
                .byStartTime(duration)
                .byQueue(dispatch_get_main_queue())
                .byOnTick(^(CGFloat remaining) {
                    @jobs_strongify(self)
                    if (!self || self->_dialTimer != activeTimer) return;
                    CGFloat fraction = 1 - remaining / duration;
                    CGFloat easedFraction = fraction * fraction * (3 - 2 * fraction);
                    self.applyDialProgress(start + (target - start) * easedFraction);
                })
                .byOnFinish(^(JobsTimer *timer) {
                    @jobs_strongify(self)
                    if (!self || self->_dialTimer != timer) return;
                    self.applyDialProgress(target);
                    self->_dialTimer = nil;
                });
        });
        self->_dialTimer.start();
    };
}

-(jobsByCGFloatBlock _Nonnull)applyDialProgress{
    @jobs_weakify(self)
    return ^(CGFloat progress) {
        @jobs_strongify(self)
        if (!self) return;
        CGFloat angle = JobsDashboardStartAngle + JobsDashboardSweep * progress;
        [CATransaction begin];
        [CATransaction setDisableActions:YES];
        self.progressLayer.byStrokeEnd(progress);
        self.needleLayer.byTransform(CATransform3DMakeRotation(angle, 0, 0, 1));
        [CATransaction commit];
        self.previewTitleLab.byText([NSString stringWithFormat:@"%.0f%%", progress * 100]);
    };
}

-(void)viewDidLayoutSubviews{
    jobsByVoidBlock action =
        ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsSwiftParityDashboardDemoVC.class, @selector(jobsViewDidLayoutSubviews)))(self, @selector(jobsViewDidLayoutSubviews));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLayoutSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLayoutSubviews];
        CGRect bounds = self->_dialView.bounds;
        if (CGRectIsEmpty(bounds) || CGRectEqualToRect(bounds, self.trackLayer.bounds)) return;

        CGPoint center = CGPointMake(CGRectGetMidX(bounds), CGRectGetMidY(bounds));
        CGFloat radius = MAX(1, MIN(CGRectGetWidth(bounds), CGRectGetHeight(bounds)) / 2 - 15);
        UIBezierPath *arc = [UIBezierPath bezierPathWithArcCenter:center
                                                          radius:radius
                                                      startAngle:JobsDashboardStartAngle
                                                        endAngle:JobsDashboardStartAngle + JobsDashboardSweep
                                                       clockwise:YES];
        UIBezierPath *ticks = [UIBezierPath bezierPath];
        for (NSUInteger index = 0; index <= 10; index++) {
            CGFloat angle = JobsDashboardStartAngle + JobsDashboardSweep * index / 10;
            CGFloat inner = radius - 15;
            CGFloat outer = radius - 9;
            [ticks moveToPoint:CGPointMake(center.x + cos(angle) * inner, center.y + sin(angle) * inner)];
            [ticks addLineToPoint:CGPointMake(center.x + cos(angle) * outer, center.y + sin(angle) * outer)];
        }
        UIBezierPath *needle = [UIBezierPath bezierPath];
        [needle moveToPoint:CGPointMake(center.x + radius * 0.42, center.y)];
        [needle addLineToPoint:CGPointMake(center.x + radius * 0.78, center.y)];
        CGFloat pivotRadius = JobsWidth(5);
        CGRect pivotBounds = CGRectMake(center.x - pivotRadius, center.y - pivotRadius,
                                        pivotRadius * 2, pivotRadius * 2);
        UIBezierPath *pivot = [UIBezierPath bezierPathWithOvalInRect:pivotBounds];

        [CATransaction begin];
        [CATransaction setDisableActions:YES];
        self.trackLayer.byPath(arc.CGPath).byFrame(bounds);
        self.progressLayer.byPath(arc.CGPath).byFrame(bounds);
        self.tickLayer.byPath(ticks.CGPath).byFrame(bounds);
        self.needleLayer.byPath(needle.CGPath).byBounds(bounds).byPosition(center);
        self.pivotLayer.byPath(pivot.CGPath).byFrame(bounds);
        [CATransaction commit];
    };
}

-(UIView *)dialView{
    if (!_dialView) {
        _dialView = jobsMakeView(^(__kindof UIView *view) {
            view.byAccessibilityIdentifier(@"jobs.dashboard.dial")
                .addOn(self.previewView)
                .byAdd(^(MASConstraintMaker *make) {
                    make.edges.equalTo(self.previewView).inset(JobsWidth(8));
                });
        });
        _trackLayer = jobsMakeCAShapeLayer(^(__kindof CAShapeLayer *layer) {
            layer.byFillColor(UIColor.clearColor.CGColor).byLineWidth(12).byLineCap(kCALineCapRound);
        });
        _progressLayer = jobsMakeCAShapeLayer(^(__kindof CAShapeLayer *layer) {
            layer.byFillColor(UIColor.clearColor.CGColor).byLineWidth(12).byLineCap(kCALineCapRound);
        });
        _tickLayer = jobsMakeCAShapeLayer(^(__kindof CAShapeLayer *layer) {
            layer.byFillColor(UIColor.clearColor.CGColor).byLineWidth(1.5).byLineCap(kCALineCapRound);
        });
        _needleLayer = jobsMakeCAShapeLayer(^(__kindof CAShapeLayer *layer) {
            layer.byFillColor(UIColor.clearColor.CGColor).byLineWidth(3).byLineCap(kCALineCapRound);
        });
        _pivotLayer = jobsMakeCAShapeLayer(^(__kindof CAShapeLayer *layer) {
            layer.byLineWidth(0);
        });
        [_dialView.layer addSublayer:_trackLayer];
        [_dialView.layer addSublayer:_progressLayer];
        [_dialView.layer addSublayer:_tickLayer];
        [_dialView.layer addSublayer:_needleLayer];
        [_dialView.layer addSublayer:_pivotLayer];
    }
    return _dialView;
}

-(void)dealloc{
    if (_dialTimer) {
        _dialTimer.jobsStop();
    }
}

@end
