//
//  JobsFrameNode.m
//  JobsFrameKitObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "JobsFrameNode.h"

@interface JobsFrameLayout (Construction)

- (instancetype)initWithFrame:(CGRect)frame
                     children:(NSArray<JobsFrameLayout *> *)children
                       target:(nullable id)target;

@end

typedef NS_ENUM(NSUInteger, JobsFrameKind) {
    JobsFrameKindLeaf,
    JobsFrameKindRow,
    JobsFrameKindColumn,
    JobsFrameKindOverlay,
};

typedef struct {
    CGFloat main;
    CGFloat cross;
    CGFloat weight;
    BOOL fixed;
} JobsFrameSlot;

typedef struct {
    CGFloat main;
    CGFloat cross;
    CGFloat gap;
} JobsFrameLine;

// 留出足够的运算空间，避免 CGFLOAT_MAX 在求和、对齐像素时溢出。
static const CGFloat JobsFrameLimit = 0x1p40;

static CGFloat JobsLength(CGFloat value) {
    if (isnan(value) || value <= 0) {
        return 0;
    };return MIN(value, JobsFrameLimit);
}

static CGFloat JobsCoordinate(CGFloat value) {
    if (!isfinite(value)) {
        return 0;
    };return MAX(-JobsFrameLimit, MIN(value, JobsFrameLimit));
}

static CGSize JobsSize(CGSize size) {
    return CGSizeMake(JobsLength(size.width), JobsLength(size.height));
}

static CGRect JobsInset(CGRect box, JobsFrameInsets padding, BOOL rtl) {
    CGFloat leading = MIN(JobsLength(padding.leading), box.size.width);
    CGFloat trailing = MIN(JobsLength(padding.trailing), box.size.width - leading);
    CGFloat top = MIN(JobsLength(padding.top), box.size.height);
    CGFloat bottom = MIN(JobsLength(padding.bottom), box.size.height - top);
    return CGRectMake(box.origin.x + (rtl ? trailing : leading),
                      box.origin.y + top,
                      MAX(0, box.size.width - leading - trailing),
                      MAX(0, box.size.height - top - bottom));
}

static CGFloat JobsPixel(CGFloat position, CGFloat scale) {
    // 分配权重时浮点运算可能把同一个半像素边界分别落在舍入点两侧。
    CGFloat value = position * scale;
    CGFloat tolerance = MIN(0.000001, 32 * CGFLOAT_EPSILON * MAX(1, fabs(value)));
    return round(value + copysign(tolerance, value)) / scale;
}

static CGRect JobsSnap(CGRect frame, CGFloat scale) {
    if (!isfinite(scale) || scale <= 0) {
        return frame;
    }
    scale = MIN(MAX(1, scale), 4096);
    // 对齐共享边界，避免逐项四舍五入宽度导致末项出现缝隙。
    CGFloat x = JobsPixel(CGRectGetMinX(frame), scale);
    CGFloat y = JobsPixel(CGRectGetMinY(frame), scale);
    CGFloat right = JobsPixel(CGRectGetMaxX(frame), scale);
    CGFloat bottom = JobsPixel(CGRectGetMaxY(frame), scale);
    return CGRectMake(x, y, MAX(0, right - x), MAX(0, bottom - y));
}

static CGFloat JobsMain(CGSize size, BOOL row) {
    return row ? size.width : size.height;
}

static CGFloat JobsCross(CGSize size, BOOL row) {
    return row ? size.height : size.width;
}

static CGSize JobsAxes(CGFloat main, CGFloat cross, BOOL row) {
    return row ? CGSizeMake(main, cross) : CGSizeMake(cross, main);
}

static CGFloat JobsStart(JobsFrameJustify justify, CGFloat extra) {
    if (justify == JobsFrameJustifyCenter) {
        return extra * 0.5;
    };return justify == JobsFrameJustifyEnd ? extra : 0;
}

