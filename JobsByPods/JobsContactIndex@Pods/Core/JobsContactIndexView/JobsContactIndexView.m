//
//  JobsContactIndexView.m
//  JobsContactIndex
//
//  Created by Jobs on 2026年11月28日，星期六.
//

#import "JobsContactIndexView.h"

#if __has_include(<Masonry/Masonry.h>)
#import <Masonry/Masonry.h>
#else
#import "Masonry.h"
#endif

static const CGFloat JobsIndexArrowWidth = 10;
static const CGFloat JobsIndexBubbleSide = 62;
static const CGFloat JobsIndexKeyHeight = 14;

@interface JobsContactIndexBubble : UIView

- (void)applyFillColor:(UIColor *)fillColor;

@end

@implementation JobsContactIndexBubble {
    UIColor *_fillColor;
}

- (void)applyFillColor:(UIColor *)fillColor {
    _fillColor = fillColor;
    [self setNeedsDisplay];
}

- (void)drawRect:(CGRect)rect {
    CGRect box = self.bounds;
    box.size.width -= JobsIndexArrowWidth;
    CGFloat middle = CGRectGetMidY(box);
    CGFloat right = CGRectGetMaxX(box);
    UIBezierPath *arrow = [UIBezierPath bezierPath];
    [arrow moveToPoint:CGPointMake(right - 1, middle - 8)];
    [arrow addLineToPoint:CGPointMake(CGRectGetMaxX(self.bounds), middle)];
    [arrow addLineToPoint:CGPointMake(right - 1, middle + 8)];
    [arrow closePath];

    UIBezierPath *bubble = [UIBezierPath bezierPathWithRoundedRect:box cornerRadius:16];
    [bubble appendPath:arrow];
    [_fillColor setFill];
    [bubble fill];
}

- (void)traitCollectionDidChange:(UITraitCollection *)previousTraitCollection {
    [super traitCollectionDidChange:previousTraitCollection];
    [self setNeedsDisplay];
}

@end

@implementation JobsContactIndexView {
    NSArray<NSString *> *_keys;
    NSArray<UILabel *> *_labels;
    NSIndexSet *_available;
    UIColor *_availableColor;
    UIColor *_inactiveColor;
    UIColor *_fillColor;
    UIColor *_labelColor;
    void (^_selectionHandler)(NSInteger);
    void (^_tickHandler)(void);
    UISelectionFeedbackGenerator *_feedback;
    JobsContactIndexBubble *_bubble;
    UILabel *_indicator;
    MASConstraint *_bubblePosition;
    NSInteger _activeIndex;
    NSInteger _selectedIndex;
}

+ (NSArray<NSString *> *)standardKeys {
    NSMutableArray<NSString *> *keys = [NSMutableArray arrayWithCapacity:27];
    for (unichar character = 'A'; character <= 'Z'; character++) {
        [keys addObject:[NSString stringWithCharacters:&character length:1]];
    }
    [keys addObject:@"#"];
    return [keys copy];
}

+ (NSString *)sectionKeyForName:(NSString *)name {
    NSString *latin = [name stringByApplyingTransform:NSStringTransformToLatin reverse:NO] ?: name;
    NSLocale *locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    NSString *folded = [latin stringByFoldingWithOptions:NSDiacriticInsensitiveSearch | NSCaseInsensitiveSearch
                                                  locale:locale].uppercaseString;
    if (folded.length == 0) {
        return @"#";
    }
    unichar first = [folded characterAtIndex:0];
    return first >= 'A' && first <= 'Z' ? [folded substringToIndex:1] : @"#";
}

