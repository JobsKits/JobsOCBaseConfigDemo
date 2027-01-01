# TelegramOCUIKitRuntimeUtils

[![iOS](https://img.shields.io/badge/iOS-15%2B-blue)](https://developer.apple.com/ios/) [![CocoaPods](https://img.shields.io/badge/Pod-1.0.0-c73a3a)](https://cocoapods.org/)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

[toc]

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：34（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

**原版调用 · 界面基础**　把图层圆角、弹簧动画采样和键盘相关的 UIKit 细节集中在底层工具中。

[本组件官网](./.官网/index.html) · [组件目录](../README.md) · [运行演示](../../TelegramOCKitDemo/README.md) · [Apple 开发文档](https://developer.apple.com/documentation/uikit) · [上游声明与行号](https://github.com/TelegramMessenger/Telegram-iOS/blob/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/UIKitRuntimeUtils/Source/UIKitRuntimeUtils/NSBag.m#L3) · [上游构建规则](https://github.com/TelegramMessenger/Telegram-iOS/blob/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/UIKitRuntimeUtils/BUILD#L4)

## 一、用法和输入 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

原生 OC 通过 NSBag 注册、移除并遍历对象。 本地包包含上游源码。演示覆盖下面列出的调用路径，其他能力需另行验证。

在目录搜索 `UIKitRuntimeUtils`，打开后从左到右选择三档。 A `−A`、B `−B`、C `−C`。[演示实现](../../TelegramOCKit/UIKitRuntimeUtils/Core/UIKitRuntimeUtilsDemo.m) · [本地源码](../../TelegramOCKit/UIKitRuntimeUtils/Core/Upstream/Source/UIKitRuntimeUtils/NSBag.m)

将以下内容视为独立演示工程 [Podfile](../../TelegramOCKitDemo/Podfile) 中与本例有关的本地依赖摘录。路径以该文件为基准，已声明的项不用重复添加。最低 iOS 15.0，本地 Pod 版本 `1.0.0`。

```ruby
pod 'TelegramOCObjCRuntimeUtils', :path => '../TelegramOCKit/ObjCRuntimeUtils'
pod 'TelegramOCAsyncDisplayKit', :path => '../TelegramOCKit/AsyncDisplayKit'
pod 'TelegramOCSupport', :path => '../TelegramOCKit/_Support'
pod 'TelegramOCUIKitRuntimeUtils', :path => '../TelegramOCKit/UIKitRuntimeUtils'
```

将导入语句放到实现文件头部，在控制器主线程调用绘制入口。每次切换用例先清空旧画布。

```objc
#import <TelegramOCUIKitRuntimeUtils/TelegramOCUIKitRuntimeUtils.h>

UIView *canvas = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, 230)];
[self.view addSubview:canvas];
DrawUIKitRuntimeUtils(canvas, 0);
```

## 二、结构和原理 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[Podspec](./TelegramOCUIKitRuntimeUtils.podspec) · [源码目录](./Core/) · [许可文件](./COPYING)

| 本地依赖关系 | 去向 |
| --- | --- |
| 直接依赖 | [TelegramOCSupport](../_Support/.官网/index.html)、[TelegramOCAsyncDisplayKit](../AsyncDisplayKit/.官网/index.html)、[TelegramOCObjCRuntimeUtils](../ObjCRuntimeUtils/.官网/index.html) |
| 引用本库的本地 Pod | 无 |

```mermaid
flowchart LR
    A["TelegramOCKitDemo"] --> B["DrawUIKitRuntimeUtils"]
    B --> C["TelegramOCUIKitRuntimeUtils"]
    C --> D0["TelegramOCSupport"]
    C --> D1["TelegramOCAsyncDisplayKit"]
    C --> D2["TelegramOCObjCRuntimeUtils"]
```

上游库目标 `//submodules/UIKitRuntimeUtils:UIKitRuntimeUtils` 的直接库依赖为`AsyncDisplayKit`、`ObjCRuntimeUtils`。本地安装以 Podspec 为准，源码路径保留在[上游文件](https://github.com/TelegramMessenger/Telegram-iOS/blob/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/UIKitRuntimeUtils/Source/UIKitRuntimeUtils/NSBag.m#L3)。

applySmoothRoundedCornersImpl 接收图层，springAnimationValueAtImpl 查询给定时间点的动画值，applyKeyboardAutocorrection 处理文本视图的自动更正。

## 三、工程评价与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

便于沿调用链定位视觉效果的底层差异。部分实现依赖运行时查找和系统内部行为，发布前应逐项确认平台支持范围并准备降级显示。

接入证据 80/100。源码与入口可定位、依赖可解析、演示工程可构建、模拟器扫描通过，各计 20 分。真机联验的 20 分保留。评分仅衡量本次接入验证范围。 2027 年 1 月 1 日，iPad 模拟器 iOS 27.3 的 arm64 Debug 构建通过，57 × 3 档均渲染出非空内容。搜索、切换模式、展开示例和依赖导航由应用自检覆盖。空缓存、含空格路径及无网络条件下安装验证通过。未验证真机环境及所有触摸交互。 运行原生示例需在 `TelegramOCKitDemo` 中选择对应模式。复测方式见[演示入口](../../TelegramOCKitDemo/README.md)。公开分发前须按文件核对作者与许可。

<a id="🔚" href="#前言" style="font-size:17px; color:green;"><b>🔼 返回前言</b></a>