static CGFloat JobsCrossStart(JobsFrameAlign align, CGFloat extra) {
    if (align == JobsFrameAlignCenter) {
        return extra * 0.5;
    };return align == JobsFrameAlignEnd ? extra : 0;
}

static CGRect JobsChildBox(CGRect area, CGFloat x, CGFloat y, CGSize size, BOOL rtl) {
    x = MIN(MAX(0, x), area.size.width);
    y = MIN(MAX(0, y), area.size.height);
    size.width = MIN(size.width, area.size.width - x);
    size.height = MIN(size.height, area.size.height - y);
    CGFloat left = rtl ? area.size.width - x - size.width : x;
    return CGRectMake(area.origin.x + left, area.origin.y + y, size.width, size.height);
}

@implementation JobsFrameNode {
    JobsFrameKind _kind;
    JobsFrameMeasure _measure;
#if __has_include(<UIKit/UIKit.h>)
    __weak UIView *_target;
#endif
}

- (instancetype)initWithKind:(JobsFrameKind)kind children:(NSArray<JobsFrameNode *> *)children {
    if (self = [super init]) {
        _kind = kind;
        _children = children.copy;
        _width = -1;
        _height = -1;
    };return self;
}

+ (instancetype)row:(NSArray<JobsFrameNode *> *)children {
    return [[self alloc] initWithKind:JobsFrameKindRow children:children];
}

+ (instancetype)column:(NSArray<JobsFrameNode *> *)children {
    return [[self alloc] initWithKind:JobsFrameKindColumn children:children];
}

+ (instancetype)overlay:(NSArray<JobsFrameNode *> *)children {
    return [[self alloc] initWithKind:JobsFrameKindOverlay children:children];
}

+ (instancetype)spacer:(CGFloat)weight {
    JobsFrameNode *node = [[self alloc] initWithKind:JobsFrameKindLeaf children:@[]];
    node.weight = weight;
    return node;
}

+ (instancetype)measured:(JobsFrameMeasure)measure {
    JobsFrameNode *node = [[self alloc] initWithKind:JobsFrameKindLeaf children:@[]];
    node->_measure = [measure copy];
    return node;
}

#if __has_include(<UIKit/UIKit.h>)

+ (instancetype)leaf:(UIView *)view {
    JobsFrameNode *node = [[self alloc] initWithKind:JobsFrameKindLeaf children:@[]];
    node->_target = view;
    return node;
}

+ (instancetype)leaf:(UIView *)view measure:(JobsFrameMeasure)measure {
    JobsFrameNode *node = [self measured:measure];
    node->_target = view;
    return node;
}

#endif

- (id)copyWithZone:(NSZone *)zone {
    JobsFrameNode *node = [[[self class] allocWithZone:zone] initWithKind:_kind children:_children];
    node->_measure = _measure;
#if __has_include(<UIKit/UIKit.h>)
    node->_target = _target;
#endif
    node->_padding = _padding;
    node->_spacing = _spacing;
    node->_width = _width;
    node->_height = _height;
    node->_weight = _weight;
    node->_justify = _justify;
    node->_align = _align;
    return node;
}

#pragma mark - 连续配置

- (JobsFramePaddingBlock _Nonnull)byPadding {
    return ^JobsFrameNode *(JobsFrameInsets value) {
        self.padding = value;
        return self;
    };
}

- (JobsFrameScalarBlock _Nonnull)bySpacing {
    return ^JobsFrameNode *(CGFloat value) {
        self.spacing = value;
        return self;
    };
}

- (JobsFrameScalarBlock _Nonnull)byWidth {
    return ^JobsFrameNode *(CGFloat value) {
        self.width = value;
        return self;
    };
}

- (JobsFrameScalarBlock _Nonnull)byHeight {
    return ^JobsFrameNode *(CGFloat value) {
        self.height = value;
        return self;
    };
}

