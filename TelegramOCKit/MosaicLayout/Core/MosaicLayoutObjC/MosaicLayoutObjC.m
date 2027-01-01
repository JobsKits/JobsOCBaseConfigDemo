//
//  MosaicLayoutObjC.m
//  MosaicLayoutObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//
//  Objective-C port of ChatMessageBubbleMosaicLayout.swift, Telegram-iOS contributors.
//  https://github.com/TelegramMessenger/Telegram-iOS/blob/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/MosaicLayout/Sources/ChatMessageBubbleMosaicLayout.swift
//  Modified 2027-01-01. Distributed under GPL v2, see COPYING.
//

#import "MosaicLayoutObjC.h"
#import <TargetConditionals.h>
#import <math.h>
#if TARGET_OS_IOS || TARGET_OS_MACCATALYST
#import <UIKit/UIKit.h>
#endif

// 保持分支比较前的运算顺序和 Swift 一致，避免乘加融合改变取整结果。
#pragma clang fp contract(off)

typedef struct {
    CGFloat aspectRatio;
    CGRect frame;
    TGMosaicItemPosition position;
} TGMosaicItemInfo;

typedef struct {
    NSInteger rows;
    NSInteger counts[4];
    CGFloat heights[4];
    CGFloat difference;
} TGMosaicLayoutAttempt;

static const TGMosaicItemPosition Top = TGMosaicItemPositionTop;
static const TGMosaicItemPosition Bottom = TGMosaicItemPositionBottom;
static const TGMosaicItemPosition Left = TGMosaicItemPositionLeft;
static const TGMosaicItemPosition Right = TGMosaicItemPositionRight;
static const CGFloat MinWidth = 68.0;
static const CGFloat MinHeight = 81.0;
enum { TGMosaicMaxItems = 12 };

@implementation TGMosaicLayoutItem

- (instancetype)initWithInfo:(TGMosaicItemInfo)info {
    self = [super init];
    if (self) {
        _frame = info.frame;
        _position = info.position;
    }

    return self;
}

- (BOOL)isWide {
    return (_position & Left) && (_position & Right) && (_position & (Top | Bottom));
}

@end

@implementation TGMosaicLayout

- (instancetype)initWithItems:(NSArray<TGMosaicLayoutItem *> *)items
                   dimensions:(CGSize)dimensions {
    self = [super init];
    if (self) {
        _items = items.copy;
        _dimensions = dimensions;
    }

    return self;
}

@end

NSValue *TGBoxMosaicSize(CGSize size) {
    return [NSValue value:&size withObjCType:@encode(CGSize)];
}

static CGFloat TGMinimum(CGFloat lhs, CGFloat rhs) {
    return rhs < lhs ? rhs : lhs;
}

static CGFloat TGMaximum(CGFloat lhs, CGFloat rhs) {
    return rhs >= lhs ? rhs : lhs;
}

static void TGPlace(TGMosaicItemInfo *item,
                    CGFloat x,
                    CGFloat y,
                    CGFloat width,
                    CGFloat height,
                    TGMosaicItemPosition position) {
    item->frame = CGRectMake(x, y, width, height);
    item->position = position;
}

static void TGLayoutPair(TGMosaicItemInfo *items,
                         CGSize size,
                         CGFloat gap,
                         CGFloat average,
                         const char *shapes) {
    const CGFloat a = items[0].aspectRatio;
    const CGFloat b = items[1].aspectRatio;
    const CGFloat width = size.width;
    const BOOL bothWide = shapes[0] == 'w' && shapes[1] == 'w';
    const BOOL bothSquare = shapes[0] == 'q' && shapes[1] == 'q';

    if (bothWide && average > 1.4 * (width / size.height) && b - a < 0.2) {
        CGFloat height = floor(TGMinimum(width / a, TGMinimum(width / b, (size.height - gap) / 2.0)));
        TGPlace(&items[0], 0, 0, width, height, Top | Left | Right);
        TGPlace(&items[1], 0, height + gap, width, height, Bottom | Left | Right);

        return;
    }

    CGFloat first = (width - gap) / 2.0;
    CGFloat second = first;
    CGFloat height;
    if (bothWide || bothSquare) {
        height = floor(TGMinimum(first / a, TGMinimum(first / b, size.height)));
    } else {
        second = floor(TGMinimum(first, round((width - gap) / a / (1.0 / a + 1.0 / b))));
        first = width - second - gap;
        height = floor(TGMinimum(size.height, round(TGMinimum(first / a, second / b))));
    }

    TGPlace(&items[0], 0, 0, first, height, Top | Left | Bottom);
    TGPlace(&items[1], first + gap, 0, second, height, Top | Right | Bottom);
}

