//
//  DeviceProximityDemo.m
//  TelegramOCDeviceProximity
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCDeviceProximity.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/PublicHeaders/DeviceProximity/DeviceProximityManager.h"

void DrawDeviceProximity(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    BOOL current = [DeviceProximityManager shared].currentValue;
    BOOL sample = mode == 0 ? current : mode == 2;
    NSString *source = mode == 0 ? @"DeviceProximityManager.currentValue" : @"Sample · near / far";
    TGOCResult(canvas, source, sample ? @"NEAR  ·  1" : @"FAR  ·  0");
}