+ (NSString *)avatarTextForName:(NSString *)name {
    NSString *trimmed = [name stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (trimmed.length == 0) {
        return @"#";
    }
    NSString *initial = [trimmed substringWithRange:[trimmed rangeOfComposedCharacterSequenceAtIndex:0]];
    NSString *uppercase = initial.uppercaseString;
    if ([uppercase rangeOfComposedCharacterSequenceAtIndex:0].length == uppercase.length) {
        return uppercase;
    }
    return initial;
}

static const uint32_t JobsAvatarPalette[] = {
    0xA33549, 0xA45225, 0x8B6416, 0x397348, 0x216F6D,
    0x236B9B, 0x4859A4, 0x6A4B94, 0x8D4779, 0x546580,
};

+ (NSUInteger)avatarPaletteIndexForName:(NSString *)name {
    NSString *trimmed = [name stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    NSString *normalized = [[trimmed precomposedStringWithCompatibilityMapping]
        lowercaseStringWithLocale:[NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"]];
    if (normalized.length == 0) {
        return sizeof(JobsAvatarPalette) / sizeof(JobsAvatarPalette[0]) - 1;
    }
    NSData *data = [normalized dataUsingEncoding:NSUTF8StringEncoding];
    const uint8_t *bytes = data.bytes;
    uint32_t hash = 2166136261u;
    for (NSUInteger i = 0; i < data.length; i++) {
        hash = (hash ^ bytes[i]) * 16777619u;
    }
    return hash % (sizeof(JobsAvatarPalette) / sizeof(JobsAvatarPalette[0]));
}

+ (UIColor *)avatarBackgroundColorForName:(NSString *)name {
    uint32_t rgb = JobsAvatarPalette[[self avatarPaletteIndexForName:name]];
    return [UIColor colorWithRed:((rgb >> 16) & 0xff) / 255.0
                           green:((rgb >> 8) & 0xff) / 255.0
                            blue:(rgb & 0xff) / 255.0
                           alpha:1];
}


- (CGFloat)preferredHeight {
    return JobsIndexKeyHeight * _keys.count;
}

- (instancetype)initWithKeys:(NSArray<NSString *> *)keys
            selectionHandler:(void (^)(NSInteger))selectionHandler {
    self = [super initWithFrame:CGRectZero];
    if (!self) {
        return nil;
    }
    _keys = [keys copy];
    _selectionHandler = [selectionHandler copy];
    _available = [NSIndexSet indexSet];
    _activeIndex = NSNotFound;
    _selectedIndex = NSNotFound;
    _feedback = [[UISelectionFeedbackGenerator alloc] init];
    self.isAccessibilityElement = YES;
    self.accessibilityTraits = UIAccessibilityTraitAdjustable;
    self.opaque = NO;
    self.clipsToBounds = NO;

    UIStackView *stack = [[UIStackView alloc] initWithFrame:CGRectZero];
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    stack.axis = UILayoutConstraintAxisVertical;
    stack.distribution = UIStackViewDistributionFillEqually;
    stack.userInteractionEnabled = NO;
    NSMutableArray<UILabel *> *labels = [NSMutableArray arrayWithCapacity:keys.count];
    UIFont *keyFont = [UIFont systemFontOfSize:10 weight:UIFontWeightSemibold];
    for (NSString *key in _keys) {
        UILabel *label = [[UILabel alloc] initWithFrame:CGRectZero];
        label.text = key;
        label.font = [[UIFontMetrics metricsForTextStyle:UIFontTextStyleCaption2] scaledFontForFont:keyFont];
        label.adjustsFontForContentSizeCategory = YES;
        label.adjustsFontSizeToFitWidth = YES;
        label.minimumScaleFactor = 0.5;
        label.textAlignment = NSTextAlignmentCenter;
        [label setContentCompressionResistancePriority:UILayoutPriorityDefaultLow
                                               forAxis:UILayoutConstraintAxisVertical];
        label.layer.cornerRadius = 7;
        label.clipsToBounds = YES;
        [stack addArrangedSubview:label];
        [labels addObject:label];
    }
    _labels = [labels copy];
    [self addSubview:stack];

    _bubble = [[JobsContactIndexBubble alloc] initWithFrame:CGRectZero];
    _bubble.translatesAutoresizingMaskIntoConstraints = NO;
    _bubble.backgroundColor = UIColor.clearColor;
    _bubble.opaque = NO;
    _bubble.contentMode = UIViewContentModeRedraw;
    _bubble.userInteractionEnabled = NO;
    _bubble.hidden = YES;
    [self addSubview:_bubble];

    _indicator = [[UILabel alloc] initWithFrame:CGRectZero];
    _indicator.translatesAutoresizingMaskIntoConstraints = NO;
    _indicator.backgroundColor = UIColor.clearColor;
    _indicator.opaque = NO;
    _indicator.font = [UIFont preferredFontForTextStyle:UIFontTextStyleLargeTitle];
    _indicator.textAlignment = NSTextAlignmentCenter;
    _indicator.adjustsFontSizeToFitWidth = YES;
    [_bubble addSubview:_indicator];

    [stack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    [_bubble mas_makeConstraints:^(MASConstraintMaker *make) {
        make.trailing.equalTo(self.mas_leading).offset(-4);
        make.width.mas_equalTo(JobsIndexBubbleSide + JobsIndexArrowWidth);
        make.height.mas_equalTo(JobsIndexBubbleSide);
        self->_bubblePosition = make.centerY.equalTo(self.mas_top);
    }];
    [_indicator mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.leading.equalTo(self->_bubble);
        make.trailing.equalTo(self->_bubble).offset(-JobsIndexArrowWidth);
    }];
    [self applyAvailableColor:UIColor.systemBlueColor
                inactiveColor:UIColor.grayColor
                    fillColor:UIColor.systemBlueColor
                   labelColor:UIColor.whiteColor];
    return self;
}

- (void)applyAvailableColor:(UIColor *)availableColor
              inactiveColor:(UIColor *)inactiveColor
                  fillColor:(UIColor *)fillColor
                 labelColor:(UIColor *)labelColor {
    _availableColor = availableColor;
    _inactiveColor = inactiveColor;
    _fillColor = fillColor;
    _labelColor = labelColor;
    [_bubble applyFillColor:fillColor];
    _indicator.textColor = labelColor;
    [self updateLabels];
}

- (void)setTickHandler:(void (^)(void))tickHandler {
    _tickHandler = [tickHandler copy];
}

- (void)setIndicatorAccessibilityIdentifier:(NSString *)identifier {
    _indicator.accessibilityIdentifier = identifier;
}

- (void)updateAvailable:(NSIndexSet *)available {
    _available = [available copy];
    if (_selectedIndex != NSNotFound && ![_available containsIndex:_selectedIndex]) {
        [self showSelection:NSNotFound];
        return;
    }
    [self updateLabels];
}

- (void)showSelection:(NSInteger)index {
    NSInteger next = index >= 0 && index < (NSInteger)_keys.count && [_available containsIndex:index]
        ? index : NSNotFound;
    if (_selectedIndex == next) {
        return;
    }
    _selectedIndex = next;
    self.accessibilityValue = next == NSNotFound ? nil : _keys[next];
    [self updateLabels];
}

- (void)updateLabels {
    UIFontMetrics *metrics = [UIFontMetrics metricsForTextStyle:UIFontTextStyleCaption2];
    UIFont *keyFont = [UIFont systemFontOfSize:10 weight:UIFontWeightSemibold];
    UIFont *normalFont = [metrics scaledFontForFont:keyFont];
    UIFont *selectedFont = [metrics scaledFontForFont:[keyFont fontWithSize:keyFont.pointSize * 1.15]];
    for (NSUInteger index = 0; index < _labels.count; index++) {
        UILabel *label = _labels[index];
        BOOL selected = index == _selectedIndex;
        label.backgroundColor = selected ? _fillColor : UIColor.clearColor;
        label.font = selected ? selectedFont : normalFont;
        label.textColor = selected ? _labelColor : ([_available containsIndex:index] ? _availableColor : _inactiveColor);
    }
}

- (BOOL)beginTrackingWithTouch:(UITouch *)touch withEvent:(UIEvent *)event {
    [_feedback prepare];
    [self updateForPoint:[touch locationInView:self]];
    return YES;
}

- (BOOL)continueTrackingWithTouch:(UITouch *)touch withEvent:(UIEvent *)event {
    [self updateForPoint:[touch locationInView:self]];
    return YES;
}

- (void)endTrackingWithTouch:(UITouch *)touch withEvent:(UIEvent *)event {
    [self finishTracking];
}

- (void)cancelTrackingWithEvent:(UIEvent *)event {
    [self finishTracking];
}

- (void)updateForPoint:(CGPoint)point {
    if (self.bounds.size.height <= 0 || _keys.count == 0) {
        return;
    }
    CGFloat height = self.bounds.size.height / _keys.count;
    NSInteger index = MIN(MAX((NSInteger)floor(point.y / height), 0), (NSInteger)_keys.count - 1);
    if (index == _activeIndex) {
        return;
    }
    _activeIndex = index;
    _bubblePosition.offset((index + 0.5) * height);
    _indicator.text = _keys[index];
    _bubble.hidden = NO;
    [_feedback selectionChanged];
    [_feedback prepare];
    if (_tickHandler) {
        _tickHandler();
    }
    if ([_available containsIndex:index]) {
        [self showSelection:index];
        _selectionHandler(index);
    }
}

- (void)finishTracking {
    _activeIndex = NSNotFound;
    _bubble.hidden = YES;
}

- (void)accessibilityIncrement {
    NSUInteger index = _selectedIndex == NSNotFound ? _available.firstIndex
        : [_available indexGreaterThanIndex:_selectedIndex];
    [self selectFromAccessibility:index];
}

- (void)accessibilityDecrement {
    NSUInteger index = _selectedIndex == NSNotFound ? _available.lastIndex
        : [_available indexLessThanIndex:_selectedIndex];
    [self selectFromAccessibility:index];
}

- (void)selectFromAccessibility:(NSUInteger)index {
    if (index >= _keys.count) {
        return;
    }
    [self showSelection:index];
    _selectionHandler(index);
}

@end
