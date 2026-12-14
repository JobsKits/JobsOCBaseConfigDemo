//
//  JobsAsyncUIKitMomentCell.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitMomentCell.h"
#import <CoreText/CoreText.h>
#import <JobsAvatarInitials/JobsAvatarInitials.h>
#import "JobsAsyncUIKitMomentPost.h"
#import "JobsOCThemeAwareDemoVC.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

#if __has_include(<JobsAsyncMediaGrid/JobsAsyncMediaGrid.h>)
#import <JobsAsyncMediaGrid/JobsAsyncMediaGrid.h>
#else
#import "JobsAsyncMediaGrid.h"
#endif

typedef void (^JobsAsyncUIKitMomentAction)(void);

@interface JobsAsyncUIKitMomentCell ()

@property (nonatomic, copy, readwrite, nullable) NSString *representedPostID;
Prop_strong() UIStackView *bodyStack;
Prop_strong() UIStackView *actionsStack;
Prop_strong() JobsAsyncUIKitLabel *authorLabel;
Prop_strong() JobsAsyncUIKitLabel *bodyLabel;
Prop_strong() UILabel *timeLabel;
Prop_strong() UILabel *avatarView;
Prop_copy() NSString *bodyText;
Prop_assign() BOOL bodyExpanded;
Prop_assign() CGFloat measuredBodyWidth;
Prop_copy() UIContentSizeCategory measuredBodyContentSize;
Prop_strong() UIStackView *moreActions;
Prop_strong() UIView *actionsSurface;
Prop_strong() UIButton *likeAction;
Prop_strong() UIButton *commentAction;
Prop_strong() UIButton *moreButton;
Prop_strong() JobsAsyncUIKitLabel *commentsLabel;
Prop_strong() JobsOCAsyncMediaGridView *mediaGrid;

@end

@implementation JobsAsyncUIKitMomentCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self installSubviews];
    }
    return self;
}

- (void)installSubviews {
    self.bySelectionStyle(UITableViewCellSelectionStyleNone);
    self.contentView.byBgColor(JobsSystemBackgroundColor);
    self.avatarView
        .addOn(self.contentView)
        .byAdd(^(MASConstraintMaker *make) {
            make.leading.equalTo(self.contentView).offset(16);
            make.top.equalTo(self.contentView).offset(15);
            make.size.mas_equalTo(CGSizeMake(42, 42));
        });
    self.bodyStack
        .addOn(self.contentView)
        .byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.avatarView);
            make.leading.equalTo(self.avatarView.mas_trailing).offset(12);
            make.trailing.equalTo(self.contentView).inset(16);
            make.bottom.equalTo(self.contentView).inset(15).priority(999);
        });
    for (UIView *view in @[self.authorLabel, self.bodyLabel, self.mediaGrid,
                           self.actionsStack, self.commentsLabel]) {
        [self.bodyStack addArrangedSubview:view];
    }
    [self.actionsStack addArrangedSubview:self.timeLabel];
    [self.actionsStack addArrangedSubview:self.moreButton];
    self.moreActions
        .addOn(self.contentView)
        .byAdd(^(MASConstraintMaker *make) {
            make.trailing.equalTo(self.moreButton.mas_leading).offset(-4);
            make.centerY.equalTo(self.moreButton);
            make.leading.greaterThanOrEqualTo(self.contentView).offset(12);
            make.width.equalTo(@208).priorityHigh();
        });
    [self.authorLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@28).priority(999);
    }];
}

- (UIStackView *)bodyStack {
    if (!_bodyStack) {
        _bodyStack = jobsMakeStackView(^(__kindof UIStackView *stack) {
            stack
                .byAxis(UILayoutConstraintAxisVertical)
                .bySpacing(6);
        });
    }
    return _bodyStack;
}

- (UIStackView *)actionsStack {
    if (!_actionsStack) {
        _actionsStack = jobsMakeStackView(^(__kindof UIStackView *stack) {
            stack
                .byAxis(UILayoutConstraintAxisHorizontal)
                .byAlignment(UIStackViewAlignmentCenter)
                .byDistribution(UIStackViewDistributionFill)
                .bySpacing(8);
        });
    }
    return _actionsStack;
}

