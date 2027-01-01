//
//  SunriseDemo.m
//  TelegramOCSunrise
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCSunrise.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/PublicHeaders/Sunrise/EDSunriseSet.h"

void DrawSunrise(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSTimeZone *zone = [NSTimeZone timeZoneForSecondsFromGMT:0];
    NSDate *date = [NSDate dateWithTimeIntervalSince1970:1782000000];
    double latitude = [@[@31, @40, @51][mode] doubleValue];
    EDSunriseSet *sun = [EDSunriseSet sunrisesetWithDate:date timezone:zone latitude:latitude longitude:0];
    NSDateFormatter *formatter = [NSDateFormatter new];
    formatter.timeZone = zone;
    formatter.dateFormat = @"HH:mm";
    NSString *title = [NSString stringWithFormat:@"%.0f° N · 0° E · UTC", latitude];
    TGOCResult(canvas, title, [NSString stringWithFormat:@"↑ %@    ↓ %@", [formatter stringFromDate:sun.sunrise], [formatter stringFromDate:sun.sunset]]);
}
