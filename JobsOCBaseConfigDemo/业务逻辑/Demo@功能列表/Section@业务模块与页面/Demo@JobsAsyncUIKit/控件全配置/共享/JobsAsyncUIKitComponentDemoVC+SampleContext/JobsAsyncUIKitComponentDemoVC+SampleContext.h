//
//  JobsAsyncUIKitComponentDemoVC+SampleContext.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@interface JobsAsyncUIKitComponentDemoVC ()

Prop_copy() NSString *componentName;
Prop_strong() UIStackView *sampleStack;
Prop_strong() UILabel *sampleStatus;
Prop_copy() NSArray<UIViewController *> *samplePages;
Prop_assign() NSUInteger refreshCount;
Prop_assign() NSInteger sampleRowCount;
Prop_assign() BOOL showsSampleCellDetails;
Prop_assign() BOOL showsSampleTableHeader;
Prop_assign() BOOL usesSampleListCell;
Prop_assign() BOOL showsSampleCollectionHeader;

- (void)addSampleView:(UIView *)view height:(CGFloat)height;
- (UIButton *)sampleButton:(NSString *)title action:(dispatch_block_t)action;
- (UILabel *)sampleLabel:(NSString *)text;
- (void)showUnsupportedSample;
- (UIViewController *)sampleChild:(NSString *)title symbol:(NSString *)symbol;
- (void)embedController:(UIViewController *)child height:(CGFloat)height;
- (UITextField *)exampleTextField;

@end
