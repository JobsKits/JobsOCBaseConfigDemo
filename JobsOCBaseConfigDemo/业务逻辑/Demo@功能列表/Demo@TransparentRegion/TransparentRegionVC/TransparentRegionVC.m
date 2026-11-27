//
//  TransparentRegionVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "TransparentRegionVC.h"

@interface TransparentRegionVC () <UIGestureRecognizerDelegate>

Prop_strong()CAShapeLayer *overlayMaskLayer;
Prop_strong()UIView *circleHandle;
Prop_assign()CGSize laidOutCanvasSize;

@end

@implementation TransparentRegionVC

@synthesize scrollView = _scrollView;
@synthesize label = _label;

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(TransparentRegionVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
                    .byText(data.attributedTitle.string)
                    .byFont(UIFontWeightRegularSize(16));
            });
    };
}

- (void)viewDidLoad {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(TransparentRegionVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad {
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLoad];
        self.view.byBgColor(JobsSystemBackgroundColor);
        self.makeNavByAlpha(1);
        _scrollView = jobsMakeScrollView(^(__kindof UIScrollView * _Nullable scrollView) {
            scrollView
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom);
                    make.left.right.bottom.equalTo(self.view);
                });
        });
        _overlayMaskLayer = jobsMakeCAShapeLayer(^(__kindof CAShapeLayer * _Nullable layer) {
            layer.byFillRule(kCAFillRuleEvenOdd);
            [_scrollView.layer insertSublayer:layer atIndex:0];
        });
        _label = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label
                .byText(@"iOS-UIView设置阴影效果".jobsTr())
                .byTextCor(UIColor.blackColor)
                .byTextAlignment(NSTextAlignmentCenter)
                .byNumberOfLines(0)
                .byFont(UIFontWeightMediumSize(16))
                .byBgColor(UIColor.systemYellowColor)
                .byCornerRadius(9)
                .byUserInteractionEnabled(YES)
                .byAccessibilityIdentifier(@"jobs.transparentRegion.square")
                .addOn(_scrollView);
            label.layer
                .byShadowColor(UIColor.blackColor.CGColor)
                .byShadowOpacity(.36)
                .byShadowOffset(CGSizeMake(0, 4))
                .byShadowRadius(9);
        });
        _circleHandle = jobsMakeView(^(__kindof UIView * _Nullable view) {
            view.byAccessibilityIdentifier(@"jobs.transparentRegion.circle").addOn(_scrollView);
        });
        [self installDragOnView:_circleHandle];
        [self installDragOnView:_label];

        [JobsThemeCenter.shared bindObject:_scrollView slot:@"transparentRegion.surface" apply:^(UIScrollView *scrollView, JobsThemeCenter *center) {
            scrollView.byBgColor(center.isDarkMode ? RGB_COLOR(43, 62, 89) : RGB_COLOR(225, 237, 255));
        }];
        [JobsThemeCenter.shared bindObject:_overlayMaskLayer slot:@"transparentRegion.mask" apply:^(CAShapeLayer *layer, JobsThemeCenter *center) {
            UIColor *color = center.isDarkMode ? UIColor.blackColor : RGB_COLOR(72, 98, 136);
            layer.byFillColor([color colorWithAlphaComponent:.52].CGColor);
        }];
    };
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGSize viewportSize = _scrollView.bounds.size;
    if (viewportSize.width <= 0 || viewportSize.height <= 0) return;
    CGSize canvasSize = CGSizeMake(viewportSize.width, viewportSize.height * 2);
    if (CGSizeEqualToSize(canvasSize, _laidOutCanvasSize)) return;

    BOOL firstLayout = CGSizeEqualToSize(_laidOutCanvasSize, CGSizeZero);
    _laidOutCanvasSize = canvasSize;
    _scrollView.byContentSize(canvasSize);
    CGRect viewport = _scrollView.bounds;
    CGFloat side = MIN(200, MAX(0, MIN(viewportSize.width, viewportSize.height) - 40));
    CGPoint circleCenter = firstLayout ? CGPointMake(CGRectGetMidX(viewport), CGRectGetMinY(viewport) + 20 + side / 2) : _circleHandle.center;
    CGPoint squareCenter = firstLayout ? CGPointMake(CGRectGetMidX(viewport), CGRectGetMinY(viewport) + viewportSize.height * .72) : _label.center;
    [self placeShape:_circleHandle atCenter:circleCenter side:side];
    [self placeShape:_label atCenter:squareCenter side:side];
    _label.layer.byShadowPath(UIBezierPath.byBezierPathWithRoundedRect(_label.bounds, 9).CGPath);
    _overlayMaskLayer.byFrame((CGRect){CGPointZero, canvasSize});
    [self updateHole];
}

- (void)installDragOnView:(UIView *)shape {
    UIPanGestureRecognizer *pan = jobsMakePanGesture(^(__kindof UIPanGestureRecognizer * _Nullable gesture) {
        gesture.byMaximumNumberOfTouches(1);
        gesture.byDelegate(self);
        [gesture addTarget:self action:@selector(dragShape:)];
    });
    shape.byAddGestureRecognizer(pan);
    _scrollView.panGestureRecognizer.byRequireGestureRecognizerToFail(pan);
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    if (gestureRecognizer.view != _circleHandle) return YES;
    CGPoint location = [touch locationInView:_circleHandle];
    return [UIBezierPath.byBezierPathWithOvalInRect(_circleHandle.bounds) containsPoint:location];
}

- (void)dragShape:(UIPanGestureRecognizer *)gesture {
    if (gesture.state != UIGestureRecognizerStateChanged) return;
    UIView *shape = gesture.view;
    CGPoint translation = [gesture translationInView:_scrollView];
    CGPoint center = CGPointMake(shape.center.x + translation.x, shape.center.y + translation.y);
    [gesture setTranslation:CGPointZero inView:_scrollView];
    [self placeShape:shape atCenter:center side:CGRectGetWidth(shape.bounds)];
    if (shape == _circleHandle) {
        [self updateHole];
    }
}

- (void)placeShape:(UIView *)shape atCenter:(CGPoint)center side:(CGFloat)side {
    CGRect viewport = _scrollView.bounds;
    CGFloat x = MIN(MAX(center.x - side / 2, CGRectGetMinX(viewport)), CGRectGetMaxX(viewport) - side);
    CGFloat y = MIN(MAX(center.y - side / 2, CGRectGetMinY(viewport)), CGRectGetMaxY(viewport) - side);
    shape.byFrame(CGRectMake(x, y, side, side));
}

- (void)updateHole {
    UIBezierPath *path = UIBezierPath.byBezierPathWithRect(_overlayMaskLayer.bounds);
    path.byAppendPath(UIBezierPath.byBezierPathWithOvalInRect(_circleHandle.frame));
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _overlayMaskLayer.byPath(path.CGPath);
    [CATransaction commit];
}

@end
