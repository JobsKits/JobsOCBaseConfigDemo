//
//  Registry.m
//  TelegramOCKitDemo
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "Lab.h"

#import <TelegramOCComponentFlow/TelegramOCComponentFlow.h>
#import <TelegramOCDisplay/TelegramOCDisplay.h>
#import <TelegramOCSwiftSignalKit/TelegramOCSwiftSignalKit.h>
#import <TelegramOCSSignalKit/TelegramOCSSignalKit.h>
#import <TelegramOCMosaicLayout/TelegramOCMosaicLayout.h>
#import <TelegramOCMarkdown/TelegramOCMarkdown.h>
#import <TelegramOCAsyncDisplayKit/TelegramOCAsyncDisplayKit.h>
#import <TelegramOCCoreList/TelegramOCCoreList.h>
#import <TelegramOCMediaGrid/TelegramOCMediaGrid.h>
#import <TelegramOCGraphCore/TelegramOCGraphCore.h>
#import <TelegramOCEmoji/TelegramOCEmoji.h>
#import <TelegramOCMergeLists/TelegramOCMergeLists.h>
#import <TelegramOCAppBundle/TelegramOCAppBundle.h>
#import <TelegramOCAudioFeatureExtraction/TelegramOCAudioFeatureExtraction.h>
#import <TelegramOCBroadcastPlayback/TelegramOCBroadcastPlayback.h>
#import <TelegramOCChatListV2Model/TelegramOCChatListV2Model.h>
#import <TelegramOCChatNavigationButton/TelegramOCChatNavigationButton.h>
#import <TelegramOCChatOverscrollIslandLayout/TelegramOCChatOverscrollIslandLayout.h>
#import <TelegramOCChatSwipeToReplyRecognizer/TelegramOCChatSwipeToReplyRecognizer.h>
#import <TelegramOCDeviceProximity/TelegramOCDeviceProximity.h>
#import <TelegramOCDirectionalPanGesture/TelegramOCDirectionalPanGesture.h>
#import <TelegramOCFastBlur/TelegramOCFastBlur.h>
#import <TelegramOCGZip/TelegramOCGZip.h>
#import <TelegramOCHierarchyTrackingLayer/TelegramOCHierarchyTrackingLayer.h>
#import <TelegramOCHLSPlayback/TelegramOCHLSPlayback.h>
#import <TelegramOCImageBlur/TelegramOCImageBlur.h>
#import <TelegramOCMediaGridPhotoLibrary/TelegramOCMediaGridPhotoLibrary.h>
#import <TelegramOCMimeTypes/TelegramOCMimeTypes.h>
#import <TelegramOCMonotonicTime/TelegramOCMonotonicTime.h>
#import <TelegramOCMotionBake/TelegramOCMotionBake.h>
#import <TelegramOCNotificationsPresentationData/TelegramOCNotificationsPresentationData.h>
#import <TelegramOCNumberPluralizationForm/TelegramOCNumberPluralizationForm.h>
#import <TelegramOCObjCRuntimeUtils/TelegramOCObjCRuntimeUtils.h>
#import <TelegramOCPassRenderer/TelegramOCPassRenderer.h>
#import <TelegramOCProfileModel/TelegramOCProfileModel.h>
#import <TelegramOCProfileMusicAnalysis/TelegramOCProfileMusicAnalysis.h>
#import <TelegramOCRangeSet/TelegramOCRangeSet.h>
#import <TelegramOCReactionContextGeometry/TelegramOCReactionContextGeometry.h>
#import <TelegramOCRichTextEditorCore/TelegramOCRichTextEditorCore.h>
#import <TelegramOCRingBuffer/TelegramOCRingBuffer.h>
#import <TelegramOCRoundedRectWithTailPath/TelegramOCRoundedRectWithTailPath.h>
#import <TelegramOCSettingsModel/TelegramOCSettingsModel.h>
#import <TelegramOCShelfPack/TelegramOCShelfPack.h>
#import <TelegramOCSpeak/TelegramOCSpeak.h>
#import <TelegramOCStoryCaptionsModel/TelegramOCStoryCaptionsModel.h>
#import <TelegramOCStreamingTextReveal/TelegramOCStreamingTextReveal.h>
#import <TelegramOCStringTransliteration/TelegramOCStringTransliteration.h>
#import <TelegramOCSunrise/TelegramOCSunrise.h>
#import <TelegramOCSwipeToDismissGesture/TelegramOCSwipeToDismissGesture.h>
#import <TelegramOCTabSelectionRecognizer/TelegramOCTabSelectionRecognizer.h>
#import <TelegramOCTinyThumbnail/TelegramOCTinyThumbnail.h>
#import <TelegramOCTouchDownGesture/TelegramOCTouchDownGesture.h>
#import <TelegramOCTuples/TelegramOCTuples.h>
#import <TelegramOCUIKitRuntimeUtils/TelegramOCUIKitRuntimeUtils.h>
#import <TelegramOCUrlEscaping/TelegramOCUrlEscaping.h>
#import <TelegramOCWidgetCoreValues/TelegramOCWidgetCoreValues.h>
#import <TelegramOCWidgetItems/TelegramOCWidgetItems.h>

