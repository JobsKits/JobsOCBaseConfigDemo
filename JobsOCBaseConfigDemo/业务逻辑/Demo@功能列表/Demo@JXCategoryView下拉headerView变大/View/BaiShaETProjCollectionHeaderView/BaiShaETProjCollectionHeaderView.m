//
//  BaiShaETProjCollectionHeaderView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "BaiShaETProjCollectionHeaderView.h"

@interface BaiShaETProjCollectionHeaderView ()

Prop_strong()UIView *surfaceView;
Prop_strong()UIImageView *avatarView;
Prop_strong()UILabel *levelLabel;
Prop_strong()UILabel *progressLabel;
Prop_strong()UIProgressView *progressView;
Prop_assign()CGFloat stretch;

@end

@interface BaiShaETProjCollectionHeaderView (JobsPropertyDSLSetterAutogen_31ccc9afb3)
- (void)setIsZoom:(BOOL)data;
@end

@implementation BaiShaETProjCollectionHeaderView

@synthesize viewModel = _viewModel;

+ (JobsRetCGSizeByIDBlock _Nonnull)viewSizeByModel {
    return ^CGSize(id _Nullable data) {
        return CGSizeMake(JobsMainScreen_WIDTH(), 224);
    };
}

- (jobsByIDBlock _Nonnull)jobsRichViewByModel {
    @jobs_weakify(self)
    return ^(UIViewModel *model) {
        @jobs_strongify(self)
        if (!self) return;
        self.byViewModel(model);
        self.byClipsToBounds(NO).byBgColor(JobsClearColor);
        self.surfaceView.byVisible(YES);
        self.avatarView.byVisible(YES);
        self.levelLabel.byVisible(YES);
        self.progressLabel.byText([NSString stringWithFormat:@"%@  19.93%%", @"當前晉級進度".jobsTr()]).byVisible(YES);
        self.progressView.byVisible(YES);
    };
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self applyStretch];
}

- (void)scrollViewDidScrollWithContentOffsetY:(CGFloat)contentOffsetY {
    CGFloat stretch = self.isZoom ? MAX(0, -contentOffsetY) : 0;
    if (self.stretch == stretch) return;
    self.stretch = stretch;
    [self applyStretch];
}

- (void)applyStretch {
    CGRect bounds = self.bounds;
    if (CGRectIsEmpty(bounds) || !_surfaceView) return;
    // Keep the pager's logical header height stable so its pinned tabs don't jump.
    _surfaceView.byFrame(CGRectMake(0, -self.stretch,
                                    CGRectGetWidth(bounds), CGRectGetHeight(bounds) + self.stretch));
    CGFloat scale = 1 + MIN(self.stretch / 380.0, 0.20);
    _avatarView.transform = CGAffineTransformMakeScale(scale, scale);
}

- (UIView *)surfaceView {
    if (!_surfaceView) {
        _surfaceView = jobsMakeView(^(UIView *view) {
            view.byBgColor(JobsSecondarySystemBackgroundColor)
                .byUserInteractionEnabled(NO)
                .byAccessibilityIdentifier(@"jobs.jx.header.surface");
        }).addOn(self);
    }
    return _surfaceView;
}

- (UIImageView *)avatarView {
    if (!_avatarView) {
        _avatarView = jobsMakeImageView(^(UIImageView *view) {
            view.byImage(@"默认头像".img)
                .byContentMode(UIViewContentModeScaleAspectFill)
                .byCornerRadius(29)
                .byClipsToBounds(YES);
        }).addOn(self).byAdd(^(MASConstraintMaker *make) {
            make.centerX.equalTo(self);
            make.top.equalTo(self).offset(24);
            make.width.height.mas_equalTo(58);
        });
    }
    return _avatarView;
}

- (UILabel *)levelLabel {
    if (!_levelLabel) {
        _levelLabel = jobsMakeLabel(^(UILabel *label) {
            label.byText(@"VIP 0")
                .byFont(UIFontWeightSemiboldSize(24))
                .byTextCor(JobsLabelColor)
                .byTextAlignment(NSTextAlignmentCenter)
                .byAccessibilityIdentifier(@"jobs.jx.header.level");
        }).addOn(self).byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.avatarView.mas_bottom).offset(12);
            make.left.right.equalTo(self).inset(24);
        });
    }
    return _levelLabel;
}

- (UILabel *)progressLabel {
    if (!_progressLabel) {
        _progressLabel = jobsMakeLabel(^(UILabel *label) {
            label.byFont(UIFontWeightRegularSize(15))
                .byTextCor(JobsLabelColor)
                .byNumberOfLines(2)
                .byAccessibilityIdentifier(@"jobs.jx.header.progress");
        }).addOn(self).byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.levelLabel.mas_bottom).offset(14);
            make.left.right.equalTo(self).inset(24);
        });
    }
    return _progressLabel;
}

- (UIProgressView *)progressView {
    if (!_progressView) {
        _progressView = jobsMakeProgressView(^(UIProgressView *view) {
            view.byProgressTintColor(JobsSystemBlueColor)
                .byTrackTintColor(JobsSystemGray4Color);
            view.progress = 0.1993;
        }).addOn(self).byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.progressLabel.mas_bottom).offset(9);
            make.height.mas_equalTo(4);
            make.left.right.equalTo(self.progressLabel);
        });
    }
    return _progressView;
}

// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_BEGIN BaiShaETProjCollectionHeaderView
- (JobsRetBaiShaETProjCollectionHeaderViewByBOOLBlock _Nonnull)byZoom {
    @jobs_weakify(self)
    return ^__kindof BaiShaETProjCollectionHeaderView *_Nullable(BOOL data) {
        @jobs_strongify(self)
        [self setIsZoom:data];
        return self;
    };
}
// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_END BaiShaETProjCollectionHeaderView

@end
