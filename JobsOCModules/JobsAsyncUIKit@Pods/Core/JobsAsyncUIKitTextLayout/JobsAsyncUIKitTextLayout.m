//
//  JobsAsyncUIKitTextLayout.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitTextLayout.h"

NSAttributedStringKey const JobsAsyncUIKitTextLinkAttributeName = @"JobsAsyncUIKitTextLink";

static const CGFloat JobsAsyncUIKitMaximumTextHeight = 65536;

@interface JobsAsyncUIKitTextLayout ()
@property (nonatomic, readwrite) CGSize size;
@property (nonatomic, readwrite) NSUInteger lineCount;
@property (nonatomic, copy) NSArray<NSDictionary<NSString *, id> *> *links;
@end

@implementation JobsAsyncUIKitTextLayout

- (id)linkAtPoint:(CGPoint)point {
    for (NSDictionary<NSString *, id> *link in self.links) {
        CGRect bounds = CGRectZero;
        [link[@"bounds"] getValue:&bounds size:sizeof(bounds)];
        if (CGRectContainsPoint(bounds, point)) {
            return link[@"value"];
        }
    }
    return nil;
}

- (NSArray<id> *)linkValues {
    NSMutableOrderedSet *values = [[NSMutableOrderedSet alloc] init];
    for (NSDictionary<NSString *, id> *link in self.links) {
        [values addObject:link[@"value"]];
    }
    return values.array;
}

+ (JobsAsyncUIKitRenderOutput *)renderText:(NSAttributedString *)text
                                     size:(CGSize)size
                                    scale:(CGFloat)scale
                                lineLimit:(NSUInteger)lineLimit
                             truncatesTail:(BOOL)truncatesTail
                                 alignment:(CTTextAlignment)alignment
                                    insets:(CGRect)insets
                               isCancelled:(JobsAsyncUIKitCancellationCheck)isCancelled {
    if (isCancelled()) {
        return nil;
    }

    CGContextRef context = JobsAsyncUIKitCreateBitmapContext(size, scale);
    if (!context) {
        return nil;
    }

    JobsAsyncUIKitTextLayout *layout = [self layoutText:text
                                                   size:size
                                              lineLimit:lineLimit
                                           truncatesTail:truncatesTail
                                               alignment:alignment
                                                  insets:insets
                                                 context:context
                                             isCancelled:isCancelled];
    CGImageRef image = layout && !isCancelled() ? CGBitmapContextCreateImage(context) : NULL;
    CGContextRelease(context);
    JobsAsyncUIKitRenderOutput *output = image ? [[JobsAsyncUIKitRenderOutput alloc] initWithImage:image metadata:layout] : nil;
    if (image) {
        CGImageRelease(image);
    }
    return output;
}

+ (JobsAsyncUIKitTextLayout *)measureText:(NSAttributedString *)text
                                   width:(CGFloat)width
                               lineLimit:(NSUInteger)lineLimit
                            truncatesTail:(BOOL)truncatesTail
                                alignment:(CTTextAlignment)alignment
                                   insets:(CGRect)insets
                              isCancelled:(JobsAsyncUIKitCancellationCheck)isCancelled {
    return [self layoutText:text
                       size:CGSizeMake(width, JobsAsyncUIKitMaximumTextHeight)
                  lineLimit:lineLimit
               truncatesTail:truncatesTail
                   alignment:alignment
                      insets:insets
                     context:NULL
                 isCancelled:isCancelled];
}