NSString *DemoKind(NSString *name) {
    static NSDictionary *kinds;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        kinds = @{
            @"ComponentFlow": @"ComponentFlowObjC + JobsFrameKitObjC · 原生对照",
            @"Display": @"Objective-C · 对照实现",
            @"SwiftSignalKit": @"SSignalKit · Objective-C 对照",
            @"SSignalKit": @"Objective-C · 原模块",
            @"MosaicLayout": @"MosaicLayoutObjC · 原生移植",
            @"Markdown": @"MarkdownObjC · 原生移植",
            @"AsyncDisplayKit": @"Objective-C · 原模块",
            @"CoreList": @"Objective-C · 对照实现",
            @"MediaGrid": @"Objective-C · 对照实现",
            @"GraphCore": @"Objective-C · 对照实现",
            @"Emoji": @"Objective-C · 对照实现",
            @"MergeLists": @"Objective-C · 对照实现",
            @"AppBundle": @"Objective-C · 原模块",
            @"AudioFeatureExtraction": @"Objective-C · 对照实现",
            @"BroadcastPlayback": @"Objective-C · 对照实现",
            @"ChatListV2Model": @"Objective-C · 对照实现",
            @"ChatNavigationButton": @"Objective-C · 对照实现",
            @"ChatOverscrollIslandLayout": @"Objective-C · 对照实现",
            @"ChatSwipeToReplyRecognizer": @"Objective-C · 对照实现",
            @"DeviceProximity": @"Objective-C · 原模块",
            @"DirectionalPanGesture": @"Objective-C · 对照实现",
            @"FastBlur": @"Objective-C · 原模块",
            @"GZip": @"Objective-C · 原模块",
            @"HierarchyTrackingLayer": @"Objective-C · 对照实现",
            @"HLSPlayback": @"Objective-C · 对照实现",
            @"ImageBlur": @"FastBlur · Objective-C 对照",
            @"MediaGridPhotoLibrary": @"Objective-C · 对照实现",
            @"MimeTypes": @"Objective-C · 原模块",
            @"MonotonicTime": @"Objective-C · 原模块",
            @"MotionBake": @"Objective-C · 对照实现",
            @"NotificationsPresentationData": @"Objective-C · 对照实现",
            @"NumberPluralizationForm": @"Objective-C · 原模块",
            @"ObjCRuntimeUtils": @"Objective-C · 原模块",
            @"PassRenderer": @"Objective-C · 对照实现",
            @"ProfileModel": @"Objective-C · 对照实现",
            @"ProfileMusicAnalysis": @"Objective-C · 对照实现",
            @"RangeSet": @"Objective-C · 对照实现",
            @"ReactionContextGeometry": @"Objective-C · 对照实现",
            @"RichTextEditorCore": @"Objective-C · 对照实现",
            @"RingBuffer": @"Objective-C · 原模块",
            @"RoundedRectWithTailPath": @"Objective-C · 对照实现",
            @"SettingsModel": @"Objective-C · 对照实现",
            @"ShelfPack": @"Objective-C · 原模块",
            @"Speak": @"Objective-C · 对照实现",
            @"StoryCaptionsModel": @"Objective-C · 对照实现",
            @"StreamingTextReveal": @"Objective-C · 对照实现",
            @"StringTransliteration": @"Objective-C · 原模块",
            @"Sunrise": @"Objective-C · 原模块",
            @"SwipeToDismissGesture": @"Objective-C · 对照实现",
            @"TabSelectionRecognizer": @"Objective-C · 对照实现",
            @"TinyThumbnail": @"Objective-C · 对照实现",
            @"TouchDownGesture": @"Objective-C · 对照实现",
            @"Tuples": @"Objective-C · 对照实现",
            @"UIKitRuntimeUtils": @"Objective-C · 原模块",
            @"UrlEscaping": @"Objective-C · 对照实现",
            @"WidgetCoreValues": @"Objective-C · 对照实现",
            @"WidgetItems": @"Objective-C · 对照实现"
        };
    });return kinds[name];
}