- (JobsAsyncUIKitLabel *)authorLabel {
    if (!_authorLabel) {
        _authorLabel = JobsAsyncUIKitLabel.new;
        _authorLabel.font = UIFontWeightBoldSize(16);
        JobsOCBindAsyncDemoLabelColor(_authorLabel);
        _authorLabel.adjustsFontForContentSizeCategory = YES;
        _authorLabel.textStyle = UIFontTextStyleHeadline;
        _authorLabel.numberOfLines = 1;
        [_authorLabel setContentCompressionResistancePriority:UILayoutPriorityRequired
                                                      forAxis:UILayoutConstraintAxisVertical];
    }
    return _authorLabel;
}

- (JobsAsyncUIKitLabel *)bodyLabel {
    if (!_bodyLabel) {
        _bodyLabel = JobsAsyncUIKitLabel.new;
        _bodyLabel.font = UIFontWeightRegularSize(15);
        JobsOCBindAsyncDemoLabelColor(_bodyLabel);
        _bodyLabel.adjustsFontForContentSizeCategory = YES;
        _bodyLabel.textStyle = UIFontTextStyleBody;
        _bodyLabel.numberOfLines = 0;
        _bodyLabel.lineBreakMode = NSLineBreakByWordWrapping;
        __weak typeof(self) weakSelf = self;
        _bodyLabel.linkHandler = ^(id link) {
            JobsAsyncUIKitMomentCell *cell = weakSelf;
            if (cell.onExpand && cell.representedPostID) {
                cell.onExpand(cell.representedPostID);
            }
        };
        [_bodyLabel setContentCompressionResistancePriority:UILayoutPriorityRequired
                                                    forAxis:UILayoutConstraintAxisVertical];
    }
    return _bodyLabel;
}

- (UILabel *)timeLabel {
    if (!_timeLabel) {
        _timeLabel = jobsMakeLabel(^(__kindof UILabel *label) {
            label
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleFootnote])
                .byTextCor(JobsSecondaryLabelColor)
                .byNumberOfLines(0);
            label.adjustsFontForContentSizeCategory = YES;
        });
    }
    return _timeLabel;
}

- (UILabel *)avatarView {
    if (!_avatarView) {
        _avatarView = jobsMakeLabel(^(__kindof UILabel *label) {
            label
                .byFont(UIFontWeightBoldSize(18))
                .byTextCor(UIColor.whiteColor)
                .byTextAlignment(NSTextAlignmentCenter)
                .byNumberOfLines(1)
                .byAccessibilityElement(NO)
                .byClipsToBounds(YES)
                .byCornerRadius(8);
        });
    }
    return _avatarView;
}

- (UIButton *)actionButtonWithTitle:(NSString *)title handler:(JobsAsyncUIKitMomentAction)handler {
    UIButton *button = jobsMakeButton(^(__kindof UIButton *view) {
        view
            .jobsResetBtnTitle(title)
            .jobsResetBtnTitleCor(JobsLabelColor)
            .jobsResetBtnBgCor(UIColor.clearColor)
            .jobsResetBtnTitleFont([UIFont preferredFontForTextStyle:UIFontTextStyleFootnote]);
        UIAction *action = jobsMakeAction(title, nil, nil, ^(UIAction *unused) {
            handler();
        }, nil);
        [view addAction:action forControlEvents:UIControlEventTouchUpInside];
    });
    [button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@44).priority(999);
    }];
    return button;
}

- (UIButton *)moreButton {
    if (!_moreButton) {
        __weak typeof(self) weakSelf = self;
        _moreButton = jobsMakeButton(^(__kindof UIButton *button) {
            UIButtonConfiguration *configuration = UIButtonConfiguration.plainButtonConfiguration;
            configuration.image = [UIImage systemImageNamed:@"ellipsis"];
            configuration.preferredSymbolConfigurationForImage = [UIImageSymbolConfiguration configurationWithPointSize:18
                                                                                                                 weight:UIImageSymbolWeightSemibold];
            configuration.baseForegroundColor = JobsLabelColor;
            button
                .byConfiguration(configuration)
                .byAccessibilityLabel(@"点赞和评论".jobsTr());
            [button addAction:jobsMakeAction(@"", nil, nil, ^(UIAction *action) {
                JobsAsyncUIKitMomentCell *cell = weakSelf;
                if (cell.onMore) {
                    cell.onMore(cell);
                }
            }, nil) forControlEvents:UIControlEventTouchUpInside];
        });
        _moreButton.byAdd(^(MASConstraintMaker *make) {
            make.height.greaterThanOrEqualTo(@44);
            make.width.equalTo(@44);
        });
    }
    return _moreButton;
}

