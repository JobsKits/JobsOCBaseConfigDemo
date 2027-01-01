//
//  SoundBtn.m
//  JobsBaseUI
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "SoundBtn.h"
#import <AudioToolbox/AudioToolbox.h>
#import <JobsBaseUI/NSObject+Extra.h>
#import <JobsBaseUI/UIControl+XY.h>

@interface SoundBtn ()

@end

@implementation SoundBtn

-(instancetype)init{
    if (self = [super init]) {
        self.uxy_acceptEventInterval = 0.5f;
    };return self;
}

- (void)touchesBegan:(NSSet *)touches
           withEvent:(UIEvent*)event{
#if defined(SWIFTPM_MODULE_BUNDLE)
    NSURL *soundURL = [SWIFTPM_MODULE_BUNDLE URLForResource:@"Sound" withExtension:@"wav"];
    SystemSoundID soundID;
    if (soundURL && AudioServicesCreateSystemSoundID((__bridge CFURLRef)soundURL, &soundID) == noErr) {
        AudioServicesPlaySystemSoundWithCompletion(soundID, ^{
            AudioServicesDisposeSystemSoundID(soundID);
        });
    } else {
        self.playSoundEffect(@"Sound.wav");
    }
#else
    self.playSoundEffect(@"Sound.wav");
#endif
    [super touchesBegan:touches
              withEvent:event];
}

@end
