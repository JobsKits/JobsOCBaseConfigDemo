//
//  JobsOCAsyncMediaGridDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCAsyncMediaGridDemoVC.h"

#if __has_include(<JobsAsyncMediaGrid/JobsAsyncMediaGrid.h>)
#import <JobsAsyncMediaGrid/JobsAsyncMediaGrid.h>
#else
#import "JobsAsyncMediaGrid.h"
#endif

@implementation JobsOCAsyncMediaGridDemoVC

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"JobsAsyncUIKit 九宫格";
    };
}

- (JobsOCMediaGridView *)makeMediaGrid {
    return [[JobsOCAsyncMediaGridView alloc] initWithFrame:CGRectZero];
}

@end
