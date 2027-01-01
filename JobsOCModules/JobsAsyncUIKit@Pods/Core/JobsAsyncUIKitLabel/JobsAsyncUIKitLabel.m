//
//  JobsAsyncUIKitLabel.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitLabel.h"

static CTTextAlignment JobsAsyncUIKitCoreTextAlignment(NSTextAlignment value) {
    switch (value) {
        /// 左对齐。
        case NSTextAlignmentLeft:
            return kCTTextAlignmentLeft;
        /// 右对齐。
        case NSTextAlignmentRight:
            return kCTTextAlignmentRight;
        /// 居中对齐。
        case NSTextAlignmentCenter:
            return kCTTextAlignmentCenter;
        /// 两端对齐。
        case NSTextAlignmentJustified:
            return kCTTextAlignmentJustified;
        /// 未显式指定时由文本决定阅读方向。
        default:
            return kCTTextAlignmentNatural;
    }
}

static CTWritingDirection JobsAsyncUIKitCoreTextDirection(NSWritingDirection value) {
    if (value == NSWritingDirectionLeftToRight) {
        return kCTWritingDirectionLeftToRight;
    }
    if (value == NSWritingDirectionRightToLeft) {
        return kCTWritingDirectionRightToLeft;
    }
    return kCTWritingDirectionNatural;
}

static CGFloat JobsAsyncUIKitNonnegativeInset(CGFloat value) {
    return isfinite(value) ? MAX(0, value) : 0;
}

@implementation JobsAsyncUIKitLabel {
    UITapGestureRecognizer *_linkTap;
    JobsAsyncUIKitTextLayout *_renderedTextLayout;
    JobsAsyncUIKitTask *_activeMeasurement;
    NSUInteger _measurementVersion;
    CGFloat _measuredWidth;
    CGFloat _measuredHeight;
    BOOL _needsMeasurement;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self configureLabel];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self configureLabel];
    }
    return self;
}

- (void)configureLabel {
    _font = [UIFont systemFontOfSize:17];
    _textColor = UIColor.labelColor;
    _numberOfLines = 1;
    _textAlignment = NSTextAlignmentNatural;
    _lineBreakMode = NSLineBreakByTruncatingTail;
    _textStyle = UIFontTextStyleBody;
    _needsMeasurement = YES;

    self.isAccessibilityElement = YES;
    self.accessibilityTraits = UIAccessibilityTraitStaticText;
    self.userInteractionEnabled = NO;
    _linkTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(activateLinkAtTap:)];
    [self addGestureRecognizer:_linkTap];
}

- (void)setText:(NSString *)text {
    _text = [text copy];
    _attributedText = nil;
    [self setNeedsAsyncRender];
}

- (void)setAttributedText:(NSAttributedString *)attributedText {
    _attributedText = [attributedText copy];
    _text = [_attributedText.string copy];
    [self setNeedsAsyncRender];
}

- (void)setFont:(UIFont *)font {
    _font = font ?: [UIFont systemFontOfSize:17];
    [self setNeedsAsyncRender];
}

- (void)setTextColor:(UIColor *)textColor {
    _textColor = textColor ?: UIColor.labelColor;
    [self setNeedsAsyncRender];
}

- (void)setNumberOfLines:(NSInteger)numberOfLines {
    _numberOfLines = MAX(0, numberOfLines);
    [self setNeedsAsyncRender];
}

- (void)setLineBreakMode:(NSLineBreakMode)lineBreakMode {
    _lineBreakMode = lineBreakMode;
    [self setNeedsAsyncRender];
}

- (void)setTextAlignment:(NSTextAlignment)textAlignment {
    _textAlignment = textAlignment;
    [self setNeedsAsyncRender];
}

- (void)setAdjustsFontForContentSizeCategory:(BOOL)adjustsFontForContentSizeCategory {
    _adjustsFontForContentSizeCategory = adjustsFontForContentSizeCategory;
    [self setNeedsAsyncRender];
}

