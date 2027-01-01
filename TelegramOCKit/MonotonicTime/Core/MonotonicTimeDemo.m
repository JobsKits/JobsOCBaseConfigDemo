//
//  MonotonicTimeDemo.m
//  TelegramOCMonotonicTime
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCMonotonicTime.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/PublicHeaders/MonotonicTime/DeviceUptime.h"

void DrawMonotonicTime(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    int32_t uptime = getDeviceUptimeSeconds(NULL);
    NSArray *units = @[@"s", @"min", @"h"];
    double divisor = pow(60, mode);
    TGOCResult(canvas, @"getDeviceUptimeSeconds", [NSString stringWithFormat:@"%.2f %@", uptime / divisor, units[mode]]);
}
