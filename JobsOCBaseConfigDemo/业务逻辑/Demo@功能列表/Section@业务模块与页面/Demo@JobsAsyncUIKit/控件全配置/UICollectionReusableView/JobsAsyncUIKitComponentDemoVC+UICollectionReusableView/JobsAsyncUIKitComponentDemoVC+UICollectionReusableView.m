//
//  JobsAsyncUIKitComponentDemoVC+UICollectionReusableView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UICollectionReusableView.h"
#import "JobsAsyncUIKitComponentDemoVC+SampleCollection.h"

@implementation JobsAsyncUIKitComponentDemoVC (UICollectionReusableView)

- (void)showCollectionReusableView {
    self.showsSampleCollectionHeader = YES;
    [self installSampleCollectionWithController:NO];
}

@end
