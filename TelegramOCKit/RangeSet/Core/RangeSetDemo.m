//
//  RangeSetDemo.m
//  TelegramOCRangeSet
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCRangeSet.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawRangeSet(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSMutableIndexSet *set = [NSMutableIndexSet indexSetWithIndexesInRange:NSMakeRange(2, 4)];
    [set addIndexesInRange:NSMakeRange(8 - mode * 2, 4)];
    NSMutableArray *ranges = [NSMutableArray array];
    [set enumerateRangesUsingBlock:^(NSRange range, BOOL *stop) {
        [ranges addObject:NSStringFromRange(range)];
    }];
    TGOCResult(canvas, [NSString stringWithFormat:@"2..<6  ∪  %ld..<%ld", (long)(8 - mode * 2), (long)(12 - mode * 2)],
           [ranges componentsJoinedByString:@"  "]);
}
