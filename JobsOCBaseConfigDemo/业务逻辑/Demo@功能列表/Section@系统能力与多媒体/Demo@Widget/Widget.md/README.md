# <span id="前言">iOS.Widget</span>

## 🔥 前言

> 当前总行数：16（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

## 1、创建Widget扩展 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

首先，确保你已经有一个现有的iOS项目。然后，在你的Xcode项目中添加一个新的Widget扩展：

* 在Xcode中选择你的项目，然后点击“File” -> “New” -> “Target”。

  ![image-20240622130013733](./assets/image-20240622130013733.png)

* 选择“Widget Extension”，然后点击“Next”。

  * xcode默认创建Widget是swift版本的

  ![image-20240622130050640](./assets/image-20240622130050640.png)

* 给你的Widget扩展命名，例如“ImageWidget”，然后点击“Finish”。

  ![image-20240622130146666](./assets/image-20240622130146666.png)

  ![image-20240622130338752](./assets/image-20240622130338752.png)

## 2、配置Widget <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>



## 3、相关的OC代码 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

宿主与扩展共用 [`JobsOCWidgetSharedStore`](../../../../../../JobsOCWidgetShared/JobsOCWidgetSharedStore/JobsOCWidgetSharedStore.h)。首次读取的计数为 `8`，宿主在启动和全局语言变化时同步语言快照。

```objc
#import "JobsOCWidgetSharedStore.h"
#import "JobsWidgetCenterBridge.h"

NSInteger counter = JobsOCWidgetSharedStore.counter;
[JobsOCWidgetSharedStore saveCounter:counter >= 12 ? 1 : counter + 1 updatedAt:nil];
JobsWidgetCenterBridge.jobsReloadTimelines();
```

在 App 内搜索「iOS Widget」可预览尺寸并更新计数。在系统主屏幕添加「演武堂 OC 小组件」，再从 Demo 更新计数，可观察 WidgetKit 的下一次刷新。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
