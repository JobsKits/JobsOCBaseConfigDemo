//
//  JobsAsyncUIKitComponentDemoVC+UIPageControl.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIPageControl.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIPageControl)

- (void)showPageControl {
    UIPageControl *page = [UIPageControl new];
    page.numberOfPages = 5;
    page.currentPage = 1;
    page.currentPageIndicatorTintColor = UIColor.systemBlueColor;
    page.pageIndicatorTintColor = JobsTertiaryLabelColor;
    page.allowsContinuousInteraction = YES;
    [page setIndicatorImage:[UIImage systemImageNamed:@"star.fill"] forPage:1];
    self.sampleStatus.byText(@"Page 2 / 5");
    [page addTarget:self action:@selector(pageChanged:) forControlEvents:UIControlEventValueChanged];
    [self addSampleView:page height:52];
}

- (void)pageChanged:(UIPageControl *)page {
    self.sampleStatus.byText([NSString stringWithFormat:@"Page %ld / %ld", (long)page.currentPage + 1, (long)page.numberOfPages]);
}

@end
