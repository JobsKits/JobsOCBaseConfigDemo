//
//  RingBufferDemo.m
//  TelegramOCRingBuffer
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCRingBuffer.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/PublicHeaders/RingBuffer/RingBuffer.h"

void DrawRingBuffer(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    TPCircularBuffer queue = {0};
    if (!TPCircularBufferInit(&queue, 4096)) {
        TGOCResult(canvas, @"TPCircularBufferInit", @"×");
        return;
    }
    TPCircularBufferProduceBytes(&queue, "Telegram", 8);
    TPCircularBufferConsume(&queue, (int32_t)(mode + 1) * 2);
    int32_t count = 0;
    const void *tail = TPCircularBufferTail(&queue, &count);
    NSString *remaining = [[NSString alloc] initWithBytes:tail length:count encoding:NSUTF8StringEncoding];
    TPCircularBufferCleanup(&queue);
    TGOCResult(canvas, [NSString stringWithFormat:@"Telegram  ·  consume(%ld)", (long)(mode + 1) * 2], remaining);
}
