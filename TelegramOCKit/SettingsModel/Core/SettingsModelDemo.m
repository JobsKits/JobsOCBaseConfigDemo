//
//  SettingsModelDemo.m
//  TelegramOCSettingsModel
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCSettingsModel.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawSettingsModel(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *groups = @[@[@"Profile", @"Photo"], @[@"Message", @"Sound"], @[@"Display", @"Language"]];
    NSArray *group = groups[mode];
    TGOCResult(canvas, [NSString stringWithFormat:@"Section %ld / 3", (long)mode + 1], [group componentsJoinedByString:@"   →   "]);
}
