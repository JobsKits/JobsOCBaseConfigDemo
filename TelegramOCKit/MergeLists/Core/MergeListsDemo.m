//
//  MergeListsDemo.m
//  TelegramOCMergeLists
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCMergeLists.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawMergeLists(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *before = @[@"A", @"B", @"C", @"D"];
    NSArray *after = @[@[@"A", @"C", @"D"], @[@"B", @"C", @"E"], @[@"A", @"B", @"D", @"F"]][mode];
    NSOrderedCollectionDifference *diff = [after differenceFromArray:before];
    NSString *input = [NSString stringWithFormat:@"%@ → %@", [before componentsJoinedByString:@" "], [after componentsJoinedByString:@" "]];
    TGOCResult(canvas, input, [NSString stringWithFormat:@"+%lu    −%lu", (unsigned long)diff.insertions.count, (unsigned long)diff.removals.count]);
}
