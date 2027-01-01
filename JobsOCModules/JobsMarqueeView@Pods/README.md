# `JobsMarqueeView`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、Pod 定位](#jobs-toc-heading-2)
- [二、适用场景](#jobs-toc-heading-3)
- [三、目录结构](#jobs-toc-heading-4)
- [四、公开能力](#jobs-toc-heading-5)
- [五、引用方式](#jobs-toc-heading-6)
- [六、验证方式](#jobs-toc-heading-7)
- [七、风险说明](#jobs-toc-heading-8)
- [八、架构脉络与关键设计](#jobs-toc-heading-9)
  - [8.1、设计目的与职责划分](#jobs-toc-heading-10)
  - [8.2、运行脉络](#jobs-toc-heading-11)
  - [8.3、关键设计与边界](#jobs-toc-heading-12)
  - [8.4、阅读与重建顺序](#jobs-toc-heading-13)
- [九、生命周期与取消](#jobs-toc-heading-14)
- [十、目录计数与安装边界](#jobs-toc-heading-15)
- [十一、本轮单元验证](#jobs-toc-heading-16)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：127（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**跑马灯与轮播视图**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMarqueeView/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

把一组按钮作为可交互的滚动条目，支持连续移动或按固定间隔切换。

**适用环境**　`JobsMarqueeView 1.0.0` · `iOS 12.0 及以上`　[JobsMarqueeView.podspec](./JobsMarqueeView.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[Masonry](https://github.com/SnapKit/Masonry)、[JobsByOCPods](../JobsByOCPods@Pods/.官网/index.html)、[JobsOCTimerMgr](../JobsOCTimerMgr@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsMarqueeView', :path => './JobsOCModules/JobsMarqueeView@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsMarqueeView
```

**调用示例**　buttons 是已设置标题或图片的 UIButton 数组。页面离屏时用 pause() 暂停，不再使用时调用 jobsStop()。

```objc
#import <JobsMarqueeView/JobsMarqueeView.h>

JobsMarqueeView *marquee = [[JobsMarqueeView alloc] initWithFrame:CGRectMake(16, 88, 300, 44)];
marquee.byContinuousWithSpeed(42)
    .byDirection(JobsMarqueeDirectionLeft)
    .byDataSourceButtons(buttons);
[self.view addSubview:marquee];
marquee.start();
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsMarqueeView"]
  P --> A["JobsMarqueeView"]
  A --> B["按速度连续向左滚动"]
  P -.-> D["Masonry · JobsByOCPods 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["公告按钮数组"] --> B["JobsMarqueeView"] --> C["按速度连续向左滚动"] --> D["循环展示公告"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsMarqueeView.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsMarqueeView.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsMarqueeView@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsMarqueeView` 是 Objective-C 侧统一跑马灯和轮播图的本地 Pod，定时器生命周期交给 `JobsOCTimerMgr` 管理。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsMarqueeView` |
| 平台 | iOS 12.0+ |
| 数据源 | `NSArray<UIButton *>` |
| 载体 | `UIScrollView` |
| Timer | `JobsOCTimerMgr` + `JobsOCTimer` |
| 依赖 | `Masonry`、`JobsByOCPods`、`JobsOCTimerMgr`、`JobsOCDefs` |
| 资源 | 无 |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 公告、中奖消息、交易记录等连续滚动跑马灯。
- Banner、活动卡片、图片按钮等按页轮播。
- 需要手动拖拽后继续自动滚动的轮播区域。
- 页面里存在多个滚动组件，需要按 identifier 由 `JobsOCTimerMgr` 统一 stop / pause / resume。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsMarqueeView@Pods/
├── Core/  # 公开入口与核心实现，2 个文件
│   └── JobsMarqueeView/
│       ├── JobsMarqueeViewCore.h
│       └── JobsMarqueeViewCore.m
├── JobsMarqueeView.h
├── JobsMarqueeView.podspec
├── JobsPodspecKit.rb
├── LICENSE
├── README.md
└── Tests/  # 独立回归，2 个文件
```

- `Core` 暴露组件 API 和核心实现。
- 当前没有 `Support` 和资源目录；后续内部辅助能力优先下沉到 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsMarqueeDirection`：上、下、左、右四向滚动。
- `JobsMarqueeScrollModeFrequency`：按频率滚动，适合轮播图或逐条公告。
- `JobsMarqueeScrollModeContinuous`：连续滚动，适合跑马灯。
- `JobsMarqueeItemSizeModeFitContent`：按按钮内容尺寸布局。
- `JobsMarqueeItemSizeModeFillBounds`：每个按钮铺满组件 bounds，形成分页轮播。
- `manualScrollEnabled`：拖拽时暂停，结束后按原状态恢复。
- `pageControlEnabled`：分页模式下显示 `UIPageControl`。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsMarqueeView/JobsMarqueeView.h>)
#import <JobsMarqueeView/JobsMarqueeView.h>
#else
#import "JobsMarqueeView.h"
#endif
```

```objc
JobsMarqueeView *marquee = JobsMarqueeView.alloc.init.byContinuousWithSpeed(42)
    .byDirection(JobsMarqueeDirectionLeft)
    .byItemSizeMode(JobsMarqueeItemSizeModeFitContent)
    .byDataSourceButtons(buttons);

marquee.start();
```

```objc
JobsMarqueeView *banner = JobsMarqueeView.alloc.init.byFrequencyWithInterval(2.0)
    .byDirection(JobsMarqueeDirectionLeft)
    .byItemSizeMode(JobsMarqueeItemSizeModeFillBounds)
    .byManualScrollEnabled(YES)
    .byPageControlEnabled(YES)
    .byDataSourceButtons(buttons);
```

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsMarqueeView.podspec
pod install --no-repo-update
```

修改依赖后应检查 `.官网/Dependencies/graph.json`，确认 `JobsMarqueeView -> JobsOCTimerMgr -> JobsOCTimer` 没有循环依赖。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `commonInit` 的功能 Block 在弱引用提升并判空后，通过 `self->_xxx` 初始化方向、计时配置和滚动容器，避免初始化过程隐式捕获原始 `self`。

- 非 GCD timer 内核依赖主线程和主 RunLoop，组件内部统一让 `JobsOCTimerMgr` 创建并管理。
- 数据源按钮会被复制为内部按钮；各 `UIControlState` 资源统一通过 `JobsByOCPods` 状态型 API 复制，历史 target-action 在内部转成 `onJobsEvent` Block，Jobs 按钮点击 Block 继续同步；复杂自定义子视图按钮建议单独验证。
- `PageControl` 默认和自定义约束统一使用 `Masonry`；`byPageControlConstraintsBlock:` 直接提供 `MASConstraintMaker`，不开放系统 `NSLayoutConstraint` 入口。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">8.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

把一组内容组织成可配置方向、滚动模式和尺寸策略的跑马灯容器。计时管理器驱动滚动，页面指示器表达当前位置，容器负责内容布局与用户交互的协调。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">8.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

配置内容与方向/模式 → 计算单元尺寸 → 驱动滚动 → 更新当前页和交互状态 → 停止或重配。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">8.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 连续滚动与按页切换需要分别理解，速度和时间间隔不能简单互换。
- 内容尺寸策略和分页指示器位置独立配置。
- 内容不足一屏、数量变化与布局变化都可能影响循环边界，重建时不能只验证多项等宽内容。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">8.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看方向/模式/尺寸枚举与公开配置，再追踪计时驱动和位置更新；原文中的详细参数继续作为深入阅读入口。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsMarqueeView.h](<./JobsMarqueeView.h>)
- [Core/JobsMarqueeView/JobsMarqueeViewCore/JobsMarqueeViewCore.h](<./Core/JobsMarqueeView/JobsMarqueeViewCore/JobsMarqueeViewCore.h>)

依赖与编译入口：[JobsMarqueeView.podspec](<./JobsMarqueeView.podspec>)。其中根级依赖声明包括 `Masonry`、`JobsByOCPods`、`JobsOCTimerMgr`、`JobsOCDefs`、`JobsBlock`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">九、生命周期与取消 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

视图销毁时使用已分配的 timer identifier 清除计时任务，不读取会注册 weak self 的链式 getter。`jobsStop()` 可以重复执行；空数据不会启动自动滚动。宿主复用时应先停止任务，再更换数据源与调用 `start()`。

回归测试位于 `Tests/JobsMarqueeViewStabilityTests/`。在包含该 Pod 的 XCTest 宿主中运行，覆盖以上生命周期和边界合同；源码编译通过不能替代这些行为断言。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">十、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 2 | 2 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十一、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsMarqueeView
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsMarqueeView --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
