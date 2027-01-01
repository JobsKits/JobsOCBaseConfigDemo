//
//  AudioFeatureExtractionDemo.m
//  TelegramOCAudioFeatureExtraction
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCAudioFeatureExtraction.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawAudioFeatureExtraction(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSMutableArray *energy = [NSMutableArray array];
    for (NSInteger band = 0; band < 7; band++) {
        double sum = 0;
        for (NSInteger i = 0; i < 32; i++) {
            double sample = sin((band * 32 + i) * 0.15) * (1 + (band + mode) % 5);
            sum += sample * sample;
        }
        [energy addObject:@(lround(10 * sqrt(sum / 32)))];
    }
    TGOCGraph(canvas, energy);
}