- (JobsFrameScalarBlock _Nonnull)byWeight {
    return ^JobsFrameNode *(CGFloat value) {
        self.weight = value;
        return self;
    };
}

- (JobsFrameJustifyBlock _Nonnull)byJustify {
    return ^JobsFrameNode *(JobsFrameJustify value) {
        self.justify = value;
        return self;
    };
}

- (JobsFrameAlignBlock _Nonnull)byAlign {
    return ^JobsFrameNode *(JobsFrameAlign value) {
        self.align = value;
        return self;
    };
}

#pragma mark - 测量与主轴分配

- (CGSize)limitedSize:(CGSize)available {
    CGSize size = JobsSize(available);
    if (_width != -1) {
        size.width = MIN(size.width, JobsLength(_width));
    }
    if (_height != -1) {
        size.height = MIN(size.height, JobsLength(_height));
    };return size;
}

- (CGSize)contentSizeIn:(CGSize)available {
    if (_measure) {
        return JobsSize(_measure(available));
    }
#if __has_include(<UIKit/UIKit.h>)
    UIView *view = _target;
    if (view) {
        NSAssert(NSThread.isMainThread, @"请在主线程测量视图");
        return JobsSize([view sizeThatFits:available]);
    }
#endif
    return CGSizeZero;
}

// 横排分配前只求自然宽度，避免在每次压缩时递归重算整个子树的高度。
- (CGFloat)preferredWidthIn:(CGSize)available {
    if (_width != -1) {
        return [self limitedSize:available].width;
    }
    if (_kind == JobsFrameKindLeaf) {
        return [self measureIn:available].width;
    }
    CGSize limit = [self limitedSize:available];
    CGSize inner = JobsInset((CGRect){CGPointZero, limit}, _padding, NO).size;
    CGFloat width = 0;
    if (_kind == JobsFrameKindRow && _children.count > 1) {
        width = JobsLength(_spacing) * (_children.count - 1);
    }
    for (JobsFrameNode *child in _children) {
        CGFloat preferred = [child preferredWidthIn:inner];
        width = _kind == JobsFrameKindRow ? width + preferred : MAX(width, preferred);
    };return MIN(width, inner.width) + (limit.width - inner.width);
}

- (JobsFrameLine)calculateLine:(JobsFrameSlot *)slots
                     available:(CGSize)available
                      allocate:(BOOL)allocate {
    BOOL row = _kind == JobsFrameKindRow;
    NSUInteger count = _children.count;
    CGFloat limit = JobsMain(available, row);
    CGFloat gap = count > 1 ? MIN(JobsLength(_spacing), limit / (count - 1)) : 0;
    CGFloat gaps = count > 1 ? gap * (count - 1) : 0;
    CGFloat budget = MAX(0, limit - gaps);
    CGFloat fixed = 0;
    CGFloat natural = 0;
    CGFloat weights = 0;
    CGFloat weightedWidth = 0;
    for (NSUInteger index = 0; index < count; index++) {
        JobsFrameNode *child = _children[index];
        JobsFrameSlot *slot = &slots[index];
        slot->fixed = (row ? child.width : child.height) != -1;
        slot->weight = (row || allocate) && !slot->fixed ? JobsLength(child.weight) : 0;
        if (slot->weight > 0) {
            weights += slot->weight;
            if (!allocate) {
                weightedWidth += [child preferredWidthIn:available];
            }
            continue;
        }
        if (row && child->_kind != JobsFrameKindLeaf) {
            slot->main = [child preferredWidthIn:available];
        } else {
            CGSize preferred = [child measureIn:available];
            slot->main = JobsMain(preferred, row);
            slot->cross = JobsCross(preferred, row);
        }
        if (slot->fixed) {
            fixed += slot->main;
        } else {
            natural += slot->main;
        }
    }
    // 先缩自适应项，再按比例缩固定项。所有项使用同一份剩余量，顺序不影响份额。
    CGFloat fixedRatio = fixed > budget ? budget / fixed : 1;
    CGFloat room = MAX(0, budget - fixed);
    CGFloat naturalRatio = natural > room ? room / natural : 1;
    CGFloat flexible = MAX(0, room - natural);
    if (row && !allocate) {
        flexible = MIN(flexible, weightedWidth);
    }
    JobsFrameLine line = {gaps, 0, gap};
    for (NSUInteger index = 0; index < count; index++) {
        JobsFrameNode *child = _children[index];
        JobsFrameSlot *slot = &slots[index];
        CGFloat original = slot->main;
        if (slot->weight > 0) {
            slot->main = (slot->weight / weights) * flexible;
        } else {
            slot->main *= slot->fixed ? fixedRatio : naturalRatio;
        }
        // 宽度改变后多行文字的高度可能变化，不能沿用首次测量值。
        if (slot->weight > 0 || (row && (slot->main < original || child->_kind != JobsFrameKindLeaf))) {
            CGSize proposed = JobsAxes(slot->main, JobsCross(available, row), row);
            slot->cross = JobsCross([child measureIn:proposed], row);
        }
        line.main += slot->main;
        line.cross = MAX(line.cross, slot->cross);
    };return line;
}

