//
//  NotificationsPresentationDataDemo.m
//  TelegramOCNotificationsPresentationData
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCNotificationsPresentationData.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawNotificationsPresentationData(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSString *sender = @"Ada";
    NSString *body = @"See you at 10:30";
    NSString *redacted = @[[NSString stringWithFormat:@"%@ · %@", sender, body], sender, @"••••••"][mode];
    TGOCResult(canvas, @"Sample notification · preview", redacted);
}
