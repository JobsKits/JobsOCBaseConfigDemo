//
//  JobsOCVoicePlaybackBar.m
//  JobsOCVoicePlayback
//
//  Created by Jobs on 2026年11月27日，星期五.
//

#import "JobsOCVoicePlaybackBar.h"

#import <AVFoundation/AVFoundation.h>

static NSString *const JobsOCVoiceError = @"JobsOCVoicePlayback";

static dispatch_queue_t JobsOCVoiceAudioQueue(void) {
    static dispatch_queue_t queue;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        queue = dispatch_queue_create("jobs.voice.audio", DISPATCH_QUEUE_SERIAL);
    });
    return queue;
}

// Audio session ownership is accessed only on the serial queue.
static NSUUID *JobsOCVoiceSessionOwner;

static NSError *JobsOCVoiceFailure(NSInteger code, NSString *message) {
    return [NSError errorWithDomain:JobsOCVoiceError code:code userInfo:@{NSLocalizedDescriptionKey: message}];
}

static BOOL JobsOCVoiceActivate(NSUUID *owner, AVAudioSessionCategory category, AVAudioSessionMode mode,
                               AVAudioSessionCategoryOptions options, NSError **error) {
    AVAudioSession *session = AVAudioSession.sharedInstance;
    if (![session setCategory:category mode:mode options:options error:error] || ![session setActive:YES error:error]) {
        return NO;
    }
    JobsOCVoiceSessionOwner = owner;
    return YES;
}

static void JobsOCVoiceRelease(NSUUID *owner, AVAudioEngine *engine) {
    if (!owner && !engine) {
        return;
    }
    dispatch_async(JobsOCVoiceAudioQueue(), ^{
        [engine stop];
        if (owner && [JobsOCVoiceSessionOwner isEqual:owner]) {
            JobsOCVoiceSessionOwner = nil;
            [AVAudioSession.sharedInstance setActive:NO
                                        withOptions:AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation error:NULL];
        }
    });
}

@interface JobsOCVoicePlaybackBar ()

Prop_strong() AVAudioEngine *engine;
Prop_strong() AVAudioPlayerNode *player;
Prop_strong() AVAudioUnitTimePitch *pitch;
Prop_strong() NSTimer *updateTimer;
Prop_assign(readwrite) NSTimeInterval duration;
Prop_assign(readwrite) NSTimeInterval position;
Prop_assign(readwrite) float playbackRate;
Prop_copy(readwrite) NSArray<NSNumber *> *samples;
Prop_assign() NSUInteger playbackID;
Prop_strong(nullable) NSUUID *playbackOwner;
Prop_strong(nullable) AVAudioFile *audioFile;
Prop_assign() NSTimeInterval segmentStart;
Prop_assign() BOOL playWhenReady;
Prop_strong(nullable) NSUUID *recordOwner;
Prop_strong(nullable) NSURL *recordURL;
Prop_strong(nullable) AVAudioRecorder *recorder;
Prop_strong() UIButton *toggleButton;
Prop_strong() UIButton *rateButton;
Prop_strong() UILabel *titleLabel;
Prop_strong() UILabel *timeLabel;
Prop_strong() UIProgressView *progressView;

@end

@implementation JobsOCVoicePlaybackBar

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (!self) {
        return nil;
    }
    _playbackRate = 1;
    _samples = @[];
    [self buildControls];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(stopForLifecycle:)
                                               name:UIApplicationWillResignActiveNotification object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(stopForLifecycle:)
                                               name:UIApplicationDidEnterBackgroundNotification object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(stopForLifecycle:)
                                               name:AVAudioSessionInterruptionNotification object:nil];
    self.hidden = YES;
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    return [self initWithFrame:CGRectZero];
}

- (void)dealloc {
    [NSNotificationCenter.defaultCenter removeObserver:self];
    [self.updateTimer invalidate];
    [self.recorder stop];
    if (self.recordURL) {
        [NSFileManager.defaultManager removeItemAtURL:self.recordURL error:NULL];
    }
    JobsOCVoiceRelease(self.recordOwner, nil);
    JobsOCVoiceRelease(self.playbackOwner, self.engine);
}

- (BOOL)isPlaying {
    return self.player ? self.player.isPlaying : self.playWhenReady;
}

