//
//  JobsOCVoicePlaybackBar.h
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
#import <Masonry/Masonry.h>
#if __has_include(<JobsBaseUI/JobsBaseUI.h>)
#import <JobsBaseUI/JobsBaseUI.h>
#else
#import "JobsBaseUI.h"
#endif
#if __has_include(<JobsMakes/JobsMakes.h>)
#import <JobsMakes/JobsMakes.h>
#else
#import "JobsMakes.h"
#endif

NS_ASSUME_NONNULL_BEGIN

/// Main-thread controls for a host-owned local file. Audio session activation is serialized off-main.
@interface JobsOCVoicePlaybackBar : UIView

Prop_assign(readonly, getter=isPlaying) BOOL playing;
Prop_assign(readonly, getter=isRecording) BOOL recording;
Prop_assign(readonly) NSTimeInterval duration;
Prop_assign(readonly) NSTimeInterval position;
Prop_assign(readonly) float playbackRate;
Prop_copy(readonly) NSArray<NSNumber *> *samples;
Prop_copy(nullable) void (^onUpdate)(JobsOCVoicePlaybackBar *bar);
Prop_copy(nullable) void (^onClose)(void);
Prop_copy(nullable) void (^onError)(NSError *error);
Prop_copy(nullable) void (^onRecordingChange)(void);

- (BOOL)playLocalAudio:(NSURL *)url title:(NSString *)title error:(NSError **)error;
- (BOOL)playLocalAudio:(NSURL *)url title:(NSString *)title startingAt:(NSTimeInterval)position error:(NSError **)error;
- (void)togglePlayback;
- (void)cycleRate;
- (void)seekToPosition:(NSTimeInterval)position;
- (void)startRecordingToURL:(NSURL *)url completion:(void (^)(NSError * _Nullable error))completion;
- (nullable NSURL *)finishRecordingPreservingFile:(BOOL)preserve;
- (void)useRate:(float)rate;
- (void)stop;
+ (NSArray<NSNumber *> *)samplesForLocalAudio:(NSURL *)url;

@end

NS_ASSUME_NONNULL_END
