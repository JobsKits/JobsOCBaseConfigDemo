# `ZFPlayerExtra`

<iframe
  src="https://dragonir.github.io/3d/#/earth"
  title="Jobs出品，必属精品"
  width="100%"
  height="400"
  style="border:0; display:block;"
  allowfullscreen>
</iframe>

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、Pod 定位](#jobs-toc-heading-2)
- [二、适用场景](#jobs-toc-heading-3)
- [三、目录结构](#jobs-toc-heading-4)
- [四、Core / Support 边界](#jobs-toc-heading-5)
- [五、公开能力与依赖](#jobs-toc-heading-6)
  - [5.1、公开头文件](#jobs-toc-heading-7)
  - [5.2、源码入口](#jobs-toc-heading-8)
  - [5.3、DSL 补充能力](#jobs-toc-heading-9)
  - [5.4、默认安装边界](#jobs-toc-heading-10)
  - [5.5、系统框架](#jobs-toc-heading-11)
  - [5.6、Pod 依赖](#jobs-toc-heading-12)
- [六、引用方式](#jobs-toc-heading-13)
- [七、资源说明](#jobs-toc-heading-14)
- [八、验证方式](#jobs-toc-heading-15)
- [九、风险说明](#jobs-toc-heading-16)
- [十、架构脉络与关键设计](#jobs-toc-heading-17)
  - [10.1、设计目的与职责划分](#jobs-toc-heading-18)
  - [10.2、运行脉络](#jobs-toc-heading-19)
  - [10.3、关键设计与边界](#jobs-toc-heading-20)
  - [10.4、阅读与重建顺序](#jobs-toc-heading-21)
- [十一、目录计数与安装边界](#jobs-toc-heading-22)
- [十二、本轮单元验证](#jobs-toc-heading-23)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：153（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**视频播放与控制层扩展**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/ZFPlayerExtra/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

为 ZFPlayer 的播放管理器和短视频控制层提供链式配置，集中设置资源与音量。

**适用环境**　`ZFPlayerExtra 1.0.0` · `iOS 12.0 及以上`　[ZFPlayerExtra.podspec](./ZFPlayerExtra.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[ZFPlayer](https://github.com/renzifeng/ZFPlayer)、[ZFPlayer/AVPlayer](https://github.com/renzifeng/ZFPlayer)、[ZFPlayer/ControlView](https://github.com/renzifeng/ZFPlayer)、[ZFPlayer/ijkplayer](https://github.com/renzifeng/ZFPlayer)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'ZFPlayerExtra', :path => './JobsOCModules/ZFPlayerExtra@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:ZFPlayerExtra
```

**调用示例**　videoURL 是可播放的 NSURL。宿主还需绑定播放容器和控制层，离开页面时管理暂停与释放。

```objc
#import <ZFPlayerExtra/ZFPlayerExtra.h>

ZFAVPlayerManager *manager = [ZFAVPlayerManager new];
manager.byAssetURL(videoURL)
       .byVolume(0.5f);
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["ZFPlayerExtra"]
  P --> A["ZFAVPlayerManager 分类"]
  A --> B["设置资源和音量"]
  P -.-> D["ZFPlayer · ZFPlayer/AVPlayer 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["视频地址"] --> B["ZFAVPlayerManager 分类"] --> C["设置资源和音量"] --> D["交给播放控制器"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | ZFPlayerExtra.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | ZFPlayerExtra.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/ZFPlayerExtra@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `ZFPlayerExtra` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `ZFPlayerExtra` |
| Pod 类型 | 本地扩展 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | ZFPlayer helpers for Jobs. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/ZFPlayerExtra@Pods/ZFPlayerExtra.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 为 `ZFPlayer` 或同名上游能力提供 Jobs 项目内的分类、桥接、资源或边界适配。
- 当 `ZFPlayerExtra` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
ZFPlayerExtra@Pods/
├── ZFPlayerExtra.podspec  # Pod 描述文件
├── README.md  # 当前自述
├── ZFPlayerExtra.h  # 根入口头文件
├── Core/  # 公开入口与核心实现，11 个文件
├── Tests/  # 隔离配置与源码指纹回归
└── LICENSE  # 许可证文件
```

- `ZFPlayerExtra.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 当前包含 10 个源码 / 头文件；按 Jobs 规范，它是 `ZFPlayerExtra` 对外公开 API 和核心实现的边界。
- 当前目录没有 `Support` 文件夹；如后续补内部兼容代码，优先放入 `Support` 并让 podspec 动态映射。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `ZFPlayerExtra.h`
- `Core/**/*.h`

`Core/ZFPlayerExtra/ZFPlayerExtra.h` 只作为 private header 参与内部编译，避免和根入口头 `ZFPlayerExtra.h` 同名抢占 framework public `Headers`。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `ZFPlayerExtra.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、DSL 补充能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `ZFAVPlayerManager+ZFPlayerExtraDSL`：补齐 `assetURL`、`view`、`shouldAutoPlay`、音量 / 静音 / 速率 / seek / scaling / presentationSize、播放动作、缩略图回调和播放状态回调链式入口。
- `ZFIJKPlayerManager+ZFPlayerExtraDSL`：在非模拟器且 `IJKMediaFramework` 可用时，按同一标准补齐 IJK manager 的链式入口。
- `ZFDouYinControlView+DSL`：补齐 `player`、`resetControlView`、`showCoverViewWithUrl:` 的链式入口。
- `ZFAVPlayerManager` 已由 `JobsOCDSL` 提供的 `byTimeRefreshInterval`、`byRequestHeader` 不在本 Pod 重复实现，避免同一类同名 category 抢实现。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。
- 本地默认不设置 `JOBS_SIMULATOR_ONLY`，保留真机 IJK 播放依赖。仅模拟器 CI 设置 `JOBS_SIMULATOR_ONLY=1` 后重新执行 `pod install`，排除 `ZFPlayer/ijkplayer`，保留 AVPlayer / ControlView；IJK DSL 仍仅在非模拟器且真实库可用时编译。切换模式必须重新安装依赖，模拟器模式不用于真机构建或 IJK 功能验收。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Foundation`
- `UIKit`

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">5.6、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `ZFPlayer`
- `ZFPlayer/AVPlayer`
- `ZFPlayer/ControlView`
- `ZFPlayer/ijkplayer`（默认安装；`JOBS_SIMULATOR_ONLY=1` 时不引入）
- `JobsBlock`
- `JobsOCDefs`
- `JobsOCDSL`
- `JobsBaseUI`
- `JobsBaseUI`（通过公开聚合头提供 `jobsMakeBaseButton` 按钮创建入口）

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<ZFPlayerExtra/ZFPlayerExtra.h>)
#import <ZFPlayerExtra/ZFPlayerExtra.h>
#else
#import "ZFPlayerExtra.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- 如果 `ZFPlayerExtra.h` 不是最终公开入口，请先修正 `ZFPlayerExtra.podspec` 的 `public_header_files` 和入口头设计，再修改调用方。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前目录扫描到资源类文件 0 个，`Resource` 目录文件 0 个。
- podspec 资源声明如下：

- podspec 未显式声明 `resources`，如新增图片、xib、bundle、json、plist 等资源，需要同步补齐。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `ZFPlayerExtra` 后，优先按风险从低到高验证：

```shell
ruby -c ZFPlayerExtra.podspec
```

```shell
pod lib lint ZFPlayerExtra.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">十、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">10.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

围绕 ZFPlayer 的播放器管理器和控制视图提供 Jobs 的配置链。AVPlayer 与 IJK 管理器负责媒体播放，ZFDouYinControlView 负责短视频场景交互，DSL 连接地址、播放状态和回调。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">10.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择播放管理器 → 配置媒体地址及承载视图 → 绑定控制视图与状态回调 → 准备/播放/暂停/停止。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">10.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 管理器与控制视图分层，替换控制界面不应重新实现解码内核。
- 准备播放、播放、重播、停止以及音量/静音属于不同操作；进度、缓冲和错误回调也不能合并。
- podspec 声明了多个上游 subspec，重建时应核对实际可用的播放后端，不把所有后端当作系统自带。

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">10.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看管理器 DSL，再看控制视图与其 DSL；先打通一个媒体地址的生命周期，再扩展列表场景。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [ZFPlayerExtra.h](<./ZFPlayerExtra.h>)
- [Core/ZFPlayerExtra/ZFPlayerExtra.h](<./Core/ZFPlayerExtra/ZFPlayerExtra.h>)
- [Core/ZFAVPlayerManager/ZFAVPlayerManager+ZFPlayerExtraDSL/ZFAVPlayerManager+ZFPlayerExtraDSL.h](<./Core/ZFAVPlayerManager/ZFAVPlayerManager+ZFPlayerExtraDSL/ZFAVPlayerManager+ZFPlayerExtraDSL.h>)
- [Core/ZFDouYinControlView/ZFDouYinControlView+DSL/ZFDouYinControlView+DSL.h](<./Core/ZFDouYinControlView/ZFDouYinControlView+DSL/ZFDouYinControlView+DSL.h>)
- [Core/ZFDouYinControlView/ZFDouYinControlView/ZFDouYinControlView.h](<./Core/ZFDouYinControlView/ZFDouYinControlView/ZFDouYinControlView.h>)

依赖与编译入口：[ZFPlayerExtra.podspec](<./ZFPlayerExtra.podspec>)。其中根级依赖声明包括 `ZFPlayer`、`ZFPlayer/AVPlayer`、`ZFPlayer/ControlView`、`ZFPlayer/ijkplayer`、`JobsBlock`、`JobsOCDefs`、`JobsOCDSL`、`JobsBaseUI`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十一、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 11 | 10 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 3 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级私有头模式：`Core/ZFPlayerExtra/ZFPlayerExtra.h`；相应实现照常编译，头文件不从公共聚合入口消费。

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十二、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

历史批次的 Debug / Release 单 Pod 编译证据保留；公开 IPv6 兼容的首轮热缓存通过不能证明冷模块构建，本批已补独立空缓存的原始／旧转发头失败对照和修正后冷热回归，完整宿主构建以本批提交对应的远端回执为准。本 Pod 已配置独立 Stability 测试；整体历史记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod ZFPlayerExtra
```

`Stability` 测试入口为 `ZFPlayerExtra-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

**Xcode 27 的公开 IPv6 入口兼容**

锁定的 [ZFPlayer 4.1.4](https://github.com/renzifeng/ZFPlayer/blob/4.1.4/ZFPlayer/Classes/Core/ZFReachabilityManager.m) 的 Reachability 实现与 [AFNetworking 4.0.1](https://github.com/AFNetworking/AFNetworking/tree/4.0.1/AFNetworking) 的 Reachability／HTTPSessionManager 实现均直接导入 `netinet6/in6.h`。宿主 [Podfile](../../Podfile) 的 `configure_apple_public_ipv6_header` 仅为 `ZFPlayer`、`AFNetworking` 两个 target 的 Debug／Release 前置 [宿主公开 IPv6 兼容头](../../Scripts/ScriptsByPods/Compatibility/AppleSDK/netinet6/in6.h)，路径从 `PODS_ROOT` 相对解析，不影响其它 target 的 modules、诊断或原搜索路径。

兼容头已原字节移至宿主构建支持目录，不再由本 Pod 的 `preserve_paths` 保存；两个扩展 Pod 互不依赖。冷构建 Darwin 时，SDK 的公开头自身会包含 `netinet6/in6.h`；该上下文通过 `include_next` 保留 SDK 内部声明链，外部调用仍走公开 `netinet/in.h`。共用头的新增和内容变更均参与源码指纹。旧的 ZF 私头删除方法及其安装调用已移除，正常安装也不再因这一兼容点改写第三方源；历史忽略的 Pods 状态不由本轮回滚。

从工程根目录执行 `ruby JobsOCModules/ZFPlayerExtra@Pods/Tests/public_ipv6_compat_regression.rb` 可检查两 target 精确范围、近名排除、幂等、原路径和诊断保留、供应商源不变、共用头新增／变更使指纹失效，以及真实 SDK 的原始私头／旧转发头失败对照和 Debug／Release 优化下的冷热模块。夹具沿锁版库的公开头→私头顺序，分别验证 PCH 先行与公开头先行，每个冷用例使用独立空缓存并要求生成 Darwin PCM；需要 Xcode Simulator SDK，入口打印实际 Ruby 身份。

三个锁版官方完整实现已用真实 target 参数、PCH 和 CI VFS 路径归一映射验证无兼容头失败、同一原字节头冷／热通过；ZF 单 TU 与 AFNetworking 双 TU 的隔离 Xcode target 均通过 Debug／Release 冷热编译。完整 Pods、稳定性测试和宿主打包仍以最终同提交远端 CI 为准。其它旧 vendor patch 未在本轮执行或扩大审阅，旧 OC 的 modules 配置合同也未跨改。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