static void TGLayoutTriple(TGMosaicItemInfo *items,
                           CGSize size,
                           CGFloat gap,
                           BOOL fillWidth,
                           CGFloat scale,
                           BOOL narrowFirst) {
    const CGFloat a = items[0].aspectRatio;
    const CGFloat b = items[1].aspectRatio;
    const CGFloat c = items[2].aspectRatio;
    const CGFloat width = size.width;
    const CGFloat height = size.height;

    if (narrowFirst) {
        CGFloat third = TGMinimum((height - gap) * 0.5, round(b * (width - gap) / (c + b)));
        CGFloat second = height - third - gap;
        CGFloat right = TGMaximum(MinWidth, TGMinimum((width - gap) * 0.5,
                                                       round(TGMinimum(third * c, second * b))));
        if (fillWidth) {
            right = floor(width / 2.0 * scale) / scale;
        }
        CGFloat left = round(TGMinimum(height * a, width - gap - right));
        if (fillWidth) {
            left = width - gap - right;
        }

        TGPlace(&items[0], 0, 0, left, height, Top | Left | Bottom);
        TGPlace(&items[1], left + gap, 0, right, second, Right | Top);
        TGPlace(&items[2], left + gap, second + gap, right, third, Right | Bottom);
    } else {
        CGFloat first = floor(TGMinimum(width / a, (height - gap) * 0.66));
        CGFloat half = (width - gap) / 2.0;
        CGFloat second = TGMinimum(height - first - gap, round(TGMinimum(half / b, half / c)));

        TGPlace(&items[0], 0, 0, width, first, Top | Left | Right);
        TGPlace(&items[1], 0, first + gap, half, second, Left | Bottom);
        TGPlace(&items[2], half + gap, first + gap, half, second, Right | Bottom);
    }
}

static void TGLayoutQuad(TGMosaicItemInfo *items, CGSize size, CGFloat gap, BOOL wideFirst) {
    const CGFloat a = items[0].aspectRatio;
    const CGFloat b = items[1].aspectRatio;
    const CGFloat c = items[2].aspectRatio;
    const CGFloat d = items[3].aspectRatio;
    const CGFloat width = size.width;
    const CGFloat height = size.height;

    if (wideFirst) {
        CGFloat topHeight = round(TGMinimum(width / a, (height - gap) * 0.66));
        CGFloat available = width - 2.0 * gap;
        CGFloat rowHeight = round(available / (b + c + d));
        CGFloat first = TGMaximum(MinWidth, TGMinimum(available * 0.4, rowHeight * b));
        CGFloat third = TGMaximum(TGMaximum(MinWidth, available * 0.33), rowHeight * d);
        CGFloat second = width - first - third - 2.0 * gap;
        rowHeight = TGMaximum(MinHeight, TGMinimum(height - topHeight - gap, rowHeight));

        TGPlace(&items[0], 0, 0, width, topHeight, Top | Left | Right);
        TGPlace(&items[1], 0, topHeight + gap, first, rowHeight, Left | Bottom);
        TGPlace(&items[2], first + gap, topHeight + gap, second, rowHeight, Bottom);
        TGPlace(&items[3], first + second + 2.0 * gap, topHeight + gap, third, rowHeight, Right | Bottom);
    } else {
        CGFloat left = round(TGMinimum(height * a, (width - gap) * 0.6));
        CGFloat right = round((height - 2.0 * gap) / (1.0 / b + 1.0 / c + 1.0 / d));
        CGFloat first = floor(right / b);
        CGFloat second = floor(right / c);
        CGFloat third = height - first - second - 2.0 * gap;
        right = TGMaximum(MinWidth, TGMinimum(width - left - gap, right));

        TGPlace(&items[0], 0, 0, left, height, Top | Left | Bottom);
        TGPlace(&items[1], left + gap, 0, right, first, Right | Top);
        TGPlace(&items[2], left + gap, first + gap, right, second, Right);
        TGPlace(&items[3], left + gap, first + second + 2.0 * gap, right, third, Right | Bottom);
    }
}

