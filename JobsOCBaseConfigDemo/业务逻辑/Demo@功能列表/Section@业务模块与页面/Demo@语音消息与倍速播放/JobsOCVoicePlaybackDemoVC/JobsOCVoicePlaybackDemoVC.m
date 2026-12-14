//
//  JobsOCVoicePlaybackDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

#import "JobsOCVoicePlaybackDemoVC.h"

#import <AVFoundation/AVFoundation.h>

static NSInteger const JobsVoicePlayTag = 1001;
static NSInteger const JobsVoiceWaveformTag = 1002;
static NSInteger const JobsVoiceTimeTag = 1003;

static UISwipeActionsConfiguration *JobsVoiceMakeDeleteSwipe(NSString *title, UIContextualActionHandler handler) {
    UIContextualAction *remove = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive
                                                                       title:title handler:handler];
    UISwipeActionsConfiguration *configuration = [UISwipeActionsConfiguration configurationWithActions:@[remove]];
    configuration.performsFirstActionWithFullSwipe = NO;
    return configuration;
}

@interface JobsOCVoicePlaybackDemoVC () <UITableViewDataSource, UITableViewDelegate>

Prop_strong() JobsOCVoicePlaybackBar *playbackBar;
Prop_strong() UITableView *voiceTable;
Prop_strong() UIButton *recordButton;
Prop_strong() UILabel *notice;
Prop_strong() NSMutableArray<NSURL *> *clips;
Prop_strong() NSMutableDictionary<NSURL *, NSNumber *> *durations;
Prop_strong() NSMutableDictionary<NSURL *, NSArray<NSNumber *> *> *samples;
Prop_strong() NSMutableSet<NSURL *> *pins;
Prop_strong(nullable) NSURL *sample;
Prop_strong(nullable) NSURL *activeClip;
Prop_strong(nullable) NSURL *previewClip;
Prop_assign() CGFloat previewFraction;
Prop_assign() BOOL recordPending;

@end

@implementation JobsOCVoicePlaybackDemoVC

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"语音消息与倍速播放".jobsTr();
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installVoiceDemo];
    };
}

- (void)installVoiceDemo {
    self.parityScrollView.byRemove();
    self.view.backgroundColor = JobsSystemGroupedBackgroundColor;
    self.clips = NSMutableArray.array;
    self.durations = NSMutableDictionary.dictionary;
    self.samples = NSMutableDictionary.dictionary;
    self.pins = NSMutableSet.set;
    self.sample = [NSBundle.mainBundle URLForResource:@"JobsVoiceDemoSample" withExtension:@"wav"];
    if (self.sample) {
        [self addClip:self.sample];
    }
    self.playbackBar = [JobsOCVoicePlaybackBar.alloc initWithFrame:CGRectZero];
    self.playbackBar.tintColor = JobsSystemBlueColor;
    self.recordButton = jobsMakeBaseButton(^(__kindof UIButton *button) {
        button.accessibilityIdentifier = @"jobs.voice.record";
        [button addTarget:self action:@selector(tapRecord) forControlEvents:UIControlEventTouchUpInside];
    });
    self.notice = jobsMakeLabel(^(__kindof UILabel *label) {
        label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleSubheadline];
        label.textColor = JobsLabelColor;
        label.numberOfLines = 0;
        label.accessibilityIdentifier = @"jobs.voice.notice";
        label.hidden = YES;
    });
    self.voiceTable = jobsMakeTableViewByPlain(^(__kindof UITableView *table) {
        table.delegate = self;
        table.dataSource = self;
        table.rowHeight = 70;
        table.backgroundColor = JobsSecondarySystemGroupedBackgroundColor;
        table.layer.cornerRadius = 14;
        table.accessibilityIdentifier = @"jobs.voice.list";
        [table registerClass:UITableViewCell.class forCellReuseIdentifier:@"VoiceClip"];
    });
    UIStackView *content = jobsMakeStackView(^(__kindof UIStackView *stack) {
        stack.axis = UILayoutConstraintAxisVertical;
        stack.spacing = 12;
        [stack addArrangedSubview:self.playbackBar];
        [stack addArrangedSubview:self.recordButton];
        [stack addArrangedSubview:self.notice];
        [stack addArrangedSubview:self.voiceTable];
    });
    [self.view addSubview:content];
    [self.recordButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@44);
    }];
    [content mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(10);
        make.left.right.equalTo(self.view).insets(UIEdgeInsetsMake(0, 18, 0, 18));
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-12);
    }];
    __weak typeof(self) weakSelf = self;
    self.playbackBar.onUpdate = ^(JobsOCVoicePlaybackBar *bar) {
        [weakSelf updateVisibleClips];
    };
    self.playbackBar.onClose = ^{
        weakSelf.activeClip = nil;
        [weakSelf updateVisibleClips];
    };
    self.playbackBar.onError = ^(NSError *error) {
        [weakSelf showNotice:error.localizedDescription];
    };
    self.playbackBar.onRecordingChange = ^{
        weakSelf.recordPending = NO;
        [weakSelf updateRecordButton];
    };
    [self updateRecordButton];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.playbackBar finishRecordingPreservingFile:NO];
    [self.playbackBar stop];
    self.activeClip = nil;
    self.previewClip = nil;
    for (NSURL *url in self.clips.copy) {
        if (![url isEqual:self.sample]) {
            [self deleteClip:url];
        }
    }
}