- (UIButton *)likeAction {
    if (!_likeAction) {
        __weak typeof(self) weakSelf = self;
        _likeAction = [self actionButtonWithTitle:@"点赞".jobsTr() handler:^{
            JobsAsyncUIKitMomentCell *cell = weakSelf;
            if (!cell) {
                return;
            }
            cell.actionsVisible = NO;
            if (cell.onLike && cell.representedPostID) {
                cell.onLike(cell.representedPostID);
            }
        }];
        _likeAction.byAccessibilityIdentifier(@"jobs.asyncUIKit.moments.action.like");
    }
    return _likeAction;
}

- (UIButton *)commentAction {
    if (!_commentAction) {
        __weak typeof(self) weakSelf = self;
        _commentAction = [self actionButtonWithTitle:@"评论".jobsTr() handler:^{
            JobsAsyncUIKitMomentCell *cell = weakSelf;
            if (!cell) {
                return;
            }
            cell.actionsVisible = NO;
            if (cell.onComment && cell.representedPostID) {
                cell.onComment(cell.representedPostID);
            }
        }];
        _commentAction
            .jobsResetBtnImage([UIImage systemImageNamed:@"bubble.left"
                                       withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:14]])
            .jobsResetImagePlacement_Padding(NSDirectionalRectEdgeLeading, 4)
            .byAccessibilityIdentifier(@"jobs.asyncUIKit.moments.action.comment");
    }
    return _commentAction;
}

- (UIStackView *)moreActions {
    if (!_moreActions) {
        _moreActions = jobsMakeStackView(^(__kindof UIStackView *stack) {
            stack
                .byAxis(UILayoutConstraintAxisHorizontal)
                .byAlignment(UIStackViewAlignmentCenter)
                .bySpacing(4)
                .byHidden(YES);
            self.actionsSurface
                .addOn(stack)
                .byAdd(^(MASConstraintMaker *make) {
                    make.leading.trailing.centerY.equalTo(stack);
                    make.height.equalTo(@36);
                });
            UIView *divider = jobsMakeView(^(__kindof UIView *view) {
                view
                    .byBgColor(UIColor.separatorColor)
                    .byAdd(^(MASConstraintMaker *make) {
                        make.width.equalTo(@1);
                        make.height.equalTo(@16);
                    });
            });
            [stack addArrangedSubview:self.likeAction];
            [stack addArrangedSubview:divider];
            [stack addArrangedSubview:self.commentAction];
            [self.likeAction mas_makeConstraints:^(MASConstraintMaker *make) {
                make.width.equalTo(self.commentAction);
            }];
        });
    }
    return _moreActions;
}

- (UIView *)actionsSurface {
    if (!_actionsSurface) {
        _actionsSurface = jobsMakeView(^(__kindof UIView *surface) {
            surface
                .byUserInteractionEnabled(NO)
                .byBgColor(JobsSecondarySystemBackgroundColor)
                .byCornerRadius(8);
        });
    }
    return _actionsSurface;
}

- (void)configureActionsForPost:(JobsAsyncUIKitMomentPost *)post {
    NSString *likeLabel = post.isLiked ? @"取消".jobsTr() : @"点赞".jobsTr();
    NSString *likeTitle = post.likeCount
        ? [NSString stringWithFormat:@"%@ %lu", likeLabel, (unsigned long)post.likeCount]
        : likeLabel;
    UIImage *heart = [UIImage systemImageNamed:post.isLiked ? @"heart.fill" : @"heart"
                             withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:14]];
    heart = [heart imageWithTintColor:UIColor.systemRedColor renderingMode:UIImageRenderingModeAlwaysOriginal];
    self.likeAction
        .jobsResetBtnTitle(likeTitle)
        .jobsResetBtnImage(heart)
        .jobsResetImagePlacement_Padding(NSDirectionalRectEdgeLeading, 4)
        .byAccessibilityLabel(likeTitle);
    self.moreButton
        .byAccessibilityIdentifier([@"jobs.asyncUIKit.moments.more." stringByAppendingString:post.stableID])
        .byAccessibilityValue(likeTitle);
    self.actionsVisible = NO;
}