static void TGConsiderRows(TGMosaicLayoutAttempt *best,
                           const CGFloat *ratios,
                           CGFloat width,
                           CGFloat gap,
                           NSInteger rows,
                           const NSInteger *counts) {
    TGMosaicLayoutAttempt candidate = { .rows = rows };
    CGFloat total = gap * (rows - 1);
    CGFloat minimum = CGFLOAT_MAX;
    BOOL descending = NO;
    NSInteger index = 0;
    for (NSInteger row = 0; row < rows; row++) {
        NSInteger count = counts[row];
        CGFloat sum = 0;
        for (NSInteger col = 0; col < count; col++) {
            sum += ratios[index++];
        }

        candidate.counts[row] = count;
        candidate.heights[row] = (width - (count - 1) * gap) / sum;
        total += floor(candidate.heights[row]);
        // 上游比较的是每一行结束时的累计高度，保留相同的惩罚条件。
        minimum = TGMinimum(minimum, total);
        if (row > 0 && counts[row - 1] > count) {
            descending = YES;
        }
    }

    candidate.difference = fabs(total - floor(width / 3.0 * 4.0));
    if (descending) {
        candidate.difference *= 1.5;
    }
    if (minimum < MinWidth) {
        candidate.difference *= 1.5;
    }
    if (!best->rows || candidate.difference < best->difference) {
        *best = candidate;
    }
}

static void TGLayoutRows(TGMosaicItemInfo *items,
                         NSInteger count,
                         CGFloat width,
                         CGFloat gap,
                         CGFloat average) {
    CGFloat ratios[TGMosaicMaxItems] = { 0 };
    for (NSInteger i = 0; i < count; i++) {
        CGFloat raw = items[i].aspectRatio;
        CGFloat cropped = average > 1.1 ? TGMaximum(1, raw) : TGMinimum(1, raw);
        ratios[i] = TGMaximum(0.66667, TGMinimum(1.7, cropped));
    }

    // 先枚举两行，再三行、四行。相同误差下保留先遇到的方案。
    TGMosaicLayoutAttempt best = { 0 };
    for (NSInteger a = 1; a < count && a <= 3; a++) {
        NSInteger b = count - a;
        if (b <= 3) {
            TGConsiderRows(&best, ratios, width, gap, 2, (NSInteger[]){a, b});
        }
    }

    NSInteger middleLimit = average < 0.85 ? 4 : 3;
    for (NSInteger a = 1; a < count - 1 && a <= 3; a++) {
        for (NSInteger b = 1; b < count - a && b <= middleLimit; b++) {
            NSInteger c = count - a - b;
            if (c <= 3) {
                TGConsiderRows(&best, ratios, width, gap, 3, (NSInteger[]){a, b, c});
            }
        }
    }

    for (NSInteger a = 1; a < count - 2 && a <= 3; a++) {
        for (NSInteger b = 1; b < count - a && b <= 3; b++) {
            for (NSInteger c = 1; c < count - a - b && c <= 3; c++) {
                NSInteger d = count - a - b - c;
                if (d <= 3) {
                    TGConsiderRows(&best, ratios, width, gap, 4, (NSInteger[]){a, b, c, d});
                }
            }
        }
    }

    CGFloat y = 0;
    CGFloat widest = 0;
    NSInteger index = 0;
    for (NSInteger row = 0; row < best.rows; row++) {
        CGFloat x = 0;
        CGFloat lineHeight = ceil(best.heights[row]);
        NSInteger columns = best.counts[row];
        TGMosaicItemPosition edges = 0;
        if (row == 0) {
            edges |= Top;
        }
        if (row == best.rows - 1) {
            edges |= Bottom;
        }

        for (NSInteger col = 0; col < columns; col++) {
            TGMosaicItemPosition position = edges;
            if (col == 0) {
                position |= Left;
            }
            if (col == columns - 1) {
                position |= Right;
            }
            // 中间行一律使用 inside，连首尾项也不保留左右位。
            if (!edges) {
                position = TGMosaicItemPositionInside;
            }
            CGFloat cellWidth = ceil(ratios[index] * lineHeight);
            TGPlace(&items[index++], x, y, cellWidth, lineHeight, position);
            x += cellWidth + gap;
        }
        widest = TGMaximum(widest, CGRectGetMaxX(items[index - 1].frame));
        y += lineHeight + gap;
    }

    // 行宽向上取整后可能差几个像素。只补齐每行最右边的单元。
    index = 0;
    for (NSInteger row = 0; row < best.rows; row++) {
        index += best.counts[row];
        CGRect *last = &items[index - 1].frame;
        last->size.width = TGMaximum(CGRectGetWidth(*last), widest - CGRectGetMinX(*last));
    }
}

