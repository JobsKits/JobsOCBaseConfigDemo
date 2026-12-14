//
//  JobsAsyncUIKitComponentDemoVC+UICollectionViewListCell.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UICollectionViewListCell.h"
#import "JobsAsyncUIKitComponentDemoVC+SampleCollection.h"

@implementation JobsAsyncUIKitComponentDemoVC (UICollectionViewListCell)

- (void)showCollectionViewListCell {
    self.usesSampleListCell = YES;
    [self installSampleCollectionWithController:NO];
}

@end
