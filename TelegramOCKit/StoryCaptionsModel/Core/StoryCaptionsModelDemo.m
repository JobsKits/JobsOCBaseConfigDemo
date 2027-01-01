//
//  StoryCaptionsModelDemo.m
//  TelegramOCStoryCaptionsModel
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCStoryCaptionsModel.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawStoryCaptionsModel(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *captions = @[@"Good morning", @"Good afternoon", @"Good night"];
    double position = 0.7 + mode * 1.5;
    NSInteger index = floor(position / 1.5);
    TGOCResult(canvas, [NSString stringWithFormat:@"time = %.1fs  ·  cue = 1.5s", position], captions[index]);
}
