//
//  JobsOCVoiceWaveformView.h
//  JobsOCVoicePlayback
//
//  Created by Jobs on 2026年11月27日，星期五.
//

#import <UIKit/UIKit.h>
#if __has_include(<JobsOCDefs/JobsOCDefs.h>)
#import <JobsOCDefs/JobsOCDefs.h>
#else
#import "JobsDefineProperty.h"
#endif
#if __has_include(<JobsMakes/JobsMakes.h>)
#import <JobsMakes/JobsMakes.h>
#else
#import "JobsMakes.h"
#endif

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, JobsOCVoiceSeekPhase) {
    JobsOCVoiceSeekPreview,
    JobsOCVoiceSeekCommit,
    JobsOCVoiceSeekCancel,
};

@interface JobsOCVoiceWaveformView : UIView <UIGestureRecognizerDelegate>

Prop_copy() NSArray<NSNumber *> *samples;
Prop_assign() CGFloat progress;
Prop_copy(nullable) void (^onSeek)(CGFloat fraction, JobsOCVoiceSeekPhase phase);

@end

NS_ASSUME_NONNULL_END
