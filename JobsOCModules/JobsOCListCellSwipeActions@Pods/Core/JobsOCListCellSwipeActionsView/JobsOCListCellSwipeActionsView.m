//
//  JobsOCListCellSwipeActionsView.m
//  JobsOCListCellSwipeActions
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCListCellSwipeActionsView.h"
#import <Masonry/Masonry.h>

@interface JobsOCListCellSwipeActionsView () <UIGestureRecognizerDelegate>

@property (nonatomic, strong, readwrite) UIView *contentView;
@property (nonatomic, strong) UIScrollView *actionScroll;
@property (nonatomic, strong) UIStackView *actionStack;
@property (nonatomic, strong) MASConstraint *actionWidthConstraint;
@property (nonatomic, strong) UIPanGestureRecognizer *swipe;
@property (nonatomic) CGFloat naturalActionWidth;
@property (nonatomic) CGFloat actionWidth;
@property (nonatomic, readwrite) BOOL actionsVisible;

@end

@implementation JobsOCListCellSwipeActionsView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.clipsToBounds = YES;
        _actionScroll = [[UIScrollView alloc] init];
        _actionScroll.showsHorizontalScrollIndicator = NO;
        _actionScroll.alwaysBounceHorizontal = NO;
        _actionScroll.accessibilityElementsHidden = YES;
        _actionScroll.hidden = YES;
        _actionScroll.accessibilityIdentifier = @"jobs.listCellSwipeActions";
        [self addSubview:_actionScroll];
        [_actionScroll mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.right.bottom.equalTo(self);
            self.actionWidthConstraint = make.width.mas_equalTo(0);
        }];
        _actionStack = [[UIStackView alloc] init];
        [_actionScroll addSubview:_actionStack];
        [_actionStack mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.actionScroll);
            make.height.equalTo(self.actionScroll);
        }];

        _contentView = [[UIView alloc] init];
        [self addSubview:_contentView];
        [_contentView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];

        _swipe = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(revealActions:)];
        _swipe.delegate = self;
        [_contentView addGestureRecognizer:_swipe];
    }
    return self;
}

+ (UIButton *)buttonWithTitle:(NSString *)title image:(UIImage *)image color:(UIColor *)color
                   showsTitle:(BOOL)showsTitle handler:(dispatch_block_t)handler {
    UIButtonConfiguration *configuration = UIButtonConfiguration.filledButtonConfiguration;
    configuration.baseBackgroundColor = color;
    configuration.baseForegroundColor = UIColor.whiteColor;
    configuration.image = image;
    configuration.imagePlacement = NSDirectionalRectEdgeTop;
    configuration.imagePadding = 4;
    configuration.title = showsTitle || !image ? title : nil;
    configuration.cornerStyle = UIButtonConfigurationCornerStyleFixed;
    configuration.background.cornerRadius = 0;
    UIButton *button = [UIButton buttonWithConfiguration:configuration
                                            primaryAction:[UIAction actionWithHandler:^(__unused UIAction *sender) {
        handler();
    }]];
    button.accessibilityLabel = title;
    return button;
}

- (void)configureActionButtons:(NSArray<UIButton *> *)buttons {
    [self closeActionsAnimated:NO];
    for (UIView *view in self.actionStack.arrangedSubviews) {
        [view removeFromSuperview];
    }
    CGFloat totalWidth = 0;
    for (UIButton *button in buttons) {
        CGFloat width = MAX(72, ceil(button.intrinsicContentSize.width));
        [self.actionStack addArrangedSubview:button];
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.mas_equalTo(width);
        }];
        totalWidth += width;
    }
    self.naturalActionWidth = totalWidth;
    self.swipe.enabled = buttons.count > 0;
    [self setNeedsLayout];
}

- (void)setActionListIdentifier:(NSString *)actionListIdentifier {
    self.actionScroll.accessibilityIdentifier = actionListIdentifier;
}

- (NSString *)actionListIdentifier {
    return self.actionScroll.accessibilityIdentifier;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = MIN(self.naturalActionWidth, floor(CGRectGetWidth(self.bounds) * 0.78));
    if (width != self.actionWidth) {
        self.actionWidth = width;
        self.actionWidthConstraint.offset(width);
        if (self.actionsVisible) {
            self.contentView.transform = CGAffineTransformMakeTranslation(-width, 0);
        }
    }
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    CGPoint velocity = [self.swipe velocityInView:self];
    return self.actionWidth > 0 && fabs(velocity.x) > fabs(velocity.y) &&
        (velocity.x < 0 || self.actionsVisible);
}

- (void)revealActions:(UIPanGestureRecognizer *)gesture {
    CGFloat delta = [gesture translationInView:self].x;
    CGFloat initial = self.actionsVisible ? -self.actionWidth : 0;
    if (gesture.state == UIGestureRecognizerStateBegan) {
        self.actionScroll.hidden = NO;
        if (self.didBeginReveal) {
            self.didBeginReveal();
        }
    }
    if (gesture.state == UIGestureRecognizerStateBegan || gesture.state == UIGestureRecognizerStateChanged) {
        CGFloat shift = MAX(-self.actionWidth, MIN(0, initial + delta));
        self.contentView.transform = CGAffineTransformMakeTranslation(shift, 0);
    } else if (gesture.state == UIGestureRecognizerStateEnded || gesture.state == UIGestureRecognizerStateCancelled) {
        BOOL show = gesture.state != UIGestureRecognizerStateCancelled &&
            (initial + delta < -self.actionWidth * 0.33 || [gesture velocityInView:self].x < -450);
        [self setActionsVisible:show animated:YES];
    }
}

- (void)closeActionsAnimated:(BOOL)animated {
    [self setActionsVisible:NO animated:animated];
    [self.actionScroll setContentOffset:CGPointZero animated:NO];
}

- (void)setActionsVisible:(BOOL)visible animated:(BOOL)animated {
    self.actionsVisible = visible;
    self.actionScroll.accessibilityElementsHidden = !visible;
    if (self.actionVisibilityDidChange) {
        self.actionVisibilityDidChange(visible);
    }
    if (visible) {
        self.actionScroll.hidden = NO;
    }
    void (^change)(void) = ^{
        self.contentView.transform = visible ? CGAffineTransformMakeTranslation(-self.actionWidth, 0) : CGAffineTransformIdentity;
    };
    if (animated && !UIAccessibilityIsReduceMotionEnabled()) {
        [UIView animateWithDuration:0.18 delay:0
                            options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                         animations:change completion:^(__unused BOOL finished) {
            if (!self.actionsVisible) {
                self.actionScroll.hidden = YES;
            }
        }];
    } else {
        change();
        self.actionScroll.hidden = !visible;
    }
}

@end
