//
//  JobsOCRootProgressDemoItemCell.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCRootProgressDemoItemCell.h"
#import "JobsOCRootFoldTableCell.h"

static CGFloat const JobsOCChargingAnimationWidth = 26;
static CGFloat const JobsOCChargingAnimationHeight = 20;
static CGFloat const JobsOCChargingTitleSpacing = 6;

@interface JobsOCRootProgressDemoItemCell ()

@property (nonatomic, strong) UIView *chargingAnimation;
@property (nonatomic, copy) NSArray <UIView *>*chargingSegments;

@end

@implementation JobsOCRootProgressDemoItemCell

-(instancetype)initWithStyle:(UITableViewCellStyle)style
              reuseIdentifier:(NSString *)reuseIdentifier{
    if (self = [super initWithStyle:style
                    reuseIdentifier:reuseIdentifier]) {
        [self setupChargingAnimation];
    }
    return self;
}

/// 三格由共用进度计时器驱动。
-(void)setupChargingAnimation{
    self.chargingAnimation = jobsMakeView(^(__kindof UIView *view) {
        view.userInteractionEnabled = NO;
        view.accessibilityElementsHidden = YES;
    });
    self.chargingAnimation.addOn(self.contentView);
    NSMutableArray <UIView *>*segments = NSMutableArray.array;
    for (NSInteger index = 0; index < 3; index++) {
        CGFloat height = 8 + 5 * index;
        UIView *segment = jobsMakeView(^(__kindof UIView *view) {
            view.byFrame(CGRectMake(2.5 + 8 * index, JobsOCChargingAnimationHeight - height, 5, height))
                .byCornerRadius(1.5);
        });
        segment.addOn(self.chargingAnimation);
        [segments addObject:segment];
    }
    self.chargingSegments = segments;
}

/// 动效留在主标题行，跑马灯在余下的标题宽度中运行。
-(void)layoutSubviews{
    [super layoutSubviews];
    UILabel *title = self.textLabel;
    CGRect textFrame = title.frame;
    CGFloat reservedWidth = JobsOCChargingAnimationWidth + JobsOCChargingTitleSpacing;
    CGFloat height = MAX(CGRectGetHeight(textFrame), JobsOCChargingAnimationHeight);
    BOOL isRTL = self.effectiveUserInterfaceLayoutDirection == UIUserInterfaceLayoutDirectionRightToLeft;
    CGFloat animationX = isRTL ? CGRectGetMaxX(textFrame) - JobsOCChargingAnimationWidth : CGRectGetMinX(textFrame);
    self.chargingAnimation.byFrame(CGRectMake(animationX,
                                             CGRectGetMidY(textFrame) - JobsOCChargingAnimationHeight / 2,
                                             JobsOCChargingAnimationWidth,
                                             JobsOCChargingAnimationHeight));
    if (!isRTL) {
        textFrame.origin.x += reservedWidth;
    }
    textFrame.origin.y -= (height - CGRectGetHeight(textFrame)) / 2;
    textFrame.size.height = height;
    textFrame.size.width = MAX(0, CGRectGetWidth(textFrame) - reservedWidth);
    title.byFrame(textFrame);
}

/// 依次点亮三格。启用减弱动态效果时显示静态满格。
-(void)updateChargingPhase:(NSInteger)phase{
    NSInteger activeSegments = UIAccessibilityIsReduceMotionEnabled() ? 3 : MIN(3, MAX(0, phase) + 1);
    [self.chargingSegments enumerateObjectsUsingBlock:^(UIView *segment, NSUInteger index, BOOL *stop) {
        (void)stop;
        UIColor *color = index < (NSUInteger)activeSegments ? JobsSystemGreenColor : JobsSecondaryLabelColor.colorWithAlphaComponentBy(.35);
        segment.byBgColor(color);
    }];
}

@end
