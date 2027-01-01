# `JobsViewPush`

![Platform iOS](https://img.shields.io/badge/platform-iOS-2563eb) ![Type Navigation](https://img.shields.io/badge/type-Navigation-475569)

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
- [五、动画原则](#jobs-toc-heading-6)
- [六、引用方式](#jobs-toc-heading-7)
- [七、验证方式](#jobs-toc-heading-8)
- [八、风险说明](#jobs-toc-heading-9)
- [九、架构脉络与关键设计](#jobs-toc-heading-10)
  - [9.1、设计目的与职责划分](#jobs-toc-heading-11)
  - [9.2、运行脉络](#jobs-toc-heading-12)
  - [9.3、关键设计与边界](#jobs-toc-heading-13)
  - [9.4、阅读与重建顺序](#jobs-toc-heading-14)
- [十、目录计数与安装边界](#jobs-toc-heading-15)
- [十一、本轮单元验证](#jobs-toc-heading-16)

</details>
<!-- jobs-toc:end -->

同时提供 `JobsSideDrawer`：支持上、下、左、右、跟随或固定内容、方向轴推出比例、边缘拖出以及沿原路拖回；交互式开关默认开启，可通过 `allowsInteractiveTransition` 配置。

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：116（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**视图推入与手势关闭**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsViewPush/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

从指定方向推出局部 UIView 面板，让用户通过拖动交互关闭详情区域。

**适用环境**　`JobsViewPush 1.0.0` · `iOS 12.0 及以上`　[JobsViewPush.podspec](./JobsViewPush.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsViewPush', :path => './JobsOCModules/JobsViewPush@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsViewPush
```

**调用示例**　panel 是独立的 UIView。需要主动关闭时可保留 jobsPushView 返回的展示对象。

```objc
#import <JobsViewPush/JobsViewPush.h>

JobsViewPushConfiguration *config = JobsViewPushConfiguration.defaultConfiguration();
config.byDirection(JobsViewPushDirectionRight)
      .byAllowsInteractiveDismiss(YES);
[self.view jobsPushView:panel configuration:config completion:nil];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsViewPush"]
  P --> A["JobsViewPushConfiguration"]
  A --> B["配置方向和交互关闭"]
  P -.-> D["JobsBlock · JobsOCDefs 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["详情面板"] --> B["JobsViewPushConfiguration"] --> C["配置方向和交互关闭"] --> D["推入目标视图"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsViewPush.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsViewPush.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsViewPush@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsViewPush` 是一个独立的 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 本地 Pod，让 `UIView` 可以像页面一样推入另一个 `UIView`。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsViewPush` |
| 平台 | iOS 12.0+ |
| 动画时长 | 默认 `0.35s`，接近系统页面 Push |
| 依赖 | `JobsBlock`、`JobsOCDefs`、`JobsOCDSL` |
| 资源 | 无 |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前容器是 `UIView`，不适合通过 `UIViewController` 完成页面切换。
- 需要从上、下、左、右任一边缘推入 View，并从进入方向原路退出。
- 需要按比例覆盖底层 View，而不是强制全屏。
- 需要拖动推出的 View 退出，或点击露出的底层区域退出。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsViewPush@Pods/
├── Core/  # 公开入口与核心实现，4 个文件
│   ├── UIView+JobsViewPush.h
│   └── UIView+JobsViewPush.m
├── JobsViewPush.h
├── JobsViewPush.podspec
├── JobsPodspecKit.rb
├── LICENSE
└── README.md
```

- `Core` 是公开 API 与核心动画实现边界。
- 当前没有 `Support` 和资源目录；后续内部辅助能力优先进入 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsViewPushDirection`：控制 View 从哪个边缘进入。
- `JobsViewPushConfiguration`：控制覆盖比例、动画时长、交互退出和背景点击退出。
- `JobsViewPushPresentation`：主动退出并监听退出完成。
- `UIView (JobsViewPush)`：View Push View 的调用入口。
- `JobsViewPushCompletionBlock`：由 `JobsBlock` 统一提供的完成回调类型。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、动画原则 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `TransitionView` 作为全屏过渡容器，负责承载推出 View、背景遮罩和空白区域点击退出。
- 被推出的 View 使用明确的 `frame` 起止点：先放到对应边缘外，再动画到最终展示区域。
- 退出是进入的逆操作：退出前先把 BView 归位到可见 `frame`，再沿原进入路径退回边缘外，动画结束后再移除 `TransitionView`。
- 拖动退出同样只改变 `frame.origin`，不叠加 `transform`，避免退出时从中部或错误方向重新出现。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsViewPush/JobsViewPush.h>)
#import <JobsViewPush/JobsViewPush.h>
#else
#import "JobsViewPush.h"
#endif
```

```objc
JobsViewPushConfiguration *configuration = JobsViewPushConfiguration.defaultConfiguration()
    .byDirection(JobsViewPushDirectionRight)
    .byPresentedRatio(0.65);

[sourceView jobsPushView:targetView
           configuration:configuration
              completion:nil];
```

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsViewPush.podspec
pod install --no-repo-update
```

修改依赖后应检查 `.官网/Dependencies/graph.json`，确认没有循环依赖。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Push、拖动和退出必须在主线程执行。
- 同一个源 View 再次 Push 时，当前推出 View 会先无动画退出。
- 背景点击由过渡层接收，用于让上层 View 失焦退出，不会继续透传给底层业务控件。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">九、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">9.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

提供 UIView 的推出覆盖层与可配置侧边抽屉。SideDrawer 保存宿主、内容、方向和比例，并协调遮罩与交互进度；视图分类提供推出/退出便利入口。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">9.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

挂载宿主与内容 → 计算打开位置 → 动画或拖动推进 → 点击背景/调用关闭 → 清理过渡层并恢复。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">9.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 同一源 View 再次推出时先无动画退出当前内容，避免叠加旧覆盖层。
- 背景点击由过渡层消费，不继续穿透到底层业务控件。
- 推出、拖动和退出要求主线程；位移实现与布局基准不能混用 transform 造成退出跳位。

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">9.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 SideDrawer 配置与 open/close/invalidate，再看 UIView 分类的重入处理；重建时先固定坐标基准与遮罩归属。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsViewPush.h](<./JobsViewPush.h>)
- [Core/UIView+JobsViewPush/UIView+JobsViewPush.h](<./Core/UIView+JobsViewPush/UIView+JobsViewPush.h>)
- [Core/JobsSideDrawer/JobsSideDrawer.h](<./Core/JobsSideDrawer/JobsSideDrawer.h>)

依赖与编译入口：[JobsViewPush.podspec](<./JobsViewPush.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsOCDefs`、`JobsOCDSL`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">十、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 4 | 4 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/`（无目录） | 0 | 0 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十一、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 无独立 Stability 回归；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsViewPush
```

当前没有 `Stability` test_spec；单独 Pod 的编译覆盖不能等同于行为测试通过，集成场景由宿主验收。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
