//
//  JobsAsyncUIKitComponentDemoVC+UITableViewCell.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UITableViewCell.h"
#import "JobsAsyncUIKitComponentDemoVC+SampleTable.h"

@implementation JobsAsyncUIKitComponentDemoVC (UITableViewCell)

- (void)showTableViewCell {
    self.showsSampleCellDetails = YES;
    [self installSampleTableWithController:NO];
}

@end
