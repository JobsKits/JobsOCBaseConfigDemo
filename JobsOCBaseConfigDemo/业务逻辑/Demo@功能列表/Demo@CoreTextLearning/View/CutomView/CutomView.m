//
//  CutomView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "CutomView.h"

static CGFloat const JobsCoreTextPadding = 18;
static CGFloat const JobsCoreTextImageSide = 22;

static CGFloat JobsCoreTextAttachmentAscent(void *context) {
    return JobsCoreTextImageSide;
}

static CGFloat JobsCoreTextAttachmentDescent(void *context) {
    return 0;
}

static CGFloat JobsCoreTextAttachmentWidth(void *context) {
    return JobsCoreTextImageSide + 6;
}

@interface CutomView ()

Prop_assign() BOOL includesAttachment;
Prop_assign() BOOL narrowColumn;
Prop_assign() BOOL drawsBaselines;
Prop_assign() CGFloat measuredWidth;

@end

@implementation CutomView

-(void)showAttachment:(BOOL)includesAttachment
         narrowColumn:(BOOL)narrowColumn
            baselines:(BOOL)drawsBaselines {
    self.includesAttachment = includesAttachment;
    self.narrowColumn = narrowColumn;
    self.drawsBaselines = drawsBaselines;
    self.isAccessibilityElement = YES;
    self.accessibilityLabel = @"排版预览".jobsTr();
    self.accessibilityValue = self.exampleText.string;
    [self invalidateIntrinsicContentSize];
    [self setNeedsDisplay];
}

-(void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = CGRectGetWidth(self.bounds);
    if (width != self.measuredWidth) {
        self.measuredWidth = width;
        [self invalidateIntrinsicContentSize];
        [self setNeedsDisplay];
    }
}

-(CGFloat)columnWidth {
    CGFloat viewWidth = self.measuredWidth > 0 ? self.measuredWidth : 320;
    CGFloat contentWidth = MAX(1, viewWidth - JobsCoreTextPadding * 2);
    return self.narrowColumn ? contentWidth * 0.64 : contentWidth;
}

-(NSAttributedString *)exampleText {
    NSString *sample = self.includesAttachment
        ? @"图标与文字共享同一条基线。缩窄栏宽，留意 Core Text 如何让图片和文字一起换行。".jobsTr()
        : @"当绘制区域变窄，Core Text 会重新选择换行位置。同一段文字的字体不变，行数和基线却会随栏宽改变。".jobsTr();
    UIFont *font = [UIFontMetrics.defaultMetrics scaledFontForFont:[UIFont systemFontOfSize:17]];
    UIColor *foreground = JobsThemeCenter.shared.resolvedColorForKey(JobsThemeColorKeyTextPrimary);
    NSMutableParagraphStyle *paragraph = NSMutableParagraphStyle.new;
    paragraph.lineSpacing = 6;
    NSMutableAttributedString *text = [NSMutableAttributedString.alloc initWithString:sample
                                                                          attributes:@{
        NSFontAttributeName: font,
        NSParagraphStyleAttributeName: paragraph,
        (__bridge NSString *)kCTForegroundColorAttributeName: (__bridge id)foreground.CGColor
    }];
    if (self.includesAttachment) {
        CTRunDelegateCallbacks callbacks = {
            .version = kCTRunDelegateVersion1,
            .getAscent = JobsCoreTextAttachmentAscent,
            .getDescent = JobsCoreTextAttachmentDescent,
            .getWidth = JobsCoreTextAttachmentWidth
        };
        CTRunDelegateRef delegate = CTRunDelegateCreate(&callbacks, NULL);
        NSAttributedString *placeholder = [NSAttributedString.alloc initWithString:@"\uFFFC"
                                                                         attributes:@{
            (__bridge NSString *)kCTRunDelegateAttributeName: (__bridge id)delegate
        }];
        [text insertAttributedString:placeholder atIndex:0];
        CFRelease(delegate);
    }
    return text.copy;
}

