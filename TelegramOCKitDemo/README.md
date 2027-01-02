# TelegramOCKitDemo

[![iOS](https://img.shields.io/badge/iOS-15%2B-blue)](https://developer.apple.com/ios/) [![CocoaPods](https://img.shields.io/badge/Pod-local-c73a3a)](https://cocoapods.org/)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

[toc]

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：82（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

**Objective-C · UIKit · iOS 15+**　57 个示例分为 15 个原版调用、3 个原生移植和 39 个独立对照。另外有 1 个共用的 [TelegramOCSupport](../TelegramOCKit/_Support/README.md)，不计入演示数量。

[打开官网](./.官网/index.html) · [组件概览](../TelegramOCKit/README.md) · [演示说明](./README.md) · [依赖入口](./Podfile.deps) · [固定上游版本](https://github.com/TelegramMessenger/Telegram-iOS/tree/4334a025cfdfcbf10ed5d98d5f07914797e7c19f) · [Apple UIKit](https://developer.apple.com/documentation/uikit)

## 一、启动与核对 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

在仓库根目录运行以下命令。安装只使用演示工程自己的 [Podfile](./Podfile) 和锁文件，原工程的 Pods 保持独立。

```sh
(cd TelegramOCKitDemo && pod install --deployment)
open 项目入口/JobsOCWithTelegram.xcworkspace
```

选择 `TelegramOCKitDemo` Scheme 与 iOS 15 或更新的运行目标。只看演示时，也可单独打开 `项目入口/TelegramOCKitDemo入口/TelegramOCKitDemo.xcworkspace`。在列表中搜索 `ComponentFlow`，依次选择横排、竖排、叠放，比较 184 × 40、72 × 103 和 72 × 40 点的内容尺寸。然后用 `MosaicLayout` 比较 2 至 4 张图的拼图排布。

在启动参数中加入 `-LabChecks YES` 遍历 57 个入口的三个选项。iPad 可加 `-LabModule MosaicLayout` 直接定位，或以 `-LabFlow YES` 检查典型导航流程。 自动扫描不覆盖手势触摸、系统权限与真机传感器行为。

## 二、结构与隔离 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

原名用于查找目录，Pod 和公开头加 TelegramOC 前缀。Core/Upstream 保留收录的原始实现。移植位于相应 Core 子目录。独立对照只复现选定行为。 组件站图谱只读取当前 Kit 的本地 Podspec 直接依赖及其反向关系。上游构建边另列于组件页。独立 Demo 不依赖另一语言的 Kit 或原业务 Pods。

```mermaid
flowchart TD
    W["JobsOCWithTelegram.xcworkspace"] --> A["原应用与原 Pods"]
    W --> B["TelegramOCKitDemo"]
    B --> C["演示 Podfile 与锁文件"]
    C --> D["TelegramOCKit"]
    D --> E["本地组件与样本"]
```

在仓库根可执行 `./bazelw build //TelegramBazel:assemble`。该入口与原有应用构建分开。网页使用离线目录和本地脚本，只模拟选择和展示流程，不在浏览器执行原生代码。网页只在本机保存主题与语言偏好。

## 三、57 个演示入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 原名与说明 | 模式 | Pod 官网 | 演示源码 |
| --- | --- | --- | --- |
| [AppBundle](../TelegramOCKit/AppBundle/README.md) | 原版调用 | [TelegramOCAppBundle](../TelegramOCKit/AppBundle/.官网/index.html) | [DrawAppBundle](../TelegramOCKit/AppBundle/Core/AppBundleDemo.m) |
| [AsyncDisplayKit](../TelegramOCKit/AsyncDisplayKit/README.md) | 原版调用 | [TelegramOCAsyncDisplayKit](../TelegramOCKit/AsyncDisplayKit/.官网/index.html) | [DrawAsyncDisplayKit](../TelegramOCKit/AsyncDisplayKit/Core/AsyncDisplayKitDemo.m) |
| [AudioFeatureExtraction](../TelegramOCKit/AudioFeatureExtraction/README.md) | 独立对照 | [TelegramOCAudioFeatureExtraction](../TelegramOCKit/AudioFeatureExtraction/.官网/index.html) | [DrawAudioFeatureExtraction](../TelegramOCKit/AudioFeatureExtraction/Core/AudioFeatureExtractionDemo.m) |
| [BroadcastPlayback](../TelegramOCKit/BroadcastPlayback/README.md) | 独立对照 | [TelegramOCBroadcastPlayback](../TelegramOCKit/BroadcastPlayback/.官网/index.html) | [DrawBroadcastPlayback](../TelegramOCKit/BroadcastPlayback/Core/BroadcastPlaybackDemo.m) |
| [ChatListV2Model](../TelegramOCKit/ChatListV2Model/README.md) | 独立对照 | [TelegramOCChatListV2Model](../TelegramOCKit/ChatListV2Model/.官网/index.html) | [DrawChatListV2Model](../TelegramOCKit/ChatListV2Model/Core/ChatListV2ModelDemo.m) |
| [ChatNavigationButton](../TelegramOCKit/ChatNavigationButton/README.md) | 独立对照 | [TelegramOCChatNavigationButton](../TelegramOCKit/ChatNavigationButton/.官网/index.html) | [DrawChatNavigationButton](../TelegramOCKit/ChatNavigationButton/Core/ChatNavigationButtonDemo.m) |
| [ChatOverscrollIslandLayout](../TelegramOCKit/ChatOverscrollIslandLayout/README.md) | 独立对照 | [TelegramOCChatOverscrollIslandLayout](../TelegramOCKit/ChatOverscrollIslandLayout/.官网/index.html) | [DrawChatOverscrollIslandLayout](../TelegramOCKit/ChatOverscrollIslandLayout/Core/ChatOverscrollIslandLayoutDemo.m) |
| [ChatSwipeToReplyRecognizer](../TelegramOCKit/ChatSwipeToReplyRecognizer/README.md) | 独立对照 | [TelegramOCChatSwipeToReplyRecognizer](../TelegramOCKit/ChatSwipeToReplyRecognizer/.官网/index.html) | [DrawChatSwipeToReplyRecognizer](../TelegramOCKit/ChatSwipeToReplyRecognizer/Core/ChatSwipeToReplyRecognizerDemo.m) |
| [ComponentFlow](../TelegramOCKit/ComponentFlow/README.md) | 原生移植 | [TelegramOCComponentFlow](../TelegramOCKit/ComponentFlow/.官网/index.html) | [DrawComponentFlow](../TelegramOCKit/ComponentFlow/Core/ComponentFlowDemo.m) |
| [CoreList](../TelegramOCKit/CoreList/README.md) | 独立对照 | [TelegramOCCoreList](../TelegramOCKit/CoreList/.官网/index.html) | [DrawCoreList](../TelegramOCKit/CoreList/Core/CoreListDemo.m) |
| [DeviceProximity](../TelegramOCKit/DeviceProximity/README.md) | 原版调用 | [TelegramOCDeviceProximity](../TelegramOCKit/DeviceProximity/.官网/index.html) | [DrawDeviceProximity](../TelegramOCKit/DeviceProximity/Core/DeviceProximityDemo.m) |
| [DirectionalPanGesture](../TelegramOCKit/DirectionalPanGesture/README.md) | 独立对照 | [TelegramOCDirectionalPanGesture](../TelegramOCKit/DirectionalPanGesture/.官网/index.html) | [DrawDirectionalPanGesture](../TelegramOCKit/DirectionalPanGesture/Core/DirectionalPanGestureDemo.m) |
| [Display](../TelegramOCKit/Display/README.md) | 独立对照 | [TelegramOCDisplay](../TelegramOCKit/Display/.官网/index.html) | [DrawDisplay](../TelegramOCKit/Display/Core/DisplayDemo.m) |
| [Emoji](../TelegramOCKit/Emoji/README.md) | 独立对照 | [TelegramOCEmoji](../TelegramOCKit/Emoji/.官网/index.html) | [DrawEmoji](../TelegramOCKit/Emoji/Core/EmojiDemo.m) |
| [FastBlur](../TelegramOCKit/FastBlur/README.md) | 原版调用 | [TelegramOCFastBlur](../TelegramOCKit/FastBlur/.官网/index.html) | [DrawFastBlur](../TelegramOCKit/FastBlur/Core/FastBlurDemo.m) |
| [GZip](../TelegramOCKit/GZip/README.md) | 原版调用 | [TelegramOCGZip](../TelegramOCKit/GZip/.官网/index.html) | [DrawGZip](../TelegramOCKit/GZip/Core/GZipDemo.m) |
| [GraphCore](../TelegramOCKit/GraphCore/README.md) | 独立对照 | [TelegramOCGraphCore](../TelegramOCKit/GraphCore/.官网/index.html) | [DrawGraphCore](../TelegramOCKit/GraphCore/Core/GraphCoreDemo.m) |
| [HLSPlayback](../TelegramOCKit/HLSPlayback/README.md) | 独立对照 | [TelegramOCHLSPlayback](../TelegramOCKit/HLSPlayback/.官网/index.html) | [DrawHLSPlayback](../TelegramOCKit/HLSPlayback/Core/HLSPlaybackDemo.m) |
| [HierarchyTrackingLayer](../TelegramOCKit/HierarchyTrackingLayer/README.md) | 独立对照 | [TelegramOCHierarchyTrackingLayer](../TelegramOCKit/HierarchyTrackingLayer/.官网/index.html) | [DrawHierarchyTrackingLayer](../TelegramOCKit/HierarchyTrackingLayer/Core/HierarchyTrackingLayerDemo.m) |
| [ImageBlur](../TelegramOCKit/ImageBlur/README.md) | 独立对照 | [TelegramOCImageBlur](../TelegramOCKit/ImageBlur/.官网/index.html) | [DrawImageBlur](../TelegramOCKit/ImageBlur/Core/ImageBlurDemo.m) |
| [Markdown](../TelegramOCKit/Markdown/README.md) | 原生移植 | [TelegramOCMarkdown](../TelegramOCKit/Markdown/.官网/index.html) | [DrawMarkdown](../TelegramOCKit/Markdown/Core/MarkdownDemo.m) |
| [MediaGrid](../TelegramOCKit/MediaGrid/README.md) | 独立对照 | [TelegramOCMediaGrid](../TelegramOCKit/MediaGrid/.官网/index.html) | [DrawMediaGrid](../TelegramOCKit/MediaGrid/Core/MediaGridDemo.m) |
| [MediaGridPhotoLibrary](../TelegramOCKit/MediaGridPhotoLibrary/README.md) | 独立对照 | [TelegramOCMediaGridPhotoLibrary](../TelegramOCKit/MediaGridPhotoLibrary/.官网/index.html) | [DrawMediaGridPhotoLibrary](../TelegramOCKit/MediaGridPhotoLibrary/Core/MediaGridPhotoLibraryDemo.m) |
| [MergeLists](../TelegramOCKit/MergeLists/README.md) | 独立对照 | [TelegramOCMergeLists](../TelegramOCKit/MergeLists/.官网/index.html) | [DrawMergeLists](../TelegramOCKit/MergeLists/Core/MergeListsDemo.m) |
| [MimeTypes](../TelegramOCKit/MimeTypes/README.md) | 原版调用 | [TelegramOCMimeTypes](../TelegramOCKit/MimeTypes/.官网/index.html) | [DrawMimeTypes](../TelegramOCKit/MimeTypes/Core/MimeTypesDemo.m) |
| [MonotonicTime](../TelegramOCKit/MonotonicTime/README.md) | 原版调用 | [TelegramOCMonotonicTime](../TelegramOCKit/MonotonicTime/.官网/index.html) | [DrawMonotonicTime](../TelegramOCKit/MonotonicTime/Core/MonotonicTimeDemo.m) |
| [MosaicLayout](../TelegramOCKit/MosaicLayout/README.md) | 原生移植 | [TelegramOCMosaicLayout](../TelegramOCKit/MosaicLayout/.官网/index.html) | [DrawMosaicLayout](../TelegramOCKit/MosaicLayout/Core/MosaicLayoutDemo.m) |
| [MotionBake](../TelegramOCKit/MotionBake/README.md) | 独立对照 | [TelegramOCMotionBake](../TelegramOCKit/MotionBake/.官网/index.html) | [DrawMotionBake](../TelegramOCKit/MotionBake/Core/MotionBakeDemo.m) |
| [NotificationsPresentationData](../TelegramOCKit/NotificationsPresentationData/README.md) | 独立对照 | [TelegramOCNotificationsPresentationData](../TelegramOCKit/NotificationsPresentationData/.官网/index.html) | [DrawNotificationsPresentationData](../TelegramOCKit/NotificationsPresentationData/Core/NotificationsPresentationDataDemo.m) |
| [NumberPluralizationForm](../TelegramOCKit/NumberPluralizationForm/README.md) | 原版调用 | [TelegramOCNumberPluralizationForm](../TelegramOCKit/NumberPluralizationForm/.官网/index.html) | [DrawNumberPluralizationForm](../TelegramOCKit/NumberPluralizationForm/Core/NumberPluralizationFormDemo.m) |
| [ObjCRuntimeUtils](../TelegramOCKit/ObjCRuntimeUtils/README.md) | 原版调用 | [TelegramOCObjCRuntimeUtils](../TelegramOCKit/ObjCRuntimeUtils/.官网/index.html) | [DrawObjCRuntimeUtils](../TelegramOCKit/ObjCRuntimeUtils/Core/ObjCRuntimeUtilsDemo.m) |
| [PassRenderer](../TelegramOCKit/PassRenderer/README.md) | 独立对照 | [TelegramOCPassRenderer](../TelegramOCKit/PassRenderer/.官网/index.html) | [DrawPassRenderer](../TelegramOCKit/PassRenderer/Core/PassRendererDemo.m) |
| [ProfileModel](../TelegramOCKit/ProfileModel/README.md) | 独立对照 | [TelegramOCProfileModel](../TelegramOCKit/ProfileModel/.官网/index.html) | [DrawProfileModel](../TelegramOCKit/ProfileModel/Core/ProfileModelDemo.m) |
| [ProfileMusicAnalysis](../TelegramOCKit/ProfileMusicAnalysis/README.md) | 独立对照 | [TelegramOCProfileMusicAnalysis](../TelegramOCKit/ProfileMusicAnalysis/.官网/index.html) | [DrawProfileMusicAnalysis](../TelegramOCKit/ProfileMusicAnalysis/Core/ProfileMusicAnalysisDemo.m) |
| [RangeSet](../TelegramOCKit/RangeSet/README.md) | 独立对照 | [TelegramOCRangeSet](../TelegramOCKit/RangeSet/.官网/index.html) | [DrawRangeSet](../TelegramOCKit/RangeSet/Core/RangeSetDemo.m) |
| [ReactionContextGeometry](../TelegramOCKit/ReactionContextGeometry/README.md) | 独立对照 | [TelegramOCReactionContextGeometry](../TelegramOCKit/ReactionContextGeometry/.官网/index.html) | [DrawReactionContextGeometry](../TelegramOCKit/ReactionContextGeometry/Core/ReactionContextGeometryDemo.m) |
| [RichTextEditorCore](../TelegramOCKit/RichTextEditorCore/README.md) | 独立对照 | [TelegramOCRichTextEditorCore](../TelegramOCKit/RichTextEditorCore/.官网/index.html) | [DrawRichTextEditorCore](../TelegramOCKit/RichTextEditorCore/Core/RichTextEditorCoreDemo.m) |
| [RingBuffer](../TelegramOCKit/RingBuffer/README.md) | 原版调用 | [TelegramOCRingBuffer](../TelegramOCKit/RingBuffer/.官网/index.html) | [DrawRingBuffer](../TelegramOCKit/RingBuffer/Core/RingBufferDemo.m) |
| [RoundedRectWithTailPath](../TelegramOCKit/RoundedRectWithTailPath/README.md) | 独立对照 | [TelegramOCRoundedRectWithTailPath](../TelegramOCKit/RoundedRectWithTailPath/.官网/index.html) | [DrawRoundedRectWithTailPath](../TelegramOCKit/RoundedRectWithTailPath/Core/RoundedRectWithTailPathDemo.m) |
| [SSignalKit](../TelegramOCKit/SSignalKit/README.md) | 原版调用 | [TelegramOCSSignalKit](../TelegramOCKit/SSignalKit/.官网/index.html) | [DrawSSignalKit](../TelegramOCKit/SSignalKit/Core/SSignalKitDemo.m) |
| [SettingsModel](../TelegramOCKit/SettingsModel/README.md) | 独立对照 | [TelegramOCSettingsModel](../TelegramOCKit/SettingsModel/.官网/index.html) | [DrawSettingsModel](../TelegramOCKit/SettingsModel/Core/SettingsModelDemo.m) |
| [ShelfPack](../TelegramOCKit/ShelfPack/README.md) | 原版调用 | [TelegramOCShelfPack](../TelegramOCKit/ShelfPack/.官网/index.html) | [DrawShelfPack](../TelegramOCKit/ShelfPack/Core/ShelfPackDemo.m) |
| [Speak](../TelegramOCKit/Speak/README.md) | 独立对照 | [TelegramOCSpeak](../TelegramOCKit/Speak/.官网/index.html) | [DrawSpeak](../TelegramOCKit/Speak/Core/SpeakDemo.m) |
| [StoryCaptionsModel](../TelegramOCKit/StoryCaptionsModel/README.md) | 独立对照 | [TelegramOCStoryCaptionsModel](../TelegramOCKit/StoryCaptionsModel/.官网/index.html) | [DrawStoryCaptionsModel](../TelegramOCKit/StoryCaptionsModel/Core/StoryCaptionsModelDemo.m) |
| [StreamingTextReveal](../TelegramOCKit/StreamingTextReveal/README.md) | 独立对照 | [TelegramOCStreamingTextReveal](../TelegramOCKit/StreamingTextReveal/.官网/index.html) | [DrawStreamingTextReveal](../TelegramOCKit/StreamingTextReveal/Core/StreamingTextRevealDemo.m) |
| [StringTransliteration](../TelegramOCKit/StringTransliteration/README.md) | 原版调用 | [TelegramOCStringTransliteration](../TelegramOCKit/StringTransliteration/.官网/index.html) | [DrawStringTransliteration](../TelegramOCKit/StringTransliteration/Core/StringTransliterationDemo.m) |
| [Sunrise](../TelegramOCKit/Sunrise/README.md) | 原版调用 | [TelegramOCSunrise](../TelegramOCKit/Sunrise/.官网/index.html) | [DrawSunrise](../TelegramOCKit/Sunrise/Core/SunriseDemo.m) |
| [SwiftSignalKit](../TelegramOCKit/SwiftSignalKit/README.md) | 独立对照 | [TelegramOCSwiftSignalKit](../TelegramOCKit/SwiftSignalKit/.官网/index.html) | [DrawSwiftSignalKit](../TelegramOCKit/SwiftSignalKit/Core/SwiftSignalKitDemo.m) |
| [SwipeToDismissGesture](../TelegramOCKit/SwipeToDismissGesture/README.md) | 独立对照 | [TelegramOCSwipeToDismissGesture](../TelegramOCKit/SwipeToDismissGesture/.官网/index.html) | [DrawSwipeToDismissGesture](../TelegramOCKit/SwipeToDismissGesture/Core/SwipeToDismissGestureDemo.m) |
| [TabSelectionRecognizer](../TelegramOCKit/TabSelectionRecognizer/README.md) | 独立对照 | [TelegramOCTabSelectionRecognizer](../TelegramOCKit/TabSelectionRecognizer/.官网/index.html) | [DrawTabSelectionRecognizer](../TelegramOCKit/TabSelectionRecognizer/Core/TabSelectionRecognizerDemo.m) |
| [TinyThumbnail](../TelegramOCKit/TinyThumbnail/README.md) | 独立对照 | [TelegramOCTinyThumbnail](../TelegramOCKit/TinyThumbnail/.官网/index.html) | [DrawTinyThumbnail](../TelegramOCKit/TinyThumbnail/Core/TinyThumbnailDemo.m) |
| [TouchDownGesture](../TelegramOCKit/TouchDownGesture/README.md) | 独立对照 | [TelegramOCTouchDownGesture](../TelegramOCKit/TouchDownGesture/.官网/index.html) | [DrawTouchDownGesture](../TelegramOCKit/TouchDownGesture/Core/TouchDownGestureDemo.m) |
| [Tuples](../TelegramOCKit/Tuples/README.md) | 独立对照 | [TelegramOCTuples](../TelegramOCKit/Tuples/.官网/index.html) | [DrawTuples](../TelegramOCKit/Tuples/Core/TuplesDemo.m) |
| [UIKitRuntimeUtils](../TelegramOCKit/UIKitRuntimeUtils/README.md) | 原版调用 | [TelegramOCUIKitRuntimeUtils](../TelegramOCKit/UIKitRuntimeUtils/.官网/index.html) | [DrawUIKitRuntimeUtils](../TelegramOCKit/UIKitRuntimeUtils/Core/UIKitRuntimeUtilsDemo.m) |
| [UrlEscaping](../TelegramOCKit/UrlEscaping/README.md) | 独立对照 | [TelegramOCUrlEscaping](../TelegramOCKit/UrlEscaping/.官网/index.html) | [DrawUrlEscaping](../TelegramOCKit/UrlEscaping/Core/UrlEscapingDemo.m) |
| [WidgetCoreValues](../TelegramOCKit/WidgetCoreValues/README.md) | 独立对照 | [TelegramOCWidgetCoreValues](../TelegramOCKit/WidgetCoreValues/.官网/index.html) | [DrawWidgetCoreValues](../TelegramOCKit/WidgetCoreValues/Core/WidgetCoreValuesDemo.m) |
| [WidgetItems](../TelegramOCKit/WidgetItems/README.md) | 独立对照 | [TelegramOCWidgetItems](../TelegramOCKit/WidgetItems/.官网/index.html) | [DrawWidgetItems](../TelegramOCKit/WidgetItems/Core/WidgetItemsDemo.m) |

## 四、验证范围 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

如需发布离线站，可从仓库根目录运行 `node TelegramOCKit/export.mjs ./dist`。脚本只导出当前 Kit 和 Demo 的站点及说明，生成的入口为 `dist/TelegramOCKit/site/index.html`，不复制源码、Pods 或构建目录。

2027 年 1 月 1 日，iPad 模拟器 iOS 27.3 的 arm64 Debug 构建通过，57 × 3 档均渲染出非空内容。搜索、切换模式、展开示例和依赖导航由应用自检覆盖。空缓存、含空格路径及无网络条件下安装验证通过。未验证真机环境及所有触摸交互。 每项的接入依据和未覆盖范围见相应说明。上游代码、第三方分支与移植实现保留各自作者和许可，分发前请按实际依赖逐项复核。

<a id="🔚" href="#前言" style="font-size:17px; color:green;"><b>🔼 返回前言</b></a>
