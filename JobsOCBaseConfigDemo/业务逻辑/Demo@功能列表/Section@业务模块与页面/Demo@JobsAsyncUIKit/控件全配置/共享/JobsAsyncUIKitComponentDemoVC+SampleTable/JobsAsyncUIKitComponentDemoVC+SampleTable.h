//
//  JobsAsyncUIKitComponentDemoVC+SampleTable.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+SampleContext.h"

@interface JobsAsyncUIKitComponentDemoVC (SampleTable) <UITableViewDataSource, UITableViewDelegate>

- (UITableView *)installSampleTableWithController:(BOOL)includeController;

@end
