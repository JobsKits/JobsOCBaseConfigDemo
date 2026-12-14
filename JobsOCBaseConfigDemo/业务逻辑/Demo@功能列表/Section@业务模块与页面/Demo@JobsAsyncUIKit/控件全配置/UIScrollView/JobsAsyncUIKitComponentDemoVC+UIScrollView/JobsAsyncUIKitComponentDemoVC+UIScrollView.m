//
//  JobsAsyncUIKitComponentDemoVC+UIScrollView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIScrollView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIScrollView)

- (void)showScrollView {
    UIScrollView *scroll = JobsAsyncUIKitControls.scrollView;
    scroll
        .byAlwaysBounceVertical(YES)
        .byShowsVerticalScrollIndicator(YES)
        .byBgColor(JobsSecondarySystemGroupedBackgroundColor);
    scroll.minimumZoomScale = 1;
    scroll.maximumZoomScale = 1;
    scroll.accessibilityIdentifier = @"jobs.asyncUIKit.controls.scroll.sample";
    UIStackView *rows = jobsMakeStackView(^(__kindof UIStackView *stack) {
        stack.byAxis(UILayoutConstraintAxisVertical).bySpacing(18);
        stack.layoutMarginsRelativeArrangement = YES;
        stack.layoutMargins = UIEdgeInsetsMake(16, 16, 16, 16);
    });
    for (NSUInteger row = 1; row <= 12; row++) {
        [rows addArrangedSubview:[self sampleLabel:[NSString stringWithFormat:@"Scroll %02lu", (unsigned long)row]]];
    }
    rows.addOn(scroll).byAdd(^(MASConstraintMaker *make) {
        make.edges.equalTo(scroll);
        make.width.equalTo(scroll);
    });
    [self addSampleView:scroll height:260];
}

@end
