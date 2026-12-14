//
//  TestIrregularViewTestVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "TestIrregularViewTestVC.h"

@interface TestIrregularViewTestVC ()

Prop_copy()NSArray<IrregularBtn *> *polygonButtons;
Prop_copy()NSArray<NSArray<NSValue *> *> *polygonVertices;

@end

@implementation TestIrregularViewTestVC

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(TestIrregularViewTestVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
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
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(TestIrregularViewTestVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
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
        _polygonVertices = @[
            // 右斜边梯形、平行四边形、左斜边梯形
            @[NSValue.byPoint(CGPointMake(0, 0)), NSValue.byPoint(CGPointMake(1, 0)),
              NSValue.byPoint(CGPointMake(.76, 1)), NSValue.byPoint(CGPointMake(0, 1))],
            @[NSValue.byPoint(CGPointMake(.24, 0)), NSValue.byPoint(CGPointMake(1, 0)),
              NSValue.byPoint(CGPointMake(.76, 1)), NSValue.byPoint(CGPointMake(0, 1))],
            @[NSValue.byPoint(CGPointMake(.24, 0)), NSValue.byPoint(CGPointMake(1, 0)),
              NSValue.byPoint(CGPointMake(1, 1)), NSValue.byPoint(CGPointMake(0, 1))],
            // 六边形
            @[NSValue.byPoint(CGPointMake(.5, 0)), NSValue.byPoint(CGPointMake(1, .25)),
              NSValue.byPoint(CGPointMake(1, .75)), NSValue.byPoint(CGPointMake(.5, 1)),
              NSValue.byPoint(CGPointMake(0, .75)), NSValue.byPoint(CGPointMake(0, .25))],
            // 对折形状
            @[NSValue.byPoint(CGPointMake(0, 0)), NSValue.byPoint(CGPointMake(1, 0)),
              NSValue.byPoint(CGPointMake(.75, .5)), NSValue.byPoint(CGPointMake(1, 1)),
              NSValue.byPoint(CGPointMake(0, 1)), NSValue.byPoint(CGPointMake(.25, .5))],
            // 箭头
            @[NSValue.byPoint(CGPointMake(0, .32)), NSValue.byPoint(CGPointMake(.7, .32)),
              NSValue.byPoint(CGPointMake(.7, 0)), NSValue.byPoint(CGPointMake(1, .5)),
              NSValue.byPoint(CGPointMake(.7, 1)), NSValue.byPoint(CGPointMake(.7, .68)),
              NSValue.byPoint(CGPointMake(0, .68))]
        ];
        NSArray<UIColor *> *colors = @[
            RGB_COLOR(255, 181, 121), RGB_COLOR(143, 220, 177), RGB_COLOR(144, 213, 240),
            RGB_COLOR(199, 170, 244), RGB_COLOR(239, 194, 155), RGB_COLOR(250, 168, 209)
        ];
        NSMutableArray<IrregularBtn *> *buttons = [NSMutableArray arrayWithCapacity:colors.count];
        for (UIColor *color in colors) {
            IrregularBtn *button = IrregularBtn.new;
            button
                .jobsResetBtnTitle(@"按钮".jobsTr())
                .jobsResetBtnTitleCor(UIColor.blackColor)
                .jobsResetBtnTitleFont(UIFontWeightMediumSize(16))
                .byAddTarget(self, @selector(randomizeButtonColor:), UIControlEventTouchUpInside)
                .byBgColor(color)
                .addOn(self.view);
            [buttons addObject:button];
        }
        _polygonButtons = buttons.copy;
    };
}

- (void)randomizeButtonColor:(IrregularBtn *)button {
    CGFloat red = (160 + arc4random_uniform(96)) / 255.0;
    CGFloat green = (160 + arc4random_uniform(96)) / 255.0;
    CGFloat blue = (160 + arc4random_uniform(96)) / 255.0;
    button.byBgColor([UIColor colorWithRed:red green:green blue:blue alpha:1]);
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    if (_polygonButtons.count == 0) return;

    CGRect safeFrame = self.view.safeAreaLayoutGuide.layoutFrame;
    CGFloat left = CGRectGetMinX(safeFrame) + 16;
    CGFloat top = MAX(CGRectGetMinY(safeFrame), CGRectGetMaxY(self.gk_navigationBar.frame)) + 24;
    CGFloat width = MAX(0, CGRectGetWidth(safeFrame) - 32);
    CGFloat height = MIN(370, MAX(0, CGRectGetMaxY(safeFrame) - top - 16));
    if (width <= 28 || height <= 28) return;

    CGFloat gap = 14;
    CGFloat smallWidth = (width - gap * 2) / 3;
    CGFloat mediumWidth = (width - gap) / 2;
    CGFloat smallHeight = MIN(64, (height - gap * 2) * .27);
    CGFloat mediumHeight = (height - gap * 2 - smallHeight) / 2;
    CGFloat middleTop = top + smallHeight + gap;
    CGFloat bottomTop = middleTop + mediumHeight + gap;

    CGRect frames[] = {
        CGRectMake(left, top, smallWidth, smallHeight),
        CGRectMake(left + smallWidth + gap, top, smallWidth, smallHeight),
        CGRectMake(left + (smallWidth + gap) * 2, top, smallWidth, smallHeight),
        CGRectMake(left, middleTop, mediumWidth, mediumHeight),
        CGRectMake(left + mediumWidth + gap, middleTop, mediumWidth, mediumHeight),
        CGRectMake(left, bottomTop, width, mediumHeight)
    };
    for (NSUInteger index = 0; index < _polygonButtons.count; index++) {
        IrregularBtn *button = _polygonButtons[index];
        CGRect frame = frames[index];
        if (CGRectEqualToRect(frame, button.frame)) continue;

        NSMutableArray<NSValue *> *points = button.pointMutArr;
        [points removeAllObjects];
        for (NSValue *vertex in self->_polygonVertices[index]) {
            CGPoint unit = vertex.CGPointValue;
            [points addObject:NSValue.byPoint(CGPointMake(unit.x * CGRectGetWidth(frame),
                                                         unit.y * CGRectGetHeight(frame)))];
        }
        button.byFrame(frame);
        [button setNeedsLayout];
    }
}

@end
