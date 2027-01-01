# TelegramOCProfileMusicAnalysis

[![iOS](https://img.shields.io/badge/iOS-15%2B-blue)](https://developer.apple.com/ios/) [![CocoaPods](https://img.shields.io/badge/Pod-1.0.0-c73a3a)](https://cocoapods.org/)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

[toc]

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：30（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

**独立对照 · 音频分析**　将资料页音乐转换为按时间采样的节拍强度，供头像和背景跟随音乐变化。

[本组件官网](./.官网/index.html) · [组件目录](../README.md) · [运行演示](../../TelegramOCKitDemo/README.md) · [Apple 开发文档](https://developer.apple.com/documentation/avfaudio) · [上游声明与行号](https://github.com/TelegramMessenger/Telegram-iOS/blob/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/TelegramUI/Components/PeerInfo/ProfileMusicAnalysis/Sources/ProfileMusicAnalysis.swift#L168) · [上游构建规则](https://github.com/TelegramMessenger/Telegram-iOS/blob/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/TelegramUI/Components/PeerInfo/ProfileMusicAnalysis/BUILD#L8)

## 一、用法和输入 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

OC 对照，按不同窗口宽度计算并展示峰值。 本地包展示独立的 Objective-C 对照用例。上游机制仅供阅读，当前调用不执行同名 Swift 模块。

在目录搜索 `ProfileMusicAnalysis`，打开后从左到右选择三档。 A `step 1`、B `step 2`、C `step 4`。[演示实现](../../TelegramOCKit/ProfileMusicAnalysis/Core/ProfileMusicAnalysisDemo.m) · [本地源码](../../TelegramOCKit/ProfileMusicAnalysis/Core/TelegramOCProfileMusicAnalysis.h)

将以下内容视为独立演示工程 [Podfile](../../TelegramOCKitDemo/Podfile) 中与本例有关的本地依赖摘录。路径以该文件为基准，已声明的项不用重复添加。最低 iOS 15.0，本地 Pod 版本 `1.0.0`。

```ruby
pod 'TelegramOCSupport', :path => '../TelegramOCKit/_Support'
pod 'TelegramOCProfileMusicAnalysis', :path => '../TelegramOCKit/ProfileMusicAnalysis'
```

将导入语句放到实现文件头部，在控制器主线程调用绘制入口。每次切换用例先清空旧画布。

```objc
#import <TelegramOCProfileMusicAnalysis/TelegramOCProfileMusicAnalysis.h>

UIView *canvas = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, 230)];
[self.view addSubview:canvas];
DrawProfileMusicAnalysis(canvas, 0);
```

## 二、结构和原理 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[Podspec](./TelegramOCProfileMusicAnalysis.podspec) · [源码目录](./Core/) · [许可文件](./LICENSE)

| 本地依赖关系 | 去向 |
| --- | --- |
| 直接依赖 | [TelegramOCSupport](../_Support/.官网/index.html) |
| 引用本库的本地 Pod | 无 |

```mermaid
flowchart LR
    A["TelegramOCKitDemo"] --> B["DrawProfileMusicAnalysis"]
    B --> C["TelegramOCProfileMusicAnalysis"]
    C --> D0["TelegramOCSupport"]
```

上游库目标 `//submodules/TelegramUI/Components/PeerInfo/ProfileMusicAnalysis:ProfileMusicAnalysis` 的直接库依赖为`AudioFeatureExtraction`。本地安装以 Podspec 为准，源码路径保留在[上游文件](https://github.com/TelegramMessenger/Telegram-iOS/blob/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/TelegramUI/Components/PeerInfo/ProfileMusicAnalysis/Sources/ProfileMusicAnalysis.swift#L168)。

ProfileBeatMath 从起音包络估计节奏间隔并拟合节拍，ProfileMusicAnalysis 提供时间采样，ProfileMusicLiveAnalysis 接收渐进输入并更新节拍网格。

## 三、工程评价与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

已有 AudioFeatureExtraction 时可直接衔接特征帧。弱节奏或频繁变速的音乐可能难以稳定对齐，适合作为视觉提示，关键时序仍应以播放器为准。

接入证据 80/100。源码与入口可定位、依赖可解析、演示工程可构建、模拟器扫描通过，各计 20 分。真机联验的 20 分保留。评分仅衡量本次接入验证范围。 2027 年 1 月 1 日，iPad 模拟器 iOS 27.3 的 arm64 Debug 构建通过，57 × 3 档均渲染出非空内容。搜索、切换模式、展开示例和依赖导航由应用自检覆盖。空缓存、含空格路径及无网络条件下安装验证通过。未验证真机环境及所有触摸交互。 运行原生示例需在 `TelegramOCKitDemo` 中选择对应模式。复测方式见[演示入口](../../TelegramOCKitDemo/README.md)。公开分发前须按文件核对作者与许可。

<a id="🔚" href="#前言" style="font-size:17px; color:green;"><b>🔼 返回前言</b></a>