- (void)buildControls {
    self.backgroundColor = UIColor.secondarySystemGroupedBackgroundColor;
    self.layer.cornerRadius = 14;
    self.toggleButton = jobsMakeBaseButton(^(__kindof UIButton *button) {
        button.accessibilityIdentifier = @"jobs.voice.toggle";
        [button addTarget:self action:@selector(togglePlayback) forControlEvents:UIControlEventTouchUpInside];
    });
    self.rateButton = jobsMakeBaseButton(^(__kindof UIButton *button) {
        button.accessibilityIdentifier = @"jobs.voice.rate";
        [button addTarget:self action:@selector(cycleRate) forControlEvents:UIControlEventTouchUpInside];
    });
    UIButton *close = jobsMakeBaseButton(^(__kindof UIButton *button) {
        button.accessibilityIdentifier = @"jobs.voice.close";
        button.accessibilityLabel = NSLocalizedString(@"关闭", nil);
        UIButtonConfiguration *configuration = UIButtonConfiguration.plainButtonConfiguration;
        configuration.image = [UIImage systemImageNamed:@"xmark"];
        button.configuration = configuration;
        [button addTarget:self action:@selector(closePlayback) forControlEvents:UIControlEventTouchUpInside];
    });
    self.titleLabel = jobsMakeLabel(^(__kindof UILabel *label) {
        label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleSubheadline];
        label.textColor = UIColor.labelColor;
        label.adjustsFontForContentSizeCategory = YES;
    });
    self.timeLabel = jobsMakeLabel(^(__kindof UILabel *label) {
        label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleCaption1];
        label.textColor = UIColor.secondaryLabelColor;
        label.accessibilityIdentifier = @"jobs.voice.progress";
    });
    UIStackView *labels = jobsMakeStackView(^(__kindof UIStackView *stack) {
        stack.axis = UILayoutConstraintAxisVertical;
        stack.spacing = 2;
        [stack addArrangedSubview:self.titleLabel];
        [stack addArrangedSubview:self.timeLabel];
    });
    UIStackView *buttons = jobsMakeStackView(^(__kindof UIStackView *stack) {
        stack.axis = UILayoutConstraintAxisHorizontal;
        stack.alignment = UIStackViewAlignmentCenter;
        [stack addArrangedSubview:self.toggleButton];
        [stack addArrangedSubview:labels];
        [stack addArrangedSubview:self.rateButton];
        [stack addArrangedSubview:close];
    });
    self.progressView = jobsMakeProgressView(^(__kindof UIProgressView *progress) {});
    [self addSubview:buttons];
    [self addSubview:self.progressView];
    for (UIButton *button in @[self.toggleButton, self.rateButton, close]) {
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.greaterThanOrEqualTo(@44);
            make.height.greaterThanOrEqualTo(@44);
        }];
    }
    [buttons mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self).offset(5);
        make.left.right.equalTo(self).insets(UIEdgeInsetsMake(0, 4, 0, 4));
    }];
    [self.progressView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self).insets(UIEdgeInsetsMake(0, 12, 0, 12));
        make.top.equalTo(buttons.mas_bottom).offset(4);
        make.bottom.equalTo(self).offset(-7).priorityHigh();
    }];
}

+ (NSArray<NSNumber *> *)samplesForLocalAudio:(NSURL *)url {
    if (!url.isFileURL) {
        return @[];
    }
    AVAudioFile *file = [AVAudioFile.alloc initForReading:url error:NULL];
    if (!file || file.length <= 0) {
        return @[];
    }
    AVAudioFramePosition length = file.length;
    AVAudioPCMBuffer *buffer = [AVAudioPCMBuffer.alloc initWithPCMFormat:file.processingFormat frameCapacity:512];
    if (!buffer.floatChannelData) {
        return @[];
    }
    NSMutableArray<NSNumber *> *samples = [NSMutableArray arrayWithCapacity:42];
    for (NSUInteger index = 0; index < 42; index++) {
        AVAudioFramePosition position = (AVAudioFramePosition)((long double)length * index / 42);
        file.framePosition = position;
        AVAudioFrameCount count = (AVAudioFrameCount)MIN(512, length - position);
        if (![file readIntoBuffer:buffer frameCount:count error:NULL]) {
            return @[];
        }
        float peak = 0;
        for (AVAudioChannelCount channel = 0; channel < buffer.format.channelCount; channel++) {
            for (AVAudioFrameCount frame = 0; frame < buffer.frameLength; frame++) {
                peak = fmaxf(peak, fabsf(buffer.floatChannelData[channel][frame]));
            }
        }
        [samples addObject:@(fminf(1, sqrtf(peak)))];
    }
    return samples;
}

