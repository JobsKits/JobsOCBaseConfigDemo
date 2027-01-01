//
//  JobsOCAsyncMediaGridView.m
//  JobsAsyncMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCAsyncMediaGridView.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsOCAsyncMediaGridView

- (UIView *)makeStaticThumbnailView {
    JobsAsyncUIKitImageView *view = [[JobsAsyncUIKitImageView alloc] initWithFrame:CGRectZero];
    view.placeholderColor = UIColor.secondarySystemBackgroundColor;
    view.contentMode = UIViewContentModeScaleAspectFill;
    view.clipsToBounds = YES;
    return view;
}

- (void)configureStaticThumbnail:(UIView *)view withItem:(JobsOCMediaItem *)item {
    JobsAsyncUIKitImageView *asyncView = (JobsAsyncUIKitImageView *)view;
    if (item.data) {
        asyncView.imageData = item.data;
    } else {
        asyncView.imageURL = item.URL;
    }
}

@end
