//
//  JobsOCVoiceWaveformView.m
//  JobsOCVoicePlayback
//
//  Created by Jobs on 2026年11月27日，星期五.
//

#import "JobsOCVoiceWaveformView.h"

@implementation JobsOCVoiceWaveformView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.opaque = NO;
        self.backgroundColor = UIColor.clearColor;
        self.isAccessibilityElement = YES;
        self.accessibilityTraits = UIAccessibilityTraitAdjustable;
        self.accessibilityLabel = NSLocalizedString(@"语音播放进度", nil);
        UIPanGestureRecognizer *drag = jobsMakePanGesture(^(__kindof UIPanGestureRecognizer *gesture) {
            gesture.delegate = self;
            [gesture addTarget:self action:@selector(scrub:)];
        });
        [self addGestureRecognizer:drag];
    }
    return self;
}

- (void)setSamples:(NSArray<NSNumber *> *)samples {
    _samples = [samples copy];
    [self setNeedsDisplay];
}

- (void)setProgress:(CGFloat)progress {
    _progress = MIN(1, MAX(0, progress));
    self.accessibilityValue = [NSString stringWithFormat:@"%.0f%%", _progress * 100];
    [self setNeedsDisplay];
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gesture {
    if (!self.onSeek || self.samples.count == 0) {
        return NO;
    }
    CGPoint speed = [(UIPanGestureRecognizer *)gesture velocityInView:self];
    return fabs(speed.x) > fabs(speed.y);
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gesture shouldBeRequiredToFailByGestureRecognizer:(UIGestureRecognizer *)other {
    return [other isKindOfClass:UIPanGestureRecognizer.class] && other.view != self;
}

- (void)scrub:(UIPanGestureRecognizer *)gesture {
    if (!self.onSeek || CGRectGetWidth(self.bounds) <= 0) {
        return;
    }
    CGFloat fraction = MIN(1, MAX(0, [gesture locationInView:self].x / CGRectGetWidth(self.bounds)));
    switch (gesture.state) {
        /// Preview the point without changing the scheduled sound.
        case UIGestureRecognizerStateBegan:
        /// Continue previewing as the finger moves.
        case UIGestureRecognizerStateChanged:
            self.onSeek(fraction, JobsOCVoiceSeekPreview);
            break;
        /// Apply the completed scrub at the exact fraction.
        case UIGestureRecognizerStateEnded:
            self.onSeek(fraction, JobsOCVoiceSeekCommit);
            break;
        /// Restore the previous progress when the gesture is interrupted.
        case UIGestureRecognizerStateCancelled:
        /// A failed drag also leaves playback unchanged.
        case UIGestureRecognizerStateFailed:
            self.onSeek(fraction, JobsOCVoiceSeekCancel);
            break;
        /// No active interaction yet.
        default:
            break;
    }
}

- (void)accessibilityIncrement {
    if (self.onSeek) {
        self.onSeek(MIN(1, self.progress + 0.1), JobsOCVoiceSeekCommit);
    }
}

- (void)accessibilityDecrement {
    if (self.onSeek) {
        self.onSeek(MAX(0, self.progress - 0.1), JobsOCVoiceSeekCommit);
    }
}

- (void)drawRect:(CGRect)rect {
    CGContextRef context = UIGraphicsGetCurrentContext();
    NSUInteger count = self.samples.count;
    if (!context || count == 0) {
        return;
    }
    CGFloat step = CGRectGetWidth(self.bounds) / count;
    CGFloat center = CGRectGetMidY(self.bounds);
    CGFloat width = MIN(3, step * 0.62);
    UIColor *pending = [self.tintColor colorWithAlphaComponent:0.38];
    CGContextSetLineWidth(context, width);
    CGContextSetLineCap(context, kCGLineCapRound);
    for (NSUInteger index = 0; index < count; index++) {
        CGFloat amplitude = MIN(1, MAX(0, self.samples[index].doubleValue));
        CGFloat height = 1 + amplitude * MAX(0, center - 2);
        CGFloat x = (index + 0.5) * step;
        UIColor *color = (index + 0.5) / count <= self.progress ? self.tintColor : pending;
        CGContextSetStrokeColorWithColor(context, color.CGColor);
        CGContextMoveToPoint(context, x, center - height);
        CGContextAddLineToPoint(context, x, center + height);
        CGContextStrokePath(context);
    }
}

@end