- (BOOL)addClip:(NSURL *)url {
    AVAudioFile *file = [AVAudioFile.alloc initForReading:url error:NULL];
    if (!file || file.length <= 0 || file.processingFormat.sampleRate <= 0) {
        return NO;
    }
    self.durations[url] = @(file.length / file.processingFormat.sampleRate);
    self.samples[url] = [JobsOCVoicePlaybackBar samplesForLocalAudio:url];
    [self.clips addObject:url];
    return YES;
}

- (void)tapRecord {
    if (self.playbackBar.isRecording) {
        NSURL *clip = [self.playbackBar finishRecordingPreservingFile:YES];
        if (!clip || ![self addClip:clip]) {
            if (clip) {
                [NSFileManager.defaultManager removeItemAtURL:clip error:NULL];
            }
            [self showNotice:@"录音太短或无法读取".jobsTr()];
            return;
        }
        self.notice.hidden = YES;
        [self.voiceTable reloadData];
        NSIndexPath *path = [NSIndexPath indexPathForRow:self.clips.count - 1 inSection:0];
        [self.voiceTable scrollToRowAtIndexPath:path atScrollPosition:UITableViewScrollPositionBottom animated:YES];
        return;
    }
    if (self.recordPending) {
        [self.playbackBar finishRecordingPreservingFile:NO];
        return;
    }
    self.recordPending = YES;
    self.activeClip = nil;
    self.notice.hidden = YES;
    [self updateRecordButton];
    NSURL *folder = [NSURL fileURLWithPath:NSTemporaryDirectory() isDirectory:YES];
    NSURL *file = [folder URLByAppendingPathComponent:[NSUUID.UUID.UUIDString stringByAppendingPathExtension:@"m4a"]];
    __weak typeof(self) weakSelf = self;
    [self.playbackBar startRecordingToURL:file completion:^(NSError *error) {
        weakSelf.recordPending = NO;
        [weakSelf updateRecordButton];
        if (error) {
            [weakSelf showNotice:error.localizedDescription];
        }
    }];
}

- (void)updateRecordButton {
    UIButtonConfiguration *configuration = UIButtonConfiguration.tintedButtonConfiguration;
    configuration.image = [UIImage systemImageNamed:self.playbackBar.isRecording ? @"stop.fill" : @"mic.fill"];
    configuration.imagePadding = 8;
    configuration.title = self.playbackBar.isRecording ? @"停止录音".jobsTr() : (self.recordPending ? @"取消录音".jobsTr() : @"开始录音".jobsTr());
    self.recordButton.configuration = configuration;
    self.recordButton.accessibilityLabel = configuration.title;
}

- (NSString *)titleForClip:(NSURL *)clip {
    return [clip isEqual:self.sample] ? @"预置语音".jobsTr() : @"临时录音".jobsTr();
}

- (void)playClip:(NSURL *)clip startingAt:(NSTimeInterval)position {
    if (!clip || self.recordPending || self.playbackBar.isRecording) {
        return;
    }
    self.activeClip = clip;
    NSError *error = nil;
    if (![self.playbackBar playLocalAudio:clip title:[self titleForClip:clip] startingAt:position error:&error]) {
        self.activeClip = nil;
        [self showNotice:error.localizedDescription ?: @"无法播放此语音".jobsTr()];
    }
}

- (void)toggleClipAtPath:(NSIndexPath *)path {
    if (!path || path.row >= self.clips.count || self.recordPending || self.playbackBar.isRecording) {
        return;
    }
    NSURL *clip = self.clips[path.row];
    if ([self.activeClip isEqual:clip] && !self.playbackBar.hidden) {
        [self.playbackBar togglePlayback];
    } else {
        [self playClip:clip startingAt:0];
    }
}

- (void)tableView:(UITableView *)table didSelectRowAtIndexPath:(NSIndexPath *)path {
    [table deselectRowAtIndexPath:path animated:NO];
    [self toggleClipAtPath:path];
}