- (BOOL)playLocalAudio:(NSURL *)url title:(NSString *)title error:(NSError **)error {
    return [self playLocalAudio:url title:title startingAt:0 error:error];
}

- (BOOL)playLocalAudio:(NSURL *)url title:(NSString *)title startingAt:(NSTimeInterval)position error:(NSError **)error {
    if (!url.isFileURL || self.recordOwner) {
        if (error) {
            *error = JobsOCVoiceFailure(1, NSLocalizedString(@"找不到可播放的本地语音", nil));
        }
        return NO;
    }
    AVAudioFile *file = [AVAudioFile.alloc initForReading:url error:error];
    if (!file || file.length <= 0 || file.processingFormat.sampleRate <= 0) {
        return NO;
    }
    [self stop];
    NSUUID *owner = NSUUID.UUID;
    self.playbackOwner = owner;
    self.audioFile = file;
    self.duration = file.length / file.processingFormat.sampleRate;
    self.position = isfinite(position) ? MIN(self.duration, MAX(0, position)) : 0;
    self.playWhenReady = self.position < self.duration;
    self.titleLabel.text = title;
    self.hidden = NO;
    [self refreshControls];
    __weak typeof(self) weakSelf = self;
    dispatch_async(JobsOCVoiceAudioQueue(), ^{
        NSError *failure = nil;
        AVAudioEngine *engine = nil;
        AVAudioPlayerNode *player = nil;
        AVAudioUnitTimePitch *pitch = nil;
        NSArray<NSNumber *> *samples = @[];
        if (JobsOCVoiceActivate(owner, AVAudioSessionCategoryPlayback, AVAudioSessionModeSpokenAudio, 0, &failure)) {
            engine = AVAudioEngine.new;
            player = AVAudioPlayerNode.new;
            pitch = AVAudioUnitTimePitch.new;
            [engine attachNode:player];
            [engine attachNode:pitch];
            [engine connect:player to:pitch format:file.processingFormat];
            [engine connect:pitch to:engine.mainMixerNode format:file.processingFormat];
            if ([engine startAndReturnError:&failure]) {
                samples = [JobsOCVoicePlaybackBar samplesForLocalAudio:url];
            } else if (!failure) {
                failure = JobsOCVoiceFailure(2, NSLocalizedString(@"无法开始播放语音", nil));
            }
        } else if (!failure) {
            failure = JobsOCVoiceFailure(2, NSLocalizedString(@"无法开始播放语音", nil));
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            JobsOCVoicePlaybackBar *bar = weakSelf;
            if (![bar.playbackOwner isEqual:owner]) {
                JobsOCVoiceRelease(owner, engine);
                return;
            }
            if (failure) {
                JobsOCVoiceRelease(owner, engine);
                [bar closePlayback];
                if (bar.onError) {
                    bar.onError(failure);
                }
                return;
            }
            bar.engine = engine;
            bar.player = player;
            bar.pitch = pitch;
            bar.pitch.rate = bar.playbackRate;
            bar.samples = samples;
            BOOL play = bar.playWhenReady;
            bar.playWhenReady = NO;
            [bar schedulePosition:bar.position playing:play];
            bar.updateTimer = [NSTimer scheduledTimerWithTimeInterval:0.1 repeats:YES block:^(NSTimer *timer) {
                [weakSelf reportPosition];
            }];
        });
    });
    return YES;
}

- (void)schedulePosition:(NSTimeInterval)position playing:(BOOL)playing {
    AVAudioFile *file = self.audioFile;
    NSUInteger identifier = ++self.playbackID;
    [self.player stop];
    self.position = position;
    self.segmentStart = position;
    if (file && self.player && position < self.duration) {
        double sampleRate = file.processingFormat.sampleRate;
        AVAudioFramePosition frame = MIN(file.length - 1, (AVAudioFramePosition)(position * sampleRate));
        AVAudioFrameCount count = (AVAudioFrameCount)MIN((AVAudioFramePosition)UINT32_MAX, file.length - frame);
        self.segmentStart = frame / sampleRate;
        __weak typeof(self) weakSelf = self;
        [self.player scheduleSegment:file startingFrame:frame frameCount:count atTime:nil
               completionCallbackType:AVAudioPlayerNodeCompletionDataPlayedBack
                    completionHandler:^(AVAudioPlayerNodeCompletionCallbackType type) {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (weakSelf.playbackID == identifier) {
                    [weakSelf closePlayback];
                }
            });
        }];
        if (playing) {
            [self.player play];
        }
    }
    [self refreshControls];
}

