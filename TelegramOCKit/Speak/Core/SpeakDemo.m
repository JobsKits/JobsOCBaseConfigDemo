//
//  SpeakDemo.m
//  TelegramOCSpeak
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCSpeak.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
@import AVFoundation;

void DrawSpeak(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *locales = @[@"en", @"zh", @"fr"];
    AVSpeechSynthesisVoice *voice = [AVSpeechSynthesisVoice voiceWithLanguage:locales[mode]];
    TGOCResult(canvas, locales[mode], voice.name ?: @"—");
}