void Render(UIView *canvas, NSString *name, NSInteger mode) {
    if ([name isEqual:@"ComponentFlow"]) {
        DrawComponentFlow(canvas, mode);
        return;
    }
    if ([name isEqual:@"Display"]) {
        DrawDisplay(canvas, mode);
        return;
    }
    if ([name isEqual:@"SwiftSignalKit"]) {
        DrawSwiftSignalKit(canvas, mode);
        return;
    }
    if ([name isEqual:@"SSignalKit"]) {
        DrawSSignalKit(canvas, mode);
        return;
    }
    if ([name isEqual:@"MosaicLayout"]) {
        DrawMosaicLayout(canvas, mode);
        return;
    }
    if ([name isEqual:@"Markdown"]) {
        DrawMarkdown(canvas, mode);
        return;
    }
    if ([name isEqual:@"AsyncDisplayKit"]) {
        DrawAsyncDisplayKit(canvas, mode);
        return;
    }
    if ([name isEqual:@"CoreList"]) {
        DrawCoreList(canvas, mode);
        return;
    }
    if ([name isEqual:@"MediaGrid"]) {
        DrawMediaGrid(canvas, mode);
        return;
    }
    if ([name isEqual:@"GraphCore"]) {
        DrawGraphCore(canvas, mode);
        return;
    }
    if ([name isEqual:@"Emoji"]) {
        DrawEmoji(canvas, mode);
        return;
    }
    if ([name isEqual:@"MergeLists"]) {
        DrawMergeLists(canvas, mode);
        return;
    }
    if ([name isEqual:@"AppBundle"]) {
        DrawAppBundle(canvas, mode);
        return;
    }
    if ([name isEqual:@"AudioFeatureExtraction"]) {
        DrawAudioFeatureExtraction(canvas, mode);
        return;
    }
    if ([name isEqual:@"BroadcastPlayback"]) {
        DrawBroadcastPlayback(canvas, mode);
        return;
    }
    if ([name isEqual:@"ChatListV2Model"]) {
        DrawChatListV2Model(canvas, mode);
        return;
    }
    if ([name isEqual:@"ChatNavigationButton"]) {
        DrawChatNavigationButton(canvas, mode);
        return;
    }
    if ([name isEqual:@"ChatOverscrollIslandLayout"]) {
        DrawChatOverscrollIslandLayout(canvas, mode);
        return;
    }
    if ([name isEqual:@"ChatSwipeToReplyRecognizer"]) {
        DrawChatSwipeToReplyRecognizer(canvas, mode);
        return;
    }
    if ([name isEqual:@"DeviceProximity"]) {
        DrawDeviceProximity(canvas, mode);
        return;
    }
    if ([name isEqual:@"DirectionalPanGesture"]) {
        DrawDirectionalPanGesture(canvas, mode);
        return;
    }
    if ([name isEqual:@"FastBlur"]) {
        DrawFastBlur(canvas, mode);
        return;
    }
    if ([name isEqual:@"GZip"]) {
        DrawGZip(canvas, mode);
        return;
    }
    if ([name isEqual:@"HierarchyTrackingLayer"]) {
        DrawHierarchyTrackingLayer(canvas, mode);
        return;
    }
    if ([name isEqual:@"HLSPlayback"]) {
        DrawHLSPlayback(canvas, mode);
        return;
    }
    if ([name isEqual:@"ImageBlur"]) {
        DrawImageBlur(canvas, mode);
        return;
    }
    if ([name isEqual:@"MediaGridPhotoLibrary"]) {
        DrawMediaGridPhotoLibrary(canvas, mode);
        return;
    }
    if ([name isEqual:@"MimeTypes"]) {
        DrawMimeTypes(canvas, mode);
        return;
    }
    if ([name isEqual:@"MonotonicTime"]) {
        DrawMonotonicTime(canvas, mode);
        return;
    }
    if ([name isEqual:@"MotionBake"]) {
        DrawMotionBake(canvas, mode);
        return;
    }
    if ([name isEqual:@"NotificationsPresentationData"]) {
        DrawNotificationsPresentationData(canvas, mode);
        return;
    }
    if ([name isEqual:@"NumberPluralizationForm"]) {
        DrawNumberPluralizationForm(canvas, mode);
        return;
    }
    if ([name isEqual:@"ObjCRuntimeUtils"]) {
        DrawObjCRuntimeUtils(canvas, mode);
        return;
    }
    if ([name isEqual:@"PassRenderer"]) {
        DrawPassRenderer(canvas, mode);
        return;
    }
    if ([name isEqual:@"ProfileModel"]) {
        DrawProfileModel(canvas, mode);
        return;
    }
    if ([name isEqual:@"ProfileMusicAnalysis"]) {
        DrawProfileMusicAnalysis(canvas, mode);
        return;
    }
    if ([name isEqual:@"RangeSet"]) {
        DrawRangeSet(canvas, mode);
        return;
    }
    if ([name isEqual:@"ReactionContextGeometry"]) {
        DrawReactionContextGeometry(canvas, mode);
        return;
    }
    if ([name isEqual:@"RichTextEditorCore"]) {
        DrawRichTextEditorCore(canvas, mode);
        return;
    }
    if ([name isEqual:@"RingBuffer"]) {
        DrawRingBuffer(canvas, mode);
        return;
    }
    if ([name isEqual:@"RoundedRectWithTailPath"]) {
        DrawRoundedRectWithTailPath(canvas, mode);
        return;
    }
    if ([name isEqual:@"SettingsModel"]) {
        DrawSettingsModel(canvas, mode);
        return;
    }
    if ([name isEqual:@"ShelfPack"]) {
        DrawShelfPack(canvas, mode);
        return;
    }
    if ([name isEqual:@"Speak"]) {
        DrawSpeak(canvas, mode);
        return;
    }
    if ([name isEqual:@"StoryCaptionsModel"]) {
        DrawStoryCaptionsModel(canvas, mode);
        return;
    }
    if ([name isEqual:@"StreamingTextReveal"]) {
        DrawStreamingTextReveal(canvas, mode);
        return;
    }
    if ([name isEqual:@"StringTransliteration"]) {
        DrawStringTransliteration(canvas, mode);
        return;
    }
    if ([name isEqual:@"Sunrise"]) {
        DrawSunrise(canvas, mode);
        return;
    }
    if ([name isEqual:@"SwipeToDismissGesture"]) {
        DrawSwipeToDismissGesture(canvas, mode);
        return;
    }
    if ([name isEqual:@"TabSelectionRecognizer"]) {
        DrawTabSelectionRecognizer(canvas, mode);
        return;
    }
    if ([name isEqual:@"TinyThumbnail"]) {
        DrawTinyThumbnail(canvas, mode);
        return;
    }
    if ([name isEqual:@"TouchDownGesture"]) {
        DrawTouchDownGesture(canvas, mode);
        return;
    }
    if ([name isEqual:@"Tuples"]) {
        DrawTuples(canvas, mode);
        return;
    }
    if ([name isEqual:@"UIKitRuntimeUtils"]) {
        DrawUIKitRuntimeUtils(canvas, mode);
        return;
    }
    if ([name isEqual:@"UrlEscaping"]) {
        DrawUrlEscaping(canvas, mode);
        return;
    }
    if ([name isEqual:@"WidgetCoreValues"]) {
        DrawWidgetCoreValues(canvas, mode);
        return;
    }
    if ([name isEqual:@"WidgetItems"]) {
        DrawWidgetItems(canvas, mode);
        return;
    }
}

void RunChecks(void) {
#if DEBUG
    NSUInteger total = 0;
    for (NSDictionary *item in Catalog()) {
        NSString *name = item[@"name"];
        if (!DemoKind(name)) {
            continue;
        }
        for (NSInteger mode = 0; mode < 3; mode++) {
            @autoreleasepool {
                NSLog(@"Checking %@ %ld", name, (long)mode);
                UIView *host = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 336, 202)];
                Render(host, name, mode);
                NSCAssert(host.subviews.count > 0, @"Empty preview %@", name);
                [host layoutIfNeeded];
                total++;
            }
        }
    }
    NSCAssert(total == 171, @"Unexpected demo count");
    NSLog(@"LabChecks complete %lu", (unsigned long)total);
#endif
}