- (void)seekToPosition:(NSTimeInterval)position {
    if (!self.audioFile || !isfinite(position)) {
        return;
    }
    NSTimeInterval target = MIN(self.duration, MAX(0, position));
    if (!self.player) {
        self.position = target;
        [self refreshProgress];
        return;
    }
    [self schedulePosition:target playing:self.isPlaying];
}

- (void)togglePlayback {
    if (!self.audioFile) {
        return;
    }
    if (!self.player) {
        self.playWhenReady = !self.playWhenReady;
    } else if (self.isPlaying) {
        [self reportPosition];
        [self.player pause];
    } else if (self.position >= self.duration) {
        [self schedulePosition:0 playing:YES];
        return;
    } else {
        [self.player play];
    }
    [self refreshControls];
}

- (void)cycleRate {
    NSArray<NSNumber *> *rates = @[@1, @2, @3, @5];
    NSUInteger index = [rates indexOfObject:@(self.playbackRate)];
    [self useRate:rates[index == NSNotFound ? 0 : (index + 1) % rates.count].floatValue];
}

- (void)useRate:(float)rate {
    if (rate != 1 && rate != 2 && rate != 3 && rate != 5) {
        return;
    }
    self.playbackRate = rate;
    self.pitch.rate = rate;
    [self refreshControls];
}

- (void)reportPosition {
    if (!self.isPlaying || !self.player.lastRenderTime) {
        return;
    }
    AVAudioTime *time = [self.player playerTimeForNodeTime:self.player.lastRenderTime];
    if (time.sampleRate > 0) {
        self.position = MIN(self.duration, MAX(0, self.segmentStart + time.sampleTime / time.sampleRate));
        [self refreshProgress];
    }
}

- (void)refreshControls {
    UIButtonConfiguration *toggle = UIButtonConfiguration.plainButtonConfiguration;
    toggle.image = [UIImage systemImageNamed:self.isPlaying ? @"pause.fill" : @"play.fill"];
    self.toggleButton.configuration = toggle;
    self.toggleButton.accessibilityLabel = NSLocalizedString(self.isPlaying ? @"暂停" : @"播放", nil);
    UIButtonConfiguration *rate = UIButtonConfiguration.plainButtonConfiguration;
    rate.title = [NSString stringWithFormat:@"%.0f×", self.playbackRate];
    self.rateButton.configuration = rate;
    self.rateButton.accessibilityLabel = [NSString stringWithFormat:@"%@ %@", NSLocalizedString(@"播放速度", nil), rate.title];
    [self refreshProgress];
}

- (void)refreshProgress {
    self.progressView.progress = self.duration > 0 ? self.position / self.duration : 0;
    self.timeLabel.text = [NSString stringWithFormat:@"%@ / %@", [self timeText:self.position], [self timeText:self.duration]];
    if (self.onUpdate) {
        self.onUpdate(self);
    }
}

- (NSString *)timeText:(NSTimeInterval)seconds {
    NSUInteger whole = (NSUInteger)MAX(0, seconds);
    return [NSString stringWithFormat:@"%lu:%02lu", (unsigned long)(whole / 60), (unsigned long)(whole % 60)];
}

- (void)stopForLifecycle:(NSNotification *)notification {
    if (!NSThread.isMainThread) {
        __weak typeof(self) weakSelf = self;
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf stopForLifecycle:notification];
        });
        return;
    }
    if ([notification.name isEqualToString:AVAudioSessionInterruptionNotification]
        && [notification.userInfo[AVAudioSessionInterruptionTypeKey] unsignedIntegerValue] == AVAudioSessionInterruptionTypeEnded) {
        return;
    }
    // A permission alert can temporarily deactivate the app before there is a recording.
    if (![notification.name isEqualToString:UIApplicationWillResignActiveNotification] || self.isRecording) {
        [self finishRecordingPreservingFile:NO];
    }
    [self closePlayback];
}