- (void)seekClip:(NSURL *)clip fraction:(CGFloat)fraction phase:(JobsOCVoiceSeekPhase)phase {
    if (![self.clips containsObject:clip] || self.recordPending || self.playbackBar.isRecording) {
        return;
    }
    if (phase == JobsOCVoiceSeekPreview) {
        self.previewClip = clip;
        self.previewFraction = fraction;
    } else {
        self.previewClip = nil;
    }
    if (phase == JobsOCVoiceSeekCommit) {
        NSTimeInterval position = self.durations[clip].doubleValue * fraction;
        if ([self.activeClip isEqual:clip] && !self.playbackBar.hidden) {
            [self.playbackBar seekToPosition:position];
        } else {
            [self playClip:clip startingAt:position];
        }
    }
    [self updateVisibleClips];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.clips.count;
}

- (UITableViewCell *)tableView:(UITableView *)table cellForRowAtIndexPath:(NSIndexPath *)path {
    UITableViewCell *cell = [table dequeueReusableCellWithIdentifier:@"VoiceClip" forIndexPath:path];
    if (![cell.contentView viewWithTag:JobsVoicePlayTag]) {
        [self installClipControls:cell];
    }
    NSURL *clip = self.clips[path.row];
    JobsOCVoiceWaveformView *waveform = (JobsOCVoiceWaveformView *)[cell.contentView viewWithTag:JobsVoiceWaveformTag];
    waveform.samples = self.samples[clip];
    waveform.accessibilityIdentifier = @"jobs.voice.waveform";
    __weak typeof(self) weakSelf = self;
    waveform.onSeek = ^(CGFloat fraction, JobsOCVoiceSeekPhase phase) {
        [weakSelf seekClip:clip fraction:fraction phase:phase];
    };
    cell.accessibilityIdentifier = [clip isEqual:self.sample] ? @"jobs.voice.sample" : @"jobs.voice.recording";
    [self updateCell:cell clip:clip];
    return cell;
}

- (void)installClipControls:(UITableViewCell *)cell {
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    UIImageView *play = jobsMakeImageView(^(__kindof UIImageView *image) {
        image.tag = JobsVoicePlayTag;
        image.contentMode = UIViewContentModeCenter;
        image.tintColor = JobsSystemBlueColor;
        image.userInteractionEnabled = NO;
    });
    JobsOCVoiceWaveformView *waveform = [JobsOCVoiceWaveformView.alloc initWithFrame:CGRectZero];
    waveform.tag = JobsVoiceWaveformTag;
    waveform.tintColor = JobsSystemBlueColor;
    UILabel *time = jobsMakeLabel(^(__kindof UILabel *label) {
        label.tag = JobsVoiceTimeTag;
        label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleCaption1];
        label.textColor = JobsSecondaryLabelColor;
    });
    [cell.contentView addSubview:play];
    [cell.contentView addSubview:waveform];
    [cell.contentView addSubview:time];
    [play mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(cell.contentView).offset(12);
        make.centerY.equalTo(cell.contentView);
        make.width.height.equalTo(@44);
    }];
    [waveform mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(cell.contentView).offset(2);
        make.left.equalTo(play.mas_right).offset(5);
        make.right.equalTo(cell.contentView).offset(-16);
        make.height.equalTo(@42);
    }];
    [time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(waveform);
        make.top.equalTo(waveform.mas_bottom).offset(2);
    }];
}

- (void)updateVisibleClips {
    for (NSIndexPath *path in self.voiceTable.indexPathsForVisibleRows) {
        if (path.row < self.clips.count) {
            [self updateCell:[self.voiceTable cellForRowAtIndexPath:path] clip:self.clips[path.row]];
        }
    }
}

- (void)updateCell:(UITableViewCell *)cell clip:(NSURL *)clip {
    UIImageView *play = (UIImageView *)[cell.contentView viewWithTag:JobsVoicePlayTag];
    JobsOCVoiceWaveformView *waveform = (JobsOCVoiceWaveformView *)[cell.contentView viewWithTag:JobsVoiceWaveformTag];
    UILabel *time = (UILabel *)[cell.contentView viewWithTag:JobsVoiceTimeTag];
    BOOL active = [self.activeClip isEqual:clip] && !self.playbackBar.hidden;
    BOOL playing = active && self.playbackBar.isPlaying;
    NSTimeInterval length = self.durations[clip].doubleValue;
    NSTimeInterval elapsed = active ? self.playbackBar.position : 0;
    if ([self.previewClip isEqual:clip]) {
        elapsed = length * self.previewFraction;
    }
    waveform.progress = length > 0 ? elapsed / length : 0;
    NSString *actionTitle = playing ? @"暂停语音消息".jobsTr() : @"播放语音消息".jobsTr();
    if (![cell.accessibilityCustomActions.firstObject.name isEqualToString:actionTitle]) {
        UIImageSymbolConfiguration *symbol = [UIImageSymbolConfiguration configurationWithPointSize:24 weight:UIImageSymbolWeightSemibold];
        play.image = [UIImage systemImageNamed:playing ? @"pause.circle.fill" : @"play.circle.fill" withConfiguration:symbol];
        __weak typeof(self) weakSelf = self;
        __weak UITableViewCell *weakCell = cell;
        UIAccessibilityCustomAction *action = [UIAccessibilityCustomAction.alloc initWithName:actionTitle actionHandler:^BOOL(UIAccessibilityCustomAction *selected) {
            NSIndexPath *path = [weakSelf.voiceTable indexPathForCell:weakCell];
            if (!path) {
                return NO;
            }
            [weakSelf toggleClipAtPath:path];
            return YES;
        }];
        cell.accessibilityCustomActions = @[action];
    }
    NSString *title = [self titleForClip:clip];
    if ([self.pins containsObject:clip]) {
        title = [@"📌 " stringByAppendingString:title];
    }
    time.text = [NSString stringWithFormat:@"%@ · %@ / %@", title, [self timeText:elapsed], [self timeText:length]];
}