+ (JobsAsyncUIKitTextLayout *)layoutText:(NSAttributedString *)text
                                   size:(CGSize)size
                              lineLimit:(NSUInteger)lineLimit
                           truncatesTail:(BOOL)truncatesTail
                               alignment:(CTTextAlignment)alignment
                                  insets:(CGRect)insets
                                 context:(CGContextRef)context
                             isCancelled:(JobsAsyncUIKitCancellationCheck)isCancelled {
    CGFloat availableWidth = size.width - insets.origin.x - insets.size.width;
    CGFloat availableHeight = size.height - insets.origin.y - insets.size.height;
    if (!isfinite(availableWidth) || !isfinite(availableHeight)
        || availableWidth <= 0 || availableHeight <= 0 || isCancelled()) {
        return nil;
    }

    JobsAsyncUIKitTextLayout *layout = [[JobsAsyncUIKitTextLayout alloc] init];
    layout.links = @[];
    if (text.length == 0) {
        layout.size = CGSizeMake(ceil(insets.origin.x + insets.size.width), ceil(insets.origin.y + insets.size.height));
        return layout;
    }

    CGRect textBounds = CGRectMake(insets.origin.x, insets.size.height, availableWidth, availableHeight);
    CTFramesetterRef framesetter = CTFramesetterCreateWithAttributedString((__bridge CFAttributedStringRef)text);
    CGPathRef path = CGPathCreateWithRect(textBounds, NULL);
    CTFrameRef frame = CTFramesetterCreateFrame(framesetter, CFRangeMake(0, 0), path, NULL);
    CGPathRelease(path);
    CFRelease(framesetter);

    CFArrayRef lines = CTFrameGetLines(frame);
    NSUInteger count = (NSUInteger)CFArrayGetCount(lines);
    NSUInteger lineCount = lineLimit ? MIN(count, lineLimit) : count;
    if (lineCount == 0 || isCancelled()) {
        CFRelease(frame);
        return isCancelled() ? nil : layout;
    }

    NSMutableArray<NSDictionary<NSString *, id> *> *links = [[NSMutableArray alloc] init];
    CGFloat maxLineWidth = 0;
    CGFloat textBottom = insets.origin.y;
    if (context) {
        CGContextSaveGState(context);
        CGContextClipToRect(context, textBounds);
        CGContextSetTextMatrix(context, CGAffineTransformIdentity);
    }
    for (NSUInteger index = 0; index < lineCount && !isCancelled(); index++) {
        CGPoint origin = CGPointZero;
        CTFrameGetLineOrigins(frame, CFRangeMake((CFIndex)index, 1), &origin);
        origin.x += textBounds.origin.x;
        origin.y += textBounds.origin.y;

        CTLineRef baseLine = CFArrayGetValueAtIndex(lines, (CFIndex)index);
        CFRange range = CTLineGetStringRange(baseLine);
        CTLineRef shortenedLine = NULL;
        if (truncatesTail && index + 1 == lineCount && (NSUInteger)(range.location + range.length) < text.length) {
            shortenedLine = [self newTruncatedLineForText:text range:range width:availableWidth];
        }
        CTLineRef line = shortenedLine ?: baseLine;
        if (shortenedLine) {
            CGFloat flush = alignment == kCTTextAlignmentRight ? 1 : (alignment == kCTTextAlignmentCenter ? 0.5 : 0);
            if (alignment == kCTTextAlignmentNatural) {
                CFArrayRef runs = CTLineGetGlyphRuns(baseLine);
                if (CFArrayGetCount(runs) > 0) {
                    CTRunRef firstRun = CFArrayGetValueAtIndex(runs, 0);
                    flush = (CTRunGetStatus(firstRun) & kCTRunStatusRightToLeft) ? 1 : 0;
                }
            }
            origin.x = CGRectGetMinX(textBounds) + CTLineGetPenOffsetForFlush(line, flush, availableWidth);
        }

        CGFloat ascent = 0;
        CGFloat descent = 0;
        CGFloat lineWidth = CTLineGetTypographicBounds(line, &ascent, &descent, NULL);
        maxLineWidth = MAX(maxLineWidth, MIN(availableWidth, lineWidth));
        textBottom = MAX(textBottom, size.height - origin.y + descent);
        if (context) {
            CGContextSetTextPosition(context, origin.x, origin.y);
            CTLineDraw(line, context);
        }

        [self appendLinksInLine:line origin:origin size:size textBounds:textBounds toLinks:links];
        if (shortenedLine) {
            CFRelease(shortenedLine);
        }
    }
    if (context) {
        CGContextRestoreGState(context);
    }
    CFRelease(frame);
    if (isCancelled()) {
        return nil;
    }

    layout.lineCount = lineCount;
    layout.size = CGSizeMake(ceil(maxLineWidth + insets.origin.x + insets.size.width),
                             ceil(textBottom + insets.size.height));
    layout.links = links;
    return layout;
}

