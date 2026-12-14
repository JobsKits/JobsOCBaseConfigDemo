//
//  JobsAsyncUIKitSystemComponentSamples+UIDocumentPickerViewController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UIDocumentPickerViewController.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UIDocumentPickerViewController)

- (void)openDocumentPicker {
    UIDocumentPickerViewController *picker = [JobsAsyncUIKitControls documentPickerForTypes:@[UTTypeItem] asCopy:YES];
    picker.allowsMultipleSelection = NO;
    picker.delegate = self;
    [self.controller presentViewController:picker animated:YES completion:nil];
}

- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls {
    NSURL *url = urls.firstObject;
    if (url) {
        [self showOutput:[@"已选择：" stringByAppendingString:url.lastPathComponent]];
    }
}

@end