-(CGSize)intrinsicContentSize {
    NSAttributedString *text = self.exampleText;
    CTFramesetterRef framesetter = CTFramesetterCreateWithAttributedString((__bridge CFAttributedStringRef)text);
    CGSize limit = CGSizeMake(self.columnWidth, CGFLOAT_MAX);
    CGSize content = CTFramesetterSuggestFrameSizeWithConstraints(framesetter, CFRangeMake(0, 0), NULL, limit, NULL);
    CFRelease(framesetter);
    return CGSizeMake(UIViewNoIntrinsicMetric, MAX(154, ceil(content.height) + JobsCoreTextPadding * 2 + 8));
}

-(void)drawRect:(CGRect)rect {
    [super drawRect:rect];
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGFloat height = CGRectGetHeight(self.bounds);
    if (!context || height <= JobsCoreTextPadding * 2) {
        return;
    }

    CGRect area = CGRectMake(JobsCoreTextPadding, JobsCoreTextPadding,
                             self.columnWidth, height - JobsCoreTextPadding * 2);
    NSAttributedString *text = self.exampleText;
    CTFramesetterRef framesetter = CTFramesetterCreateWithAttributedString((__bridge CFAttributedStringRef)text);
    CGPathRef shape = CGPathCreateWithRect(area, NULL);
    CTFrameRef frame = CTFramesetterCreateFrame(framesetter, CFRangeMake(0, 0), shape, NULL);
    CGPathRelease(shape);
    CFRelease(framesetter);
    if (!frame) {
        return;
    }

    BOOL dark = JobsThemeCenter.shared.isDarkMode;
    UIColor *accent = dark ? HEXCOLOR(0x77D8C4) : HEXCOLOR(0x0D6259);
    CGContextSaveGState(context);
    CGContextSetTextMatrix(context, CGAffineTransformIdentity);
    CGContextTranslateCTM(context, 0, height);
    CGContextScaleCTM(context, 1, -1);
    CGContextSetStrokeColorWithColor(context, [accent colorWithAlphaComponent:0.52].CGColor);
    CGContextSetLineWidth(context, 1.0 / MAX(1, self.contentScaleFactor));
    CGContextStrokeRect(context, CGRectInset(area, -4, -4));
    CGRect imageFrame = CGRectNull;
    NSArray *lines = (__bridge NSArray *)CTFrameGetLines(frame);
    for (NSUInteger index = 0; index < lines.count; index++) {
        CGPoint origin = CGPointZero;
        CTFrameGetLineOrigins(frame, CFRangeMake(index, 1), &origin);
        CGFloat baseline = origin.y + CGRectGetMinY(area);
        if (self.drawsBaselines) {
            CGFloat dash[] = {3, 3};
            CGContextSetLineDash(context, 0, dash, 2);
            CGContextMoveToPoint(context, CGRectGetMinX(area), baseline);
            CGContextAddLineToPoint(context, CGRectGetMaxX(area), baseline);
            CGContextStrokePath(context);
        }

        if (!self.includesAttachment || !CGRectIsNull(imageFrame)) {
            continue;
        }
        CTLineRef line = (__bridge CTLineRef)lines[index];
        for (id item in (__bridge NSArray *)CTLineGetGlyphRuns(line)) {
            CTRunRef run = (__bridge CTRunRef)item;
            CFDictionaryRef attributes = CTRunGetAttributes(run);
            if (!CFDictionaryContainsKey(attributes, kCTRunDelegateAttributeName)) {
                continue;
            }
            CGFloat offset = CTLineGetOffsetForStringIndex(line, CTRunGetStringRange(run).location, NULL);
            imageFrame = CGRectMake(origin.x + CGRectGetMinX(area) + offset,
                                    height - baseline - JobsCoreTextImageSide, JobsCoreTextImageSide, JobsCoreTextImageSide);
            break;
        }
    }
    CGContextSetLineDash(context, 0, NULL, 0);
    CTFrameDraw(frame, context);
    CGContextRestoreGState(context);
    CFRelease(frame);
    if (!CGRectIsNull(imageFrame)) {
        UIImage *image = [[UIImage systemImageNamed:@"photo.fill"] imageWithTintColor:accent
                                                                       renderingMode:UIImageRenderingModeAlwaysOriginal];
        [image drawInRect:imageFrame];
    }
}

@end
