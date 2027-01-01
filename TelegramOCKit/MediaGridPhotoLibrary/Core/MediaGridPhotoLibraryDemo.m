//
//  MediaGridPhotoLibraryDemo.m
//  TelegramOCMediaGridPhotoLibrary
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCMediaGridPhotoLibrary.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawMediaGridPhotoLibrary(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *types = @[@"photo", @"video", @"photo", @"video", @"photo"];
    NSString *filter = @[@"all", @"photo", @"video"][mode];
    NSArray *selected = mode ? [types filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"SELF == %@", filter]] : types;
    TGOCResult(canvas, [@"Sample assets · " stringByAppendingString:filter], [selected componentsJoinedByString:@" · "]);
}
