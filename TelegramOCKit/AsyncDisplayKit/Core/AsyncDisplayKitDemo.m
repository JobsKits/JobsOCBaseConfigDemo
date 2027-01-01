//
//  AsyncDisplayKitDemo.m
//  TelegramOCAsyncDisplayKit
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCAsyncDisplayKit.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "Upstream/Source/PublicHeaders/AsyncDisplayKit/ASDisplayNode.h"
#import "Upstream/Source/PublicHeaders/AsyncDisplayKit/ASInternalHelpers.h"
#import <objc/runtime.h>

void TelegramOCPrepareAsyncDisplayKit(void) {
    ASInitializeFrameworkMainThread();
}

void DrawAsyncDisplayKit(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    ASDisplayNode *node = [[ASDisplayNode alloc] init];
    node.backgroundColor = TGOCTone(mode);
    node.frame = CGRectMake(18, 28, canvas.bounds.size.width - 36, 146);
    node.cornerRadius = mode * 28;
    [canvas addSubview:node.view];
    canvas.accessibilityElements = @[node.view];
    objc_setAssociatedObject(canvas, @selector(layoutSubviews), node, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    TGOCPlace(canvas, [NSString stringWithFormat:@"ASDisplayNode  ·  r = %ld", (long)(mode * 28)],
          CGRectMake(28, 78, canvas.bounds.size.width - 56, 46), mode);
}
