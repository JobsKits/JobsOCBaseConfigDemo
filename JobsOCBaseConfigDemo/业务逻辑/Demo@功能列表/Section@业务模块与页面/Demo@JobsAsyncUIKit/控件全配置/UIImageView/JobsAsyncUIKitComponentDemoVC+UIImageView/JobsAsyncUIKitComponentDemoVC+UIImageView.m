//
//  JobsAsyncUIKitComponentDemoVC+UIImageView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIImageView.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIImageView)

- (void)showImageView {
    NSURL *asset = [NSBundle.mainBundle URLForResource:@"JobsAsyncUIKitMoment02" withExtension:@"jpg"];
    UIImage *image = asset ? [UIImage imageWithContentsOfFile:asset.path] : [UIImage systemImageNamed:@"photo"];
    UIImageView *nativeImage = JobsAsyncUIKitControls.imageView;
    nativeImage.byImage(image).byContentMode(UIViewContentModeScaleAspectFit);
    nativeImage.accessibilityLabel = @"UIImageView";
    nativeImage.isAccessibilityElement = YES;
    [self addSampleView:nativeImage height:150];

    JobsAsyncUIKitImageView *asyncImage = [JobsAsyncUIKitImageView new];
    asyncImage.imageURL = asset;
    asyncImage.placeholderImage = [UIImage systemImageNamed:@"photo"];
    asyncImage.placeholderColor = JobsSecondarySystemGroupedBackgroundColor;
    asyncImage.allowsUpscaling = NO;
    [self addSampleView:asyncImage height:150];
}

@end
