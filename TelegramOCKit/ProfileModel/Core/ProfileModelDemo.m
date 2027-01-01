//
//  ProfileModelDemo.m
//  TelegramOCProfileModel
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCProfileModel.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawProfileModel(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *contacts = @[@"Alex", @"Hana", @"李明"];
    NSString *value = contacts[mode];
    NSString *initial = [value substringToIndex:1];
    UILabel *avatar = TGOCPlace(canvas, initial, CGRectMake((canvas.bounds.size.width - 76) / 2, 24, 76, 76), mode);
    avatar.layer.cornerRadius = 38;
    TGOCPlace(canvas, value, CGRectMake(12, 116, canvas.bounds.size.width - 24, 48), -1);
}