+ (CTLineRef)newTruncatedLineForText:(NSAttributedString *)text
                              range:(CFRange)range
                              width:(CGFloat)width CF_RETURNS_RETAINED {
    if (range.location < 0 || range.length <= 0 || (NSUInteger)range.location >= text.length) {
        return NULL;
    }

    NSRange itemRange = NSMakeRange((NSUInteger)range.location, (NSUInteger)range.length);
    while (itemRange.length > 0) {
        NSUInteger lastIndex = NSMaxRange(itemRange) - 1;
        NSRange composed = [text.string rangeOfComposedCharacterSequenceAtIndex:lastIndex];
        NSString *last = [text.string substringWithRange:composed];
        if ([last rangeOfCharacterFromSet:NSCharacterSet.whitespaceAndNewlineCharacterSet.invertedSet].location != NSNotFound
            || composed.location < itemRange.location) {
            break;
        }
        itemRange.length = composed.location - itemRange.location;
    }

    NSMutableAttributedString *candidate = [[text attributedSubstringFromRange:itemRange] mutableCopy];
    NSUInteger tokenIndex = itemRange.length ? NSMaxRange(itemRange) - 1 : itemRange.location;
    NSMutableDictionary *attributes = [[text attributesAtIndex:tokenIndex effectiveRange:NULL] mutableCopy];
    [attributes removeObjectForKey:JobsAsyncUIKitTextLinkAttributeName];
    NSAttributedString *token = [[NSAttributedString alloc] initWithString:@"…" attributes:attributes];

    [candidate appendAttributedString:token];
    CTLineRef line = CTLineCreateWithAttributedString((__bridge CFAttributedStringRef)candidate);
    if (CTLineGetTypographicBounds(line, NULL, NULL, NULL) <= width) {
        return line;
    }

    CTLineRef truncationToken = CTLineCreateWithAttributedString((__bridge CFAttributedStringRef)token);
    CTLineRef truncated = CTLineCreateTruncatedLine(line, width, kCTLineTruncationEnd, truncationToken);
    CFRelease(line);
    if (truncated) {
        CFRelease(truncationToken);
        return truncated;
    }
    return truncationToken;
}

+ (void)appendLinksInLine:(CTLineRef)line
                  origin:(CGPoint)origin
                    size:(CGSize)size
              textBounds:(CGRect)textBounds
                 toLinks:(NSMutableArray<NSDictionary<NSString *, id> *> *)links {
    CFArrayRef runs = CTLineGetGlyphRuns(line);
    CFIndex runCount = CFArrayGetCount(runs);
    CGRect logicalClip = CGRectMake(textBounds.origin.x,
                                    size.height - CGRectGetMaxY(textBounds),
                                    textBounds.size.width, textBounds.size.height);

    for (CFIndex index = 0; index < runCount; index++) {
        CTRunRef run = CFArrayGetValueAtIndex(runs, index);
        CFDictionaryRef attributes = CTRunGetAttributes(run);
        id link = (__bridge id)CFDictionaryGetValue(attributes, (__bridge CFStringRef)JobsAsyncUIKitTextLinkAttributeName);
        if (!link || CTRunGetGlyphCount(run) == 0) {
            continue;
        }

        CGPoint glyphOrigin = CGPointZero;
        CTRunGetPositions(run, CFRangeMake(0, 1), &glyphOrigin);
        CGFloat ascent = 0;
        CGFloat descent = 0;
        CGFloat width = CTRunGetTypographicBounds(run, CFRangeMake(0, 0), &ascent, &descent, NULL);
        CGRect rect = CGRectMake(origin.x + glyphOrigin.x,
                                 size.height - origin.y - ascent, width, ascent + descent);
        CGRect clipped = CGRectIntersection(rect, logicalClip);
        if (!CGRectIsEmpty(clipped) && !CGRectIsNull(clipped)) {
            NSValue *bounds = [NSValue valueWithBytes:&clipped objCType:@encode(CGRect)];
            [links addObject:@{@"bounds": bounds, @"value": link}];
        }
    }
}

@end
