# TelegramOCSupport

[![iOS](https://img.shields.io/badge/iOS-15%2B-blue)](https://developer.apple.com/ios/) [![CocoaPods](https://img.shields.io/badge/Pod-1.0.0-c73a3a)](https://cocoapods.org/)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

[toc]

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：27（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

**内部支持 · 演示基础**　集中提供画布标签、颜色、网格、图表和手势展示方法。

[本组件官网](./.官网/index.html) · [组件目录](../README.md) · [运行演示](../../TelegramOCKitDemo/README.md) · [Apple 开发文档](https://developer.apple.com/documentation/uikit)

## 一、用法和输入 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

在已有画布上显示输入和输出。该 Pod 由组件共用，没有单独的演示行。 共用支持包只服务于当前 Objective-C 演示工程。

打开任一使用本包的组件查看效果。 A `A`、B `B`、C `C`。[演示实现](../../TelegramOCKit/_Support/Core/Draw.m) · [本地源码](../../TelegramOCKit/_Support/Core/TelegramOCSupport.h)

将以下内容视为独立演示工程 [Podfile](../../TelegramOCKitDemo/Podfile) 中与本例有关的本地依赖摘录。路径以该文件为基准，已声明的项不用重复添加。最低 iOS 15.0，本地 Pod 版本 `1.0.0`。

```ruby
pod 'TelegramOCSupport', :path => '../TelegramOCKit/_Support'
```

在控制器主线程向现有画布写入输入与输出说明。

```objc
#import <TelegramOCSupport/TelegramOCSupport.h>

UIView *canvas = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, 230)];
[self.view addSubview:canvas];
TGOCResult(canvas, @"A", @"B");
```

## 二、结构和原理 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[Podspec](./TelegramOCSupport.podspec) · [源码目录](./Core/) · [许可文件](./LICENSE)

| 本地依赖关系 | 去向 |
| --- | --- |
| 直接依赖 | 无 |
| 引用本库的本地 Pod | 共 57 项，详见[反向引用清单](./.官网/index.html#structure) |

```mermaid
flowchart LR
    A["TelegramOCKitDemo"] --> B["TGOCResult"]
    B --> C["TelegramOCSupport"]
```



TelegramOCSupport.h 公开 TGOCPlace、TGOCGraph 和 TGOCGestures 等绘制入口，Draw.m 和 TGOCLabGesture.m 分别负责静态内容与触摸反馈。

## 三、工程评价与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

抽出共用绘制层能避免 57 个演示分别实现相同辅助函数。移植到业务界面时，应由宿主维护画布尺寸和视图生命周期。

接入证据 60/100。公开头可定位、依赖可解析、宿主可构建各计 20 分。独立扫描和真机联验各 20 分尚未计入。 2027 年 1 月 1 日在 iPad 模拟器完成 57 项演示的构建与运行。共用组件通过消费方间接覆盖，未单独测试。 运行原生示例需在 `TelegramOCKitDemo` 中选择对应模式。复测方式见[演示入口](../../TelegramOCKitDemo/README.md)。公开分发前须按文件核对作者与许可。

<a id="🔚" href="#前言" style="font-size:17px; color:green;"><b>🔼 返回前言</b></a>
