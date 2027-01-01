//
//  JobsOCMediaPicker.h
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaItem.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCMediaPicker : NSObject

- (void)presentFrom:(UIViewController *)presenter
           capacity:(NSUInteger)capacity
         completion:(void (^)(NSArray<JobsOCMediaItem *> *items, NSError * _Nullable error))completion;

@end

NS_ASSUME_NONNULL_END
