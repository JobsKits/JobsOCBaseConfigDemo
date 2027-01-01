# `JobsOCSkeletonView`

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
- [六、依赖关系](#jobs-toc-heading-7)
- [七、验证方式](#jobs-toc-heading-8)
- [八、架构脉络与关键设计](#jobs-toc-heading-9)
  - [8.1、设计目的与职责划分](#jobs-toc-heading-10)
  - [8.2、运行脉络](#jobs-toc-heading-11)
  - [8.3、关键设计与边界](#jobs-toc-heading-12)
  - [8.4、阅读与重建顺序](#jobs-toc-heading-13)
- [九、逃逸 Block 的生命周期](#jobs-toc-heading-14)
- [十、目录计数与安装边界](#jobs-toc-heading-15)
- [十一、本轮单元验证](#jobs-toc-heading-16)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：122（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**加载骨架与微光**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCSkeletonView/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

在图片或列表数据准备期间为视图显示圆角渐变占位，结束时恢复内容。

**适用环境**　`JobsOCSkeletonView 1.0.0` · `iOS 12.0 及以上`　[JobsOCSkeletonView.podspec](./JobsOCSkeletonView.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCSkeletonView', :path => './JobsOCModules/JobsOCSkeletonView@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCSkeletonView
```

**调用示例**　view 为已布局的 UIView。成功、失败和取消路径都应调用 view.byHideSkeleton()，避免占位残留。

```objc
#import <JobsOCSkeletonView/JobsOCSkeletonView.h>

view.bySkeletonable(YES)
    .bySkeletonCornerRadius(8)
    .byShowGradientSkeleton();
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCSkeletonView"]
  P --> A["UIView 骨架分类"]
  A --> B["显示渐变占位"]
  P -.-> D["JobsBlock · JobsOCDSL 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["视图开始加载"] --> B["UIView 骨架分类"] --> C["显示渐变占位"] --> D["完成后隐藏骨架"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCSkeletonView.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCSkeletonView.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCSkeletonView@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsOCSkeletonView` 是 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的 OC 骨架屏 Pod，对齐 Swift 侧 `JobsByUIKit` 里的自研 shimmer 和 `SkeletonView` DSL，用纯 UIKit / CoreAnimation 提供扫光、脉冲和图片加载占位能力。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsOCSkeletonView` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Skeleton and shimmer placeholder view utilities for Jobs Objective-C projects. |
| podspec | `JobsOCModules/JobsOCSkeletonView@Pods/JobsOCSkeletonView.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 列表、卡片、头像、标题和多行文本在网络数据返回前展示骨架占位。
- 需要 Swift 侧 `bySkeletonable`、`byShowGradientSkeleton`、`byShowSolidSkeleton`、`byHideSkeletonAndReload` 的 OC 平行写法时使用。
- 图片异步加载前需要先显示 shimmer，占位图或真实图片回来后淡入替换时使用。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCSkeletonView@Pods/
├── JobsOCSkeletonView.h
├── JobsOCSkeletonView.podspec
├── JobsPodspecKit.rb
├── LICENSE
├── README.md
├── Core/  # 公开入口与核心实现，6 个文件
    ├── JobsOCSkeletonConfig/
    │   ├── JobsOCSkeletonConfig.h
    │   └── JobsOCSkeletonConfig.m
    ├── UIView+JobsOCSkeletonView/
    │   ├── UIView+JobsOCSkeletonView.h
    │   └── UIView+JobsOCSkeletonView.m
    └── UIImageView+JobsOCSkeletonView/
        ├── UIImageView+JobsOCSkeletonView.h
        └── UIImageView+JobsOCSkeletonView.m
└── Tests/  # 独立回归，2 个文件
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCSkeletonConfig`：配置基础色、扫光色、动画时长、扫光宽度、圆角和动画类型。
- `UIView+JobsOCSkeletonView`：给任意 `UIView` 标记骨架能力、启动渐变扫光或纯色脉冲、停止骨架和刷新布局。
- `UIImageView+JobsOCSkeletonView`：给图片加载流程提供 shimmer 开始、结束和淡入替换入口。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsOCSkeletonView/JobsOCSkeletonView.h>)
#import <JobsOCSkeletonView/JobsOCSkeletonView.h>
#else
#import "JobsOCSkeletonView.h"
#endif
```

```objc
view.bySkeletonable(YES)
    .bySkeletonCornerRadius(JobsWidth(8))
    .byShowGradientSkeleton();
```

```objc
imageView.jobs_beginShimmerLoading();
[imageView jobs_setImage:image
                fallback:nil
           shimmerConfig:JobsOCSkeletonConfig.defaultConfig()
                    fade:0.25];
```

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、依赖关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 系统框架：`Foundation`、`UIKit`、`QuartzCore`
- 本地 Pod：`JobsBlock`、`JobsOCDSL`、`JobsOCDefs`
- `UIImageView` 的图片恢复与骨架层可见性通过 `JobsOCDSL` 的 `byImage` / `byHidden` 收口，不在上层留裸 UIKit / CoreAnimation 赋值。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsOCSkeletonView.podspec
```

```shell
pod install --no-repo-update
```

- 改动 `Core`、podspec、依赖或公开头后，需要重新执行 [**CocoaPods**](https://cocoapods.org/) 集成验证。
- 当前封装走纯 UIKit / CoreAnimation，不直接暴露 `TABAnimated` 或 `Shimmer` 三方 API；如果后续要桥接 TABAnimated table skeleton，可在本 Pod 增加单独 Support 层，不污染当前公开基础 API。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">8.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以 Config 定义 shimmer/pulse 的颜色、时长、高光宽度和圆角，通过 UIView/UIImageView 分类挂载骨架效果。图层动画负责占位表现，图片视图分支还需管理原图恢复。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">8.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

配置骨架样式 → 挂载占位层 → 播放呼吸/扫光 → 内容就绪时停止并移除 → 恢复真实图片或视图内容。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">8.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前使用 UIKit/CoreAnimation，不直接对外暴露 TABAnimated 或 Shimmer API。
- 停止动画与恢复内容是两个必要动作，不能只把图层隐藏。
- 占位尺寸与原视图布局同步，主题改变后图层颜色也需要重新解析。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">8.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看 Config，再分别看 UIView 和 UIImageView 的挂载/恢复路径；重建时先打通一次开始到清理的闭环。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCSkeletonView.h](<./JobsOCSkeletonView.h>)
- [Core/JobsOCSkeletonConfig/JobsOCSkeletonConfig.h](<./Core/JobsOCSkeletonConfig/JobsOCSkeletonConfig.h>)
- [Core/UIImageView+JobsOCSkeletonView/UIImageView+JobsOCSkeletonView.h](<./Core/UIImageView+JobsOCSkeletonView/UIImageView+JobsOCSkeletonView.h>)
- [Core/UIView+JobsOCSkeletonView/UIView+JobsOCSkeletonView.h](<./Core/UIView+JobsOCSkeletonView/UIView+JobsOCSkeletonView.h>)

依赖与编译入口：[JobsOCSkeletonView.podspec](<./JobsOCSkeletonView.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsOCDSL`、`JobsOCDefs`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">九、逃逸 Block 的生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

公开链式动作在宿主释放后返回 nil，再保留和执行已取出的 Block 不会调用 nil receiver 返回的二级 Block。 尚未创建骨架 layer 时设置 mask 按无操作处理，异常圆角归一化为 0。

回归源码：`Tests/JobsOCSkeletonViewStabilityTests/`；包含宿主释放后执行保留动作的 XCTest 断言。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">十、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 6 | 6 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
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
  --phase pods --pod JobsOCSkeletonView
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsOCSkeletonView --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