- (void)setTextStyle:(UIFontTextStyle)textStyle {
    _textStyle = [textStyle copy] ?: UIFontTextStyleBody;
    [self setNeedsAsyncRender];
}

- (void)setTextInsets:(UIEdgeInsets)textInsets {
    _textInsets = textInsets;
    [self setNeedsAsyncRender];
}

- (void)setPreferredMaxLayoutWidth:(CGFloat)preferredMaxLayoutWidth {
    _preferredMaxLayoutWidth = isfinite(preferredMaxLayoutWidth) ? MAX(0, preferredMaxLayoutWidth) : 0;
    [self setNeedsAsyncRender];
}

- (void)dealloc {
    [_activeMeasurement cancel];
}

- (void)setNeedsAsyncRender {
    [self invalidateMeasurement];
    [super setNeedsAsyncRender];
}

- (void)cancelRendering {
    [self invalidateMeasurement];
    [super cancelRendering];
}

- (void)invalidateMeasurement {
    ++_measurementVersion;
    [_activeMeasurement cancel];
    _activeMeasurement = nil;
    _needsMeasurement = YES;
    [self invalidateIntrinsicContentSize];
}

- (CGSize)intrinsicContentSize {
    if (_measuredHeight > 0) {
        return CGSizeMake(UIViewNoIntrinsicMetric, _measuredHeight);
    }

    UIFont *font = self.font;
    if (self.adjustsFontForContentSizeCategory) {
        UIFontMetrics *metrics = [UIFontMetrics metricsForTextStyle:self.textStyle];
        font = [metrics scaledFontForFont:font compatibleWithTraitCollection:self.traitCollection];
    }
    CGFloat height = self.text.length > 0 ? font.lineHeight : 0;
    UIEdgeInsets insets = self.textInsets;
    height += JobsAsyncUIKitNonnegativeInset(insets.top) + JobsAsyncUIKitNonnegativeInset(insets.bottom);
    return CGSizeMake(UIViewNoIntrinsicMetric, ceil(height));
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.bounds.size.width;
    CGFloat preferredWidth = self.preferredMaxLayoutWidth;
    if (preferredWidth > 0) {
        width = width > 0 ? MIN(width, preferredWidth) : preferredWidth;
    }
    if (width <= 0 || !isfinite(width) || (!_needsMeasurement && width == _measuredWidth)) {
        return;
    }
    [_activeMeasurement cancel];
    _needsMeasurement = NO;
    _measuredWidth = width;
    NSUInteger version = ++_measurementVersion;
    __weak typeof(self) weakSelf = self;
    _activeMeasurement = [self measureForWidth:width completion:^(CGSize size) {
        JobsAsyncUIKitLabel *label = weakSelf;
        if (!label || label->_measurementVersion != version) {
            return;
        }
        label->_activeMeasurement = nil;
        if (label->_measuredHeight != size.height) {
            label->_measuredHeight = size.height;
            [label invalidateIntrinsicContentSize];
        }
    }];
}

- (void)setLinkHandler:(void (^)(id))linkHandler {
    _linkHandler = [linkHandler copy];
    self.userInteractionEnabled = _linkHandler != nil;
    [self updateAccessibilityLinks];
}

- (NSString *)accessibilityLabel {
    return [super accessibilityLabel] ?: self.text;
}

- (JobsAsyncUIKitTextLayout *)renderedTextLayout {
    return _renderedTextLayout;
}

- (void)didApplyAsyncRenderOutput:(JobsAsyncUIKitRenderOutput *)output {
    _renderedTextLayout = output.metadata;
    [self updateAccessibilityLinks];
}

- (void)activateLinkAtTap:(UITapGestureRecognizer *)tap {
    id link = [_renderedTextLayout linkAtPoint:[tap locationInView:self]];
    if (link && self.linkHandler) {
        self.linkHandler(link);
    }
}

