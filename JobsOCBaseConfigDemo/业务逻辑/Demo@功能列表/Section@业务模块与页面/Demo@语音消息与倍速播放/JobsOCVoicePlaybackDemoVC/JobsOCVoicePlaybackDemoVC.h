//
//  JobsOCVoicePlaybackDemoVC.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

#import "JobsSwiftParityDemoBaseVC.h"

#if __has_include(<JobsOCVoicePlayback/JobsOCVoicePlayback.h>)
#import <JobsOCVoicePlayback/JobsOCVoicePlayback.h>
#else
#import "JobsOCVoicePlaybackBar.h"
#import "JobsOCVoiceWaveformView.h"
#endif

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCVoicePlaybackDemoVC : JobsSwiftParityDemoBaseVC
@end

NS_ASSUME_NONNULL_END