static CGFloat TGDefaultMosaicScale(void) {
#if TARGET_OS_IOS || TARGET_OS_MACCATALYST
    static CGFloat cached;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        cached = UIScreen.mainScreen.scale;
    });

    return cached;
#else
    return 2.0;
#endif
}

static TGMosaicLayout *TGCalculateLayout(
    CGSize maxSize,
    NSArray<NSValue *> *itemSizes,
    CGFloat spacing,
    BOOL fillWidth,
    CGFloat scale
) {
    const NSUInteger count = itemSizes.count;
    NSMutableArray<TGMosaicLayoutItem *> *output = [NSMutableArray arrayWithCapacity:count];

    // 四行各最多三张。更多图片时原算法没有候选，返回等量零矩形。
    if (count > TGMosaicMaxItems) {
        TGMosaicItemInfo empty = { 0 };
        for (NSUInteger index = 0; index < count; index++) {
            [output addObject:[[TGMosaicLayoutItem alloc] initWithInfo:empty]];
        }

        return [[TGMosaicLayout alloc] initWithItems:output dimensions:CGSizeZero];
    }

    TGMosaicItemInfo items[TGMosaicMaxItems] = { 0 };
    char shapes[TGMosaicMaxItems] = { 0 };
    // 这里按原实现从 1 开始累加，并非通常的宽高比算术平均。
    CGFloat average = 1;
    BOOL forceCalculation = NO;
    for (NSUInteger index = 0; index < count; index++) {
        CGSize size = CGSizeZero;
        [itemSizes[index] getValue:&size size:sizeof(size)];
        CGFloat ratio = size.height == 0 ? 1 : size.width / size.height;
        items[index].aspectRatio = ratio;
        shapes[index] = ratio > 1.2 ? 'w' : (ratio < 0.8 ? 'n' : 'q');
        forceCalculation |= ratio > 2.0;
        average += ratio;
    }
    if (count) {
        average /= count;
    }

    if (count == 1) {
        CGFloat ratio = items[0].aspectRatio;
        CGFloat height = ratio > 0 && isfinite(ratio)
            ? floor(TGMinimum(maxSize.width / ratio, maxSize.height))
            : maxSize.height;
        TGPlace(items, 0, 0, maxSize.width, height, Top | Left | Right | Bottom);
    } else if (count >= 2 && (forceCalculation || count >= 5)) {
        TGLayoutRows(items, (NSInteger)count, maxSize.width, spacing, average);
    } else if (count == 2) {
        TGLayoutPair(items, maxSize, spacing, average, shapes);
    } else if (count == 3) {
        if (shapes[0] == 'n' && fillWidth && scale == 0) {
            scale = TGDefaultMosaicScale();
        }
        TGLayoutTriple(items, maxSize, spacing, fillWidth, scale, shapes[0] == 'n');
    } else if (count == 4) {
        TGLayoutQuad(items, maxSize, spacing, shapes[0] == 'w');
    }

    CGSize dimensions = CGSizeZero;
    for (NSUInteger index = 0; index < count; index++) {
        CGRect frame = items[index].frame;
        dimensions.width = TGMaximum(dimensions.width, round(CGRectGetMaxX(frame)));
        dimensions.height = TGMaximum(dimensions.height, round(CGRectGetMaxY(frame)));
        [output addObject:[[TGMosaicLayoutItem alloc] initWithInfo:items[index]]];
    }

    return [[TGMosaicLayout alloc] initWithItems:output dimensions:dimensions];
}

TGMosaicLayout *TGChatMessageBubbleMosaicLayout(
    CGSize maxSize,
    NSArray<NSValue *> *itemSizes,
    CGFloat spacing,
    BOOL fillWidth
) {
    return TGCalculateLayout(maxSize, itemSizes, spacing, fillWidth, 0);
}

TGMosaicLayout *TGChatMessageBubbleMosaicLayoutAtScale(
    CGSize maxSize,
    NSArray<NSValue *> *itemSizes,
    CGFloat spacing,
    BOOL fillWidth,
    CGFloat screenScale
) {
    NSCParameterAssert(isfinite(screenScale) && screenScale > 0);

    return TGCalculateLayout(maxSize, itemSizes, spacing, fillWidth, screenScale);
}
