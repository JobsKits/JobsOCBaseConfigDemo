# <span id="前言">`JobsOCUILabelScrolling`</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、定位](#jobs-toc-heading-2)
- [二、使用](#jobs-toc-heading-3)
- [三、明暗主题契约](#jobs-toc-heading-4)
- [四、架构脉络与关键设计](#jobs-toc-heading-5)
  - [4.1、设计目的与职责划分](#jobs-toc-heading-6)
  - [4.2、运行脉络](#jobs-toc-heading-7)
  - [4.3、关键设计与边界](#jobs-toc-heading-8)
  - [4.4、阅读与重建顺序](#jobs-toc-heading-9)
- [五、滚动配置与主线程响应](#jobs-toc-heading-10)
- [六、目录计数与安装边界](#jobs-toc-heading-11)
- [七、本轮单元验证](#jobs-toc-heading-12)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：97（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**标签溢出滚动**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCUILabelScrolling/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

按 UILabel 可用空间判断文本是否溢出，在有限宽度内展示完整长文案。

**适用环境**　`JobsOCUILabelScrolling 1.0.0` · `iOS 12.0 及以上`　[JobsOCUILabelScrolling.podspec](./JobsOCUILabelScrolling.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsOCTimer](../JobsOCTimer@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCUILabelScrolling', :path => './JobsOCModules/JobsOCUILabelScrolling@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCUILabelScrolling
```

**调用示例**　先为标签提供有效尺寸。短文本不需要滚动，列表复用时应按新内容重设显示模式。

```objc
#import <JobsOCUILabelScrolling/JobsOCUILabelScrolling.h>

UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 120, 30)];
label.text = @"这段较长的文字需要在有限宽度内完整展示";
label.byTextDisplayMode(JobsLabelTextDisplayModeScrolling);
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCUILabelScrolling"]
  P --> A["UILabel 滚动分类"]
  A --> B["CoreText 测量溢出"]
  P -.-> D["JobsOCTimer · JobsOCDSL 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["标签文本和尺寸"] --> B["UILabel 滚动分类"] --> C["CoreText 测量溢出"] --> D["滚动展示长文案"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCUILabelScrolling.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCUILabelScrolling.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCUILabelScrolling@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 名是 `JobsOCUILabelScrolling`，公开能力是原生 `UILabel` 的 `UILabel+Scrolling` 分类，不要求业务继承自定义 Label。

内部 UILabel 配置统一使用 `JobsOCDSL`；关联对象 Key 和读写统一使用 `JobsOCDefs` 提供的 `JobsKey`、`Jobs_getAssociatedObject` 与 `Jobs_setAssociatedRETAIN_NONATOMIC`。`JobsLabelTextDisplayMode` 也集中定义在 `JobsOCDefs`，本 Pod 只消费，不重复声明。

`JobsLabelTextDisplayMode` 统一提供四种固定尺寸文字策略：

- `JobsLabelTextDisplayModeScaleToFit`：单行，必要时缩小字号。
- `JobsLabelTextDisplayModeSingleLineTailTruncation`：单行，尾部省略。
- `JobsLabelTextDisplayModeMultiLineTailTruncation`：多行，最后一行尾部省略。
- `JobsLabelTextDisplayModeScrolling`：单行溢出时使用 CoreText 完整滚动展示。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#import <JobsOCUILabelScrolling/JobsOCUILabelScrolling.h>

label.byTextDisplayMode(JobsLabelTextDisplayModeSingleLineTailTruncation);

[label byTextDisplayMode:JobsLabelTextDisplayModeMultiLineTailTruncation
       minimumScaleFactor:.5f
     maximumNumberOfLines:3
      scrollConfiguration:JobsLabelScrollConfiguration.continuousConfiguration()];
```

也可以直接控制滚动生命周期：

```objc
label.byTextScroll(JobsLabelScrollConfiguration.pingPongConfiguration());
label.byStartTextScroll();
label.byPauseTextScroll();
label.byResumeTextScroll();
label.byReloadTextScroll();
label.byStopTextScroll();
```

滚动仅在单行内容真实溢出时运行；短文本、多行文本以及开启“减弱动态效果”的默认场景保持 UILabel 原生绘制。溢出判断使用 CoreText 排版推进宽度，防止字形裁切的光学画布扩展只参与绘制，不会把本可完整显示的短文案误判成溢出。CoreText 绘制前会按 UILabel 当前 `traitCollection` 解析动态前景色和阴影色，因此深浅色切换后与同层普通 UILabel 保持一致。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsSystemBackgroundColor` / `JobsSecondarySystemBackgroundColor`，正文、说明和占位文字使用 `JobsLabelColor` / `JobsSecondaryLabelColor` / `JobsPlaceholderTextColor`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer`、CoreText 或自绘上下文时，需要在主题通知或 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">4.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

为 UILabel 的长文本展示提供静态策略及连续/往返滚动，配置对象定义速度、间距、起始停留、边缘停留和刷新内核。CoreText 负责文本绘制，JobsTimer 负责按时间驱动位置。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">4.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

测量文字与可用宽度 → 选择静态或滚动策略 → 按配置推进偏移 → 到边界衔接或折返 → 内容/布局变化后重配。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">4.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 连续模式使用首尾衔接文字，往返模式在边缘停留，两者边界处理不同。
- 速度是每秒位移，不应由刷新次数决定；fps 是期望刷新频率。
- 减弱动态效果可保持静态文本；颜色/富文本和原 UILabel 的显示语义应一致。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">4.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看 ScrollConfiguration 和展示模式，再看文字测量、偏移计算和停止清理，最后接入普通 Label 或表格单元。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCUILabelScrolling.h](<./JobsOCUILabelScrolling.h>)
- [Core/JobsLabelScrollConfiguration/JobsLabelScrollConfiguration.h](<./Core/JobsLabelScrollConfiguration/JobsLabelScrollConfiguration.h>)
- [Core/UILabel+Scrolling/UILabel+Scrolling.h](<./Core/UILabel+Scrolling/UILabel+Scrolling.h>)

依赖与编译入口：[JobsOCUILabelScrolling.podspec](<./JobsOCUILabelScrolling.podspec>)。其中根级依赖声明包括 `JobsOCTimer`、`JobsOCDSL`、`JobsOCDefs`、`JobsBlock`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">五、滚动配置与主线程响应 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

速度、重复间距、起始等待与边缘等待要求有限非负值；NaN/Infinity 归一化为 0。连续滚动位置使用 fmod 取余，不通过反复减去整圈宽度追赶位移，极大有限速度也不会在主线程形成长循环；异常周期宽度不执行位移。

`byStopTextScroll()` 已有可重复停止与没有 controller 时的守卫，复用标签时可先停止再设置新文字。回归源码位于 `Tests/JobsOCUILabelScrollingStabilityTests/`，验证非有限配置及 1e100 速度下主 RunLoop 的后续回调仍能执行。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 4 | 4 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 4 | 4 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级私有头模式：`Support/**/*.h`；相应实现照常编译，头文件不从公共聚合入口消费。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">七、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCUILabelScrolling
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsOCUILabelScrolling --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
