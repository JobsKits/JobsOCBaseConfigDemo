//
//  JobsAsyncUIKitComponentDemoVC+UIPasteControl.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UIPasteControl.h"

@implementation JobsAsyncUIKitComponentDemoVC (UIPasteControl)

- (void)showPasteControl {
    UITextField *field = [self exampleTextField];
    UIPasteControlConfiguration *configuration = [UIPasteControlConfiguration new];
    configuration.displayMode = UIPasteControlDisplayModeIconAndLabel;
    configuration.cornerStyle = UIButtonConfigurationCornerStyleCapsule;
    UIPasteControl *paste = [[UIPasteControl alloc] initWithConfiguration:configuration];
    paste.target = field;
    [self addSampleView:field height:48];
    [self addSampleView:paste height:48];
}

@end