- (CGSize)measureIn:(CGSize)available {
    CGSize limit = [self limitedSize:available];
    if (_width != -1 && _height != -1) {
        return limit;
    }
    CGSize inner = JobsInset((CGRect){CGPointZero, limit}, _padding, NO).size;
    CGSize content = CGSizeZero;
    if (_kind == JobsFrameKindLeaf) {
        content = [self contentSizeIn:inner];
    } else if (_kind == JobsFrameKindOverlay) {
        for (JobsFrameNode *child in _children) {
            CGSize preferred = [child measureIn:inner];
            content.width = MAX(content.width, preferred.width);
            content.height = MAX(content.height, preferred.height);
        }
    } else {
        BOOL row = _kind == JobsFrameKindRow;
        BOOL bounded = (row ? _width : _height) != -1;
        __attribute__((objc_precise_lifetime)) NSMutableData *storage =
            [NSMutableData dataWithLength:_children.count * sizeof(JobsFrameSlot)];
        JobsFrameLine line = [self calculateLine:storage.mutableBytes available:inner allocate:bounded];
        content = JobsAxes(line.main, line.cross, row);
    }
    CGFloat width = MIN(content.width, inner.width) + (limit.width - inner.width);
    CGFloat height = MIN(content.height, inner.height) + (limit.height - inner.height);
    return CGSizeMake(_width == -1 ? MIN(width, limit.width) : limit.width,
                      _height == -1 ? MIN(height, limit.height) : limit.height);
}

#pragma mark - 排版与提交

- (CGRect)overlayBoxFor:(JobsFrameNode *)child area:(CGRect)area rtl:(BOOL)rtl {
    CGSize size = [child measureIn:area.size];
    if (_align == JobsFrameAlignStretch) {
        if (child.width == -1) {
            size.width = area.size.width;
        }
        if (child.height == -1) {
            size.height = area.size.height;
        }
    }
    CGFloat x = JobsStart(_justify, area.size.width - size.width);
    CGFloat y = JobsCrossStart(_align, area.size.height - size.height);
    return JobsChildBox(area, x, y, size, rtl);
}