- (void)updateAccessibilityLinks {
    if (!self.linkHandler || _renderedTextLayout.linkValues.count == 0) {
        self.accessibilityCustomActions = nil;
        return;
    }

    NSMutableArray<UIAccessibilityCustomAction *> *actions = [[NSMutableArray alloc] init];
    __weak typeof(self) weakSelf = self;
    for (id link in _renderedTextLayout.linkValues) {
        NSString *name = [link isKindOfClass:NSURL.class] ? [(NSURL *)link absoluteString] : link;
        UIAccessibilityCustomAction *action = [[UIAccessibilityCustomAction alloc] initWithName:name
                                                                                      actionHandler:^(UIAccessibilityCustomAction *selectedAction) {
            void (^handler)(id) = weakSelf.linkHandler;
            if (!handler) {
                return NO;
            }
            handler(link);
            return YES;
        }];
        [actions addObject:action];
    }
    self.accessibilityCustomActions = actions;
}

- (JobsAsyncUIKitRenderWork)newRenderWorkForSize:(CGSize)size scale:(CGFloat)scale {
    NSAttributedString *text = [self coreTextSnapshot];
    if (text.length == 0) {
        return nil;
    }

    NSUInteger lineLimit = (NSUInteger)self.numberOfLines;
    BOOL truncatesTail = self.lineBreakMode == NSLineBreakByTruncatingTail;
    CTTextAlignment alignment = JobsAsyncUIKitCoreTextAlignment(self.textAlignment);
    CGRect insets = [self renderInsets];
    return ^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        return [JobsAsyncUIKitTextLayout renderText:text
                                              size:size
                                             scale:scale
                                         lineLimit:lineLimit
                                      truncatesTail:truncatesTail
                                          alignment:alignment
                                             insets:insets
                                        isCancelled:isCancelled];
    };
}

- (JobsAsyncUIKitTask *)measureForWidth:(CGFloat)width completion:(void (^)(CGSize))completion {
    NSAssert(NSThread.isMainThread, @"Text snapshots are taken on the main thread.");
    NSAttributedString *text = [self coreTextSnapshot];
    NSUInteger lineLimit = (NSUInteger)self.numberOfLines;
    BOOL truncatesTail = self.lineBreakMode == NSLineBreakByTruncatingTail;
    CTTextAlignment alignment = JobsAsyncUIKitCoreTextAlignment(self.textAlignment);
    CGRect insets = [self renderInsets];
    CGFloat preferredWidth = self.preferredMaxLayoutWidth;
    if (preferredWidth > 0) {
        width = width > 0 ? MIN(width, preferredWidth) : preferredWidth;
    }

    return [JobsAsyncUIKitRenderer.sharedRenderer renderWithPriority:self.renderPriority
                                                           cacheKey:nil
                                                               work:^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        JobsAsyncUIKitTextLayout *layout = [JobsAsyncUIKitTextLayout measureText:text
                                                                          width:width
                                                                      lineLimit:lineLimit
                                                                   truncatesTail:truncatesTail
                                                                       alignment:alignment
                                                                          insets:insets
                                                                     isCancelled:isCancelled];
        return layout ? [[JobsAsyncUIKitRenderOutput alloc] initWithImage:NULL metadata:layout] : nil;
    } completion:^(JobsAsyncUIKitRenderOutput *output) {
        JobsAsyncUIKitTextLayout *layout = output.metadata;
        completion(layout ? layout.size : CGSizeZero);
    }];
}

- (CGRect)renderInsets {
    UIEdgeInsets insets = self.textInsets;
    return CGRectMake(JobsAsyncUIKitNonnegativeInset(insets.left),
                      JobsAsyncUIKitNonnegativeInset(insets.top),
                      JobsAsyncUIKitNonnegativeInset(insets.right),
                      JobsAsyncUIKitNonnegativeInset(insets.bottom));
}