- (BOOL)areActionsVisible {
    return !self.moreActions.isHidden;
}

- (void)setActionsVisible:(BOOL)visible {
    self.moreActions.byHidden(!visible);
}

- (BOOL)containsActionsTouch:(UITouch *)touch {
    return [self.moreActions pointInside:[touch locationInView:self.moreActions] withEvent:nil] ||
           [self.moreButton pointInside:[touch locationInView:self.moreButton] withEvent:nil];
}

- (NSUInteger)endOfThirdLineForText:(NSString *)text width:(CGFloat)width {
    UIFont *font = self.bodyLabel.font;
    UIFontMetrics *metrics = [UIFontMetrics metricsForTextStyle:self.bodyLabel.textStyle];
    CGFloat pointSize = [metrics scaledValueForValue:font.pointSize compatibleWithTraitCollection:self.traitCollection];
    NSAttributedString *input = [[NSAttributedString alloc] initWithString:text
                                                               attributes:@{ NSFontAttributeName: [font fontWithSize:pointSize] }];
    CTFramesetterRef setter = CTFramesetterCreateWithAttributedString((__bridge CFAttributedStringRef)input);
    CGPathRef path = CGPathCreateWithRect(CGRectMake(0, 0, width, 20000), NULL);
    CTFrameRef frame = CTFramesetterCreateFrame(setter, CFRangeMake(0, 0), path, NULL);
    CFArrayRef lines = CTFrameGetLines(frame);
    NSUInteger end = text.length;
    if (CFArrayGetCount(lines) > 3) {
        CTLineRef third = CFArrayGetValueAtIndex(lines, 2);
        CFRange range = CTLineGetStringRange(third);
        end = (NSUInteger)(range.location + range.length);
    }
    CFRelease(frame);
    CGPathRelease(path);
    CFRelease(setter);
    return end;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self updateBodyForWidth:CGRectGetWidth(self.bodyLabel.bounds)];
}

