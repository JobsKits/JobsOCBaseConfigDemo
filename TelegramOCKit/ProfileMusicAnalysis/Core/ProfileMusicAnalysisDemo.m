//
//  ProfileMusicAnalysisDemo.m
//  TelegramOCProfileMusicAnalysis
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCProfileMusicAnalysis.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawProfileMusicAnalysis(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *samples = @[@12,@7,@24,@5,@8,@19,@13,@30];
    NSInteger step = 1 << mode;
    NSMutableArray *peaks = [NSMutableArray array];
    for (NSInteger index = 0; index < samples.count; index += step) {
        NSArray *window = [samples subarrayWithRange:NSMakeRange(index, step)];
        [peaks addObject:[window valueForKeyPath:@"@max.self"]];
    }
    TGOCGraph(canvas, peaks);
}