- (void)arrangeChildren:(NSMutableArray<JobsFrameLayout *> *)layouts
                   area:(CGRect)area
                  scale:(CGFloat)scale
                    rtl:(BOOL)rtl {
    BOOL row = _kind == JobsFrameKindRow;
    NSUInteger count = _children.count;
    __attribute__((objc_precise_lifetime)) NSMutableData *storage =
        [NSMutableData dataWithLength:count * sizeof(JobsFrameSlot)];
    JobsFrameSlot *slots = storage.mutableBytes;
    JobsFrameLine line = [self calculateLine:slots available:area.size allocate:YES];
    CGFloat extra = MAX(0, JobsMain(area.size, row) - line.main);
    CGFloat start = JobsStart(_justify, extra);
    CGFloat gap = line.gap;
    if (_justify == JobsFrameJustifySpaceBetween && count > 1) {
        gap += extra / (count - 1);
    }
    CGFloat cross = JobsCross(area.size, row);
    for (NSUInteger index = 0; index < count; index++) {
        JobsFrameNode *child = _children[index];
        JobsFrameSlot slot = slots[index];
        if (_align == JobsFrameAlignStretch && (row ? child.height : child.width) == -1) {
            slot.cross = cross;
        }
        CGFloat offset = JobsCrossStart(_align, MAX(0, cross - slot.cross));
        CGRect box = JobsChildBox(area, row ? start : offset, row ? offset : start,
                                  JobsAxes(slot.main, slot.cross, row), rtl);
        [layouts addObject:[child arrangeInBox:box scale:scale rtl:rtl]];
        start += slot.main + gap;
    }
}

- (JobsFrameLayout *)arrangeInBox:(CGRect)box scale:(CGFloat)scale rtl:(BOOL)rtl {
    CGRect area = JobsInset(box, _padding, rtl);
    if (_kind == JobsFrameKindLeaf) {
        id target = nil;
#if __has_include(<UIKit/UIKit.h>)
        target = _target;
#endif
        return [[JobsFrameLayout alloc] initWithFrame:JobsSnap(area, scale)
                                             children:@[]
                                               target:target];
    }
    NSMutableArray<JobsFrameLayout *> *layouts = [NSMutableArray arrayWithCapacity:_children.count];
    if (_kind == JobsFrameKindOverlay) {
        for (JobsFrameNode *child in _children) {
            CGRect childBox = [self overlayBoxFor:child area:area rtl:rtl];
            [layouts addObject:[child arrangeInBox:childBox scale:scale rtl:rtl]];
        }
    } else if (_children.count) {
        [self arrangeChildren:layouts area:area scale:scale rtl:rtl];
    };return [[JobsFrameLayout alloc] initWithFrame:JobsSnap(box, scale)
                                           children:layouts
                                             target:nil];
}

- (JobsFrameLayout *)layoutInBounds:(CGRect)bounds
                             scale:(CGFloat)scale
                       rightToLeft:(BOOL)rightToLeft {
    bounds.origin.x = JobsCoordinate(bounds.origin.x);
    bounds.origin.y = JobsCoordinate(bounds.origin.y);
    bounds.size = JobsSize(bounds.size);
    CGRect box = JobsChildBox(bounds, 0, 0, [self limitedSize:bounds.size], rightToLeft);
    return [self arrangeInBox:box scale:scale rtl:rightToLeft];
}

#if __has_include(<UIKit/UIKit.h>)

- (JobsFrameLayout *)updateInView:(UIView *)host
                         safeArea:(BOOL)safeArea
                         duration:(NSTimeInterval)duration {
    NSAssert(NSThread.isMainThread, @"请在主线程读取宿主环境");
    CGRect bounds = host.bounds;
    if (safeArea) {
        UIEdgeInsets insets = host.safeAreaInsets;
        JobsFrameInsets physical = {insets.top, insets.left, insets.bottom, insets.right};
        bounds = JobsInset(bounds, physical, NO);
    }
    CGFloat scale = host.traitCollection.displayScale;
    if (scale <= 0) {
        scale = host.window.screen.scale;
    }
    BOOL rtl = host.effectiveUserInterfaceLayoutDirection == UIUserInterfaceLayoutDirectionRightToLeft;
    JobsFrameLayout *layout = [self layoutInBounds:bounds scale:scale rightToLeft:rtl];
    [layout applyWithDuration:duration];
    return layout;
}

#endif

@end
