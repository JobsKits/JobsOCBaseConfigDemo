//
//  BroadcastPlaybackDemo.m
//  TelegramOCBroadcastPlayback
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCBroadcastPlayback.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawBroadcastPlayback(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSInteger segment = 48 + mode;
    NSInteger liveEdge = 50;
    double delay = (liveEdge - segment) * 2.0;
    TGOCResult(canvas, [NSString stringWithFormat:@"Segment %ld / 50   ·   2 s", (long)segment], delay == 0 ? @"LIVE" : [NSString stringWithFormat:@"LIVE − %.0f s", delay]);
}
