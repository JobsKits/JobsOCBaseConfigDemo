//
//  JobsAsyncUIKitComponentDemoVC+SampleCollection.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+SampleContext.h"

@interface JobsAsyncUIKitComponentDemoVC (SampleCollection) <UICollectionViewDataSource, UICollectionViewDelegate>

- (void)installSampleCollectionWithController:(BOOL)includeController;

@end