- (NSString *)timeText:(NSTimeInterval)seconds {
    NSUInteger whole = (NSUInteger)MAX(0, seconds);
    return [NSString stringWithFormat:@"%lu:%02lu", (unsigned long)(whole / 60), (unsigned long)(whole % 60)];
}

- (UIContextMenuConfiguration *)tableView:(UITableView *)table contextMenuConfigurationForRowAtIndexPath:(NSIndexPath *)path point:(CGPoint)point {
    NSURL *clip = self.clips[path.row];
    __weak typeof(self) weakSelf = self;
    return jobsMakeContextMenuConfiguration(nil, nil, ^UIMenu *(NSArray<UIMenuElement *> *suggested) {
        BOOL pinned = [weakSelf.pins containsObject:clip];
        UIAction *reply = jobsMakeAction(@"回复".jobsTr(), [UIImage systemImageNamed:@"arrowshape.turn.up.left"], nil, ^(UIAction *action) {
            [weakSelf showNotice:@"正在回复此语音".jobsTr()];
        }, nil);
        UIAction *pin = jobsMakeAction((pinned ? @"取消置顶" : @"置顶").jobsTr(), [UIImage systemImageNamed:pinned ? @"pin.slash" : @"pin"], nil, ^(UIAction *action) {
            if (pinned) {
                [weakSelf.pins removeObject:clip];
            } else {
                [weakSelf.pins addObject:clip];
            }
            [weakSelf updateVisibleClips];
        }, nil);
        UIAction *remove = jobsMakeAction(@"删除".jobsTr(), [UIImage systemImageNamed:@"trash"], nil, ^(UIAction *action) {
            [weakSelf confirmClipRemoval:clip];
        }, ^(UIAction *action) {
            action.attributes = UIMenuElementAttributesDestructive;
        });
        return jobsMakeMenu(@"", @[reply, pin, remove], nil);
    }, nil);
}

- (UISwipeActionsConfiguration *)tableView:(UITableView *)table trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)path {
    NSURL *clip = self.clips[path.row];
    __weak typeof(self) weakSelf = self;
    return JobsVoiceMakeDeleteSwipe(@"删除".jobsTr(), ^(UIContextualAction *action, UIView *view, void (^done)(BOOL)) {
        [weakSelf deleteClip:clip];
        done(YES);
    });
}

- (void)confirmClipRemoval:(NSURL *)clip {
    UIAlertController *confirmation = [UIAlertController alertControllerWithTitle:@"删除语音".jobsTr()
                                                                           message:nil preferredStyle:UIAlertControllerStyleAlert];
    [confirmation addAction:[UIAlertAction actionWithTitle:@"取消".jobsTr() style:UIAlertActionStyleCancel handler:nil]];
    __weak typeof(self) weakSelf = self;
    [confirmation addAction:[UIAlertAction actionWithTitle:@"删除".jobsTr() style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action) {
        [weakSelf deleteClip:clip];
    }]];
    [self presentViewController:confirmation animated:YES completion:nil];
}

- (void)deleteClip:(NSURL *)clip {
    if (![self.clips containsObject:clip]) {
        return;
    }
    if ([self.activeClip isEqual:clip]) {
        self.activeClip = nil;
        [self.playbackBar stop];
    }
    if ([self.previewClip isEqual:clip]) {
        self.previewClip = nil;
    }
    if (![clip isEqual:self.sample]) {
        [NSFileManager.defaultManager removeItemAtURL:clip error:NULL];
    }
    [self.clips removeObject:clip];
    [self.durations removeObjectForKey:clip];
    [self.samples removeObjectForKey:clip];
    [self.pins removeObject:clip];
    [self.voiceTable reloadData];
}

- (void)showNotice:(NSString *)message {
    self.notice.text = message;
    self.notice.hidden = NO;
}

@end