- (NSAttributedString *)coreTextSnapshot {
    NSAssert(NSThread.isMainThread, @"Text snapshots are taken on the main thread.");
    NSAttributedString *original = self.attributedText ?: [[NSAttributedString alloc] initWithString:self.text ?: @""];
    NSMutableAttributedString *snapshot = [[NSMutableAttributedString alloc] initWithString:original.string];

    UITraitCollection *traits = self.traitCollection;
    UIFontMetrics *metrics = self.adjustsFontForContentSizeCategory ? [UIFontMetrics metricsForTextStyle:self.textStyle] : nil;
    UIFont *defaultFont = self.font;
    UIColor *defaultColor = self.textColor;
    NSTextAlignment defaultAlignment = self.textAlignment;
    NSLineBreakMode defaultLineBreakMode = self.lineBreakMode;

    [original enumerateAttributesInRange:NSMakeRange(0, original.length)
                                 options:0
                              usingBlock:^(NSDictionary<NSAttributedStringKey, id> *attributes, NSRange range, BOOL *stop) {
        UIFont *font = attributes[NSFontAttributeName];
        if (![font isKindOfClass:UIFont.class]) {
            font = defaultFont;
        }
        // UIFont 与 CTFont 桥接可保留系统字体、字重和字体变体。
        CTFontRef coreFont = (__bridge CTFontRef)font;
        id frozenFont = (__bridge id)coreFont;
        if (metrics) {
            // 缩放点值可避开 UIFontMetrics 再次接收已缩放字体时的异常。
            CGFloat scaledPointSize = [metrics scaledValueForValue:font.pointSize compatibleWithTraitCollection:traits];
            if (scaledPointSize != font.pointSize) {
                frozenFont = CFBridgingRelease(CTFontCreateCopyWithAttributes(coreFont, scaledPointSize, NULL, NULL));
            }
        }

        UIColor *color = attributes[NSForegroundColorAttributeName];
        if (![color isKindOfClass:UIColor.class]) {
            color = defaultColor;
        }
        CGColorRef coreColor = [color resolvedColorWithTraitCollection:traits].CGColor;
        NSMutableDictionary<NSAttributedStringKey, id> *frozen = [[NSMutableDictionary alloc] init];
        frozen[(__bridge NSString *)kCTFontAttributeName] = frozenFont;
        frozen[(__bridge NSString *)kCTForegroundColorAttributeName] = (__bridge id)coreColor;

        NSParagraphStyle *paragraph = attributes[NSParagraphStyleAttributeName];
        if (![paragraph isKindOfClass:NSParagraphStyle.class]) {
            paragraph = nil;
        }
        CTTextAlignment alignment = JobsAsyncUIKitCoreTextAlignment(paragraph ? paragraph.alignment : defaultAlignment);
        CTWritingDirection direction = JobsAsyncUIKitCoreTextDirection(paragraph ? paragraph.baseWritingDirection : NSWritingDirectionNatural);
        NSLineBreakMode requestedMode = paragraph ? paragraph.lineBreakMode : defaultLineBreakMode;
        CTLineBreakMode lineBreak = requestedMode == NSLineBreakByCharWrapping ? kCTLineBreakByCharWrapping : kCTLineBreakByWordWrapping;
        CGFloat spacing = paragraph.lineSpacing;
        CGFloat paragraphSpacing = paragraph.paragraphSpacing;
        CGFloat paragraphSpacingBefore = paragraph.paragraphSpacingBefore;
        CGFloat lineHeightMultiple = paragraph.lineHeightMultiple;
        CGFloat minimumLineHeight = paragraph.minimumLineHeight;
        CGFloat maximumLineHeight = paragraph.maximumLineHeight;
        CGFloat firstLineHeadIndent = paragraph.firstLineHeadIndent;
        CGFloat headIndent = paragraph.headIndent;
        CGFloat tailIndent = paragraph.tailIndent;
        CTParagraphStyleSetting settings[] = {
            {kCTParagraphStyleSpecifierAlignment, sizeof(alignment), &alignment},
            {kCTParagraphStyleSpecifierBaseWritingDirection, sizeof(direction), &direction},
            {kCTParagraphStyleSpecifierLineBreakMode, sizeof(lineBreak), &lineBreak},
            {kCTParagraphStyleSpecifierLineSpacingAdjustment, sizeof(spacing), &spacing},
            {kCTParagraphStyleSpecifierParagraphSpacing, sizeof(paragraphSpacing), &paragraphSpacing},
            {kCTParagraphStyleSpecifierParagraphSpacingBefore, sizeof(paragraphSpacingBefore), &paragraphSpacingBefore},
            {kCTParagraphStyleSpecifierLineHeightMultiple, sizeof(lineHeightMultiple), &lineHeightMultiple},
            {kCTParagraphStyleSpecifierMinimumLineHeight, sizeof(minimumLineHeight), &minimumLineHeight},
            {kCTParagraphStyleSpecifierMaximumLineHeight, sizeof(maximumLineHeight), &maximumLineHeight},
            {kCTParagraphStyleSpecifierFirstLineHeadIndent, sizeof(firstLineHeadIndent), &firstLineHeadIndent},
            {kCTParagraphStyleSpecifierHeadIndent, sizeof(headIndent), &headIndent},
            {kCTParagraphStyleSpecifierTailIndent, sizeof(tailIndent), &tailIndent}
        };
        CTParagraphStyleRef coreParagraph = CTParagraphStyleCreate(settings, sizeof(settings) / sizeof(settings[0]));
        frozen[(__bridge NSString *)kCTParagraphStyleAttributeName] = CFBridgingRelease(coreParagraph);

        NSDictionary<NSAttributedStringKey, NSAttributedStringKey> *numericAttributes = @{
            NSKernAttributeName: (__bridge NSString *)kCTKernAttributeName,
            NSLigatureAttributeName: (__bridge NSString *)kCTLigatureAttributeName,
            NSUnderlineStyleAttributeName: (__bridge NSString *)kCTUnderlineStyleAttributeName,
            NSStrokeWidthAttributeName: (__bridge NSString *)kCTStrokeWidthAttributeName,
            NSBaselineOffsetAttributeName: (__bridge NSString *)kCTBaselineOffsetAttributeName
        };
        [numericAttributes enumerateKeysAndObjectsUsingBlock:^(NSAttributedStringKey input, NSAttributedStringKey output, BOOL *stop) {
            NSNumber *value = attributes[input];
            if ([value isKindOfClass:NSNumber.class]) {
                frozen[output] = [value copy];
            }
        }];

        NSDictionary<NSAttributedStringKey, NSAttributedStringKey> *colorAttributes = @{
            NSUnderlineColorAttributeName: (__bridge NSString *)kCTUnderlineColorAttributeName,
            NSStrokeColorAttributeName: (__bridge NSString *)kCTStrokeColorAttributeName
        };
        [colorAttributes enumerateKeysAndObjectsUsingBlock:^(NSAttributedStringKey input, NSAttributedStringKey output, BOOL *stop) {
            UIColor *value = attributes[input];
            if ([value isKindOfClass:UIColor.class]) {
                frozen[output] = (__bridge id)[value resolvedColorWithTraitCollection:traits].CGColor;
            }
        }];

        id link = attributes[NSLinkAttributeName] ?: attributes[JobsAsyncUIKitTextLinkAttributeName];
        if ([link isKindOfClass:NSString.class] || [link isKindOfClass:NSURL.class]) {
            frozen[JobsAsyncUIKitTextLinkAttributeName] = [link copy];
        }
        [snapshot setAttributes:frozen range:range];
    }];
    return [snapshot copy];
}

@end
