//
//  JobsAsyncUIKitComponentDemoVC+UITableViewHeaderFooterView.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UITableViewHeaderFooterView.h"
#import "JobsAsyncUIKitComponentDemoVC+SampleTable.h"

@implementation JobsAsyncUIKitComponentDemoVC (UITableViewHeaderFooterView)

- (void)showTableHeaderFooter {
    self.showsSampleTableHeader = YES;
    [self installSampleTableWithController:NO];
}

@end
