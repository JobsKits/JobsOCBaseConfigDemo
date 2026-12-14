//
//  JobsAsyncUIKitComponentDemoVC+UIListContentView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIListContentView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIListContentView)

- (void)showListContentView {
    UIListContentConfiguration *configuration = [UIListContentConfiguration subtitleCellConfiguration];
    configuration.text = @"UIListContentView";
    configuration.secondaryText = @"UIListContentConfiguration";
    configuration.image = [UIImage systemImageNamed:@"list.bullet.rectangle"];
    configuration.imageProperties.tintColor = JobsSystemIndigoColor;
    configuration.textProperties.numberOfLines = 0;
    configuration.secondaryTextProperties.numberOfLines = 0;
    configuration.secondaryTextProperties.color = [JobsLabelColor colorWithAlphaComponent:0.68];
    configuration.secondaryTextProperties.lineBreakMode = NSLineBreakByCharWrapping;
    configuration.textToSecondaryTextVerticalPadding = 3;
    configuration.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(12, 14, 12, 14);
    UIListContentView *content = [[UIListContentView alloc] initWithConfiguration:configuration];
    content
        .byBgColor(JobsSecondarySystemGroupedBackgroundColor)
        .byCornerRadius(12);
    [self addSampleView:content height:0];
}

@end