- (void)closePlayback {
    BOOL wasOpen = self.audioFile != nil;
    [self stop];
    if (wasOpen && self.onClose) {
        self.onClose();
    }
}

- (void)stop {
    self.playbackID++;
    [self.updateTimer invalidate];
    self.updateTimer = nil;
    JobsOCVoiceRelease(self.playbackOwner, self.engine);
    self.playbackOwner = nil;
    self.audioFile = nil;
    self.player = nil;
    self.pitch = nil;
    self.engine = nil;
    self.playWhenReady = NO;
    self.position = 0;
    self.duration = 0;
    self.samples = @[];
    self.hidden = YES;
    if (self.onUpdate) {
        self.onUpdate(self);
    }
}

- (BOOL)isRecording {
    return self.recorder.isRecording;
}

- (void)startRecordingToURL:(NSURL *)url completion:(void (^)(NSError * _Nullable))completion {
    if (!url.isFileURL || [NSFileManager.defaultManager fileExistsAtPath:url.path] || self.recordOwner) {
        completion(JobsOCVoiceFailure(3, NSLocalizedString(@"无法创建临时录音", nil)));
        return;
    }
    [self stop];
    NSUUID *owner = NSUUID.UUID;
    self.recordOwner = owner;
    self.recordURL = url;
    __weak typeof(self) weakSelf = self;
    void (^permission)(BOOL) = ^(BOOL granted) {
        dispatch_async(dispatch_get_main_queue(), ^{
            JobsOCVoicePlaybackBar *bar = weakSelf;
            if (![bar.recordOwner isEqual:owner]) {
                return;
            }
            if (!granted) {
                [bar finishRecordingPreservingFile:NO];
                completion(JobsOCVoiceFailure(4, NSLocalizedString(@"请在系统设置中允许麦克风访问", nil)));
                return;
            }
            dispatch_async(JobsOCVoiceAudioQueue(), ^{
                NSError *failure = nil;
                BOOL active = JobsOCVoiceActivate(owner, AVAudioSessionCategoryPlayAndRecord, AVAudioSessionModeDefault,
                                                  AVAudioSessionCategoryOptionDefaultToSpeaker, &failure);
                dispatch_async(dispatch_get_main_queue(), ^{
                    JobsOCVoicePlaybackBar *current = weakSelf;
                    if (![current.recordOwner isEqual:owner]) {
                        JobsOCVoiceRelease(owner, nil);
                        return;
                    }
                    if (UIApplication.sharedApplication.applicationState != UIApplicationStateActive) {
                        [current finishRecordingPreservingFile:NO];
                        return;
                    }
                    NSError *recordError = failure;
                    if (active) {
                        NSDictionary *settings = @{AVFormatIDKey: @(kAudioFormatMPEG4AAC), AVSampleRateKey: @44100,
                                                   AVNumberOfChannelsKey: @1, AVEncoderAudioQualityKey: @(AVAudioQualityMedium)};
                        current.recorder = [AVAudioRecorder.alloc initWithURL:url settings:settings error:&recordError];
                    }
                    if (!active || ![current.recorder record]) {
                        [current finishRecordingPreservingFile:NO];
                        completion(recordError ?: JobsOCVoiceFailure(3, NSLocalizedString(@"无法录制语音", nil)));
                        return;
                    }
                    completion(nil);
                });
            });
        });
    };
    if (@available(iOS 17.0, *)) {
        [AVAudioApplication requestRecordPermissionWithCompletionHandler:permission];
    } else {
        [AVAudioSession.sharedInstance requestRecordPermission:permission];
    }
}

- (nullable NSURL *)finishRecordingPreservingFile:(BOOL)preserve {
    NSURL *file = self.recordURL;
    NSTimeInterval duration = self.recorder.currentTime;
    [self.recorder stop];
    self.recorder = nil;
    self.recordURL = nil;
    JobsOCVoiceRelease(self.recordOwner, nil);
    self.recordOwner = nil;
    if (file && self.onRecordingChange) {
        self.onRecordingChange();
    }
    if (file && preserve && duration >= 0.12) {
        return file;
    }
    if (file) {
        [NSFileManager.defaultManager removeItemAtURL:file error:NULL];
    }
    return nil;
}

@end
