//
//  ComponentFlowDemo.m
//  TelegramOCComponentFlow
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCComponentFlow.h"
#import <TelegramOCSupport/TelegramOCSupport.h>
#import "ComponentFlowObjC/ComponentFlowObjC.h"
#import "JobsFrameKitObjC/include/JobsFrameKitObjC.h"

void DrawComponentFlow(UIView *canvas, NSInteger mode) {
    if (mode < 0 || mode > 2) {
        return;
    }
    CGFloat width = canvas.bounds.size.width / 2.0;
    NSArray *colors = @[TGOCTone(0), TGOCTone(1), TGOCTone(3)];
    NSMutableArray *parallel = [NSMutableArray array];
    NSMutableArray *nodes = [NSMutableArray array];
    UIView *jobs = [[UIView alloc] initWithFrame:CGRectZero];

    for (NSUInteger i = 0; i < 3; i++) {
        CGSize size = CGSizeMake(72 - i * 16, 40 - i * 11);
        NSString *key = @(i).stringValue;
        [parallel addObject:[[JCFRectangle alloc] initWithID:key size:size color:colors[i]]];
        UIView *block = [[UIView alloc] initWithFrame:CGRectZero];
        block.backgroundColor = colors[i];
        [jobs addSubview:block];
        [nodes addObject:[JobsFrameNode leaf:block].byWidth(size.width)
                          .byHeight(size.height)];
    }

    JCFComponent *pure;
    JobsFrameNode *layout;
    if (mode == 0) {
        pure = [[JCFHStack alloc] initWithID:@"row" children:parallel spacing:8];
        layout = [JobsFrameNode row:nodes];
    } else if (mode == 1) {
        pure = [[JCFVStack alloc] initWithID:@"column" children:parallel spacing:8];
        layout = [JobsFrameNode column:nodes];
    } else {
        pure = [[JCFZStack alloc] initWithID:@"overlay" children:parallel];
        layout = [JobsFrameNode overlay:nodes];
    }

    // 两路先用相同可用空间独立求尺寸，预览缩放只影响显示。
    CGRect area = CGRectMake(0, 0, 300, 140);
    JCFComponentHostView *native = [[JCFComponentHostView alloc] initWithFrame:area];
    CGSize objective = [native update:pure availableSize:area.size transition:JCFImmediate()];
    layout.bySpacing(8).byAlign(JobsFrameAlignCenter).byJustify(JobsFrameJustifyCenter);
    CGSize independent = [layout measureIn:area.size];
    jobs.bounds = (CGRect){CGPointZero, independent};
    [layout updateInView:jobs safeArea:NO duration:0];

    NSArray *titles = @[@"OC", @"JobsFrameKit"];
    NSArray *views = @[native, jobs];
    CGSize sizes[] = {objective, independent};
    for (NSUInteger i = 0; i < views.count; i++) {
        UIView *preview = views[i];
        CGFloat ratio = MIN(1, MAX(1, width - 14) / MAX(1, sizes[i].width));
        preview.bounds = (CGRect){CGPointZero, sizes[i]};
        preview.center = CGPointMake(width * (i + 0.5), 101);
        preview.transform = CGAffineTransformMakeScale(ratio, ratio);
        [canvas addSubview:preview];
        TGOCPlace(canvas, titles[i], CGRectMake(i * width + 4, 8, width - 8, 30), -1);
        NSString *value = [NSString stringWithFormat:@"%.0f × %.0f", sizes[i].width, sizes[i].height];
        TGOCPlace(canvas, value, CGRectMake(i * width + 4, 163, width - 8, 29), -1);
    }
#if DEBUG
    NSCAssert(CGSizeEqualToSize(objective, independent), @"ComponentFlow size mismatch");
#endif
}