- (void)updateBodyForWidth:(CGFloat)width {
    UIContentSizeCategory contentSize = self.traitCollection.preferredContentSizeCategory;
    if (!self.bodyText.length || width <= 0 ||
        (width == self.measuredBodyWidth && [self.measuredBodyContentSize isEqualToString:contentSize])) {
        return;
    }
    self.measuredBodyWidth = width;
    self.measuredBodyContentSize = contentSize;
    NSUInteger visibleEnd = [self endOfThirdLineForText:self.bodyText width:width];
    if (visibleEnd >= self.bodyText.length && !self.bodyExpanded) {
        self.bodyLabel.text = self.bodyText;
        return;
    }

    NSString *action = self.bodyExpanded ? @"收起".jobsTr() : @"显示".jobsTr();
    NSString *separator = self.bodyExpanded ? @" " : @"…";
    NSString *body = self.bodyText;
    if (!self.bodyExpanded) {
        if (visibleEnd > 0) {
            NSRange grapheme = [body rangeOfComposedCharacterSequenceAtIndex:visibleEnd - 1];
            visibleEnd = MIN(visibleEnd, NSMaxRange(grapheme) == visibleEnd ? visibleEnd : grapheme.location);
        }
        body = [[body substringToIndex:visibleEnd] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
        NSString *proposal = [NSString stringWithFormat:@"%@%@%@", body, separator, action];
        while (body.length && [self endOfThirdLineForText:proposal width:width] < proposal.length) {
            NSRange lastCharacter = [body rangeOfComposedCharacterSequenceAtIndex:body.length - 1];
            body = [body substringToIndex:lastCharacter.location];
            proposal = [NSString stringWithFormat:@"%@%@%@", body, separator, action];
        }
    }
    NSMutableAttributedString *line = [[NSMutableAttributedString alloc] initWithString:[body stringByAppendingString:separator]];
    [line appendAttributedString:[[NSAttributedString alloc] initWithString:action
                                                                 attributes:@{ NSForegroundColorAttributeName: UIColor.linkColor,
                                                                               NSLinkAttributeName: action }]];
    self.bodyLabel.attributedText = line;
}

- (JobsAsyncUIKitLabel *)commentsLabel {
    if (!_commentsLabel) {
        _commentsLabel = JobsAsyncUIKitLabel.new;
        _commentsLabel.font = UIFontWeightRegularSize(14);
        JobsOCBindAsyncDemoLabelColor(_commentsLabel);
        _commentsLabel.adjustsFontForContentSizeCategory = YES;
        _commentsLabel.textStyle = UIFontTextStyleFootnote;
        _commentsLabel.numberOfLines = 0;
        _commentsLabel.textInsets = UIEdgeInsetsMake(8, 10, 8, 10);
        _commentsLabel
            .byBgColor(JobsSecondarySystemBackgroundColor)
            .byClipsToBounds(YES)
            .byCornerRadius(8);
        [_commentsLabel setContentCompressionResistancePriority:UILayoutPriorityRequired
                                                        forAxis:UILayoutConstraintAxisVertical];
    }
    return _commentsLabel;
}

- (JobsOCAsyncMediaGridView *)mediaGrid {
    if (!_mediaGrid) {
        _mediaGrid = [[JobsOCAsyncMediaGridView alloc] initWithFrame:CGRectZero];
        _mediaGrid.previewAccessibilityIdentifier = @"jobs.asyncUIKit.moments.preview";
    }
    return _mediaGrid;
}

- (void)configureWithPost:(JobsAsyncUIKitMomentPost *)post
               mediaItems:(NSArray<JobsOCMediaItem *> *)mediaItems {
    self.representedPostID = post.stableID;
    self.authorLabel.text = post.author;
    self.authorLabel.byAccessibilityIdentifier([@"jobs.asyncUIKit.moments.author." stringByAppendingString:post.stableID]);
    self.bodyText = [post.body stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    self.bodyExpanded = post.isExpanded;
    self.measuredBodyWidth = 0;
    self.bodyLabel
        .byAccessibilityIdentifier([@"jobs.asyncUIKit.moments.body." stringByAppendingString:post.stableID])
        .byHidden(self.bodyText.length == 0);
    self.bodyLabel.text = nil;
    [self updateBodyForWidth:CGRectGetWidth(self.contentView.bounds) - 86];
    self.timeLabel.byText(post.time);
    [self configureActionsForPost:post];
    self.avatarView
        .byText([JobsAvatarInitials textForName:post.author])
        .byBgColor([JobsAvatarInitials backgroundColorForName:post.author]);
    self.commentsLabel.text = [post.comments componentsJoinedByString:@"\n"];
    self.commentsLabel.hidden = post.comments.count == 0;
    self.mediaGrid.accessibilityIdentifierPrefix = [@"jobs.asyncUIKit.moments.media." stringByAppendingString:post.stableID];
    self.mediaGrid.items = mediaItems;
    self.mediaGrid.byHidden(mediaItems.count == 0);
    [self setNeedsLayout];
}

- (void)cancelIfRepresentingPost:(NSString *)postID {
    if (![self.representedPostID isEqualToString:postID]) {
        return;
    }
    for (JobsAsyncUIKitRenderView *view in @[self.authorLabel, self.bodyLabel, self.commentsLabel]) {
        [view cancelRendering];
    }
}

- (void)resumeVisibleTextRendering {
    for (JobsAsyncUIKitLabel *label in @[self.authorLabel, self.bodyLabel, self.commentsLabel]) {
        if (!label.isHidden && label.text.length && !label.renderedImage) {
            [label setNeedsAsyncRender];
        }
    }
}

- (void)prepareForReuse {
    [super prepareForReuse];
    if (self.representedPostID) {
        [self cancelIfRepresentingPost:self.representedPostID];
    }
    self.representedPostID = nil;
    self.avatarView
        .byText(nil)
        .byBgColor(UIColor.clearColor);
    self.bodyText = nil;
    self.bodyLabel.text = nil;
    self.actionsVisible = NO;
    self.onExpand = nil;
    self.onLike = nil;
    self.onComment = nil;
    self.onMore = nil;
    self.mediaGrid.items = @[];
}

@end
