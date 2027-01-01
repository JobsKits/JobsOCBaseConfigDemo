//
//  ChatListV2ModelDemo.m
//  TelegramOCChatListV2Model
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCChatListV2Model.h"
#import <TelegramOCSupport/TelegramOCSupport.h>

void DrawChatListV2Model(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    NSArray *names = @[@"Cora", @"Ji", @"Alex", @"Ben"];
    NSMutableArray *ordered = [names mutableCopy];
    NSString *pinned = names[mode + 1];
    [ordered removeObject:pinned];
    [ordered insertObject:pinned atIndex:0];
    TGOCResult(canvas, [@"Pin  " stringByAppendingString:pinned], [ordered componentsJoinedByString:@"  ·  "]);
}
