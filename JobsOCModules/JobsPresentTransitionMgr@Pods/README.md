# `JobsPresentTransitionMgr`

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
- [四、公开能力与依赖](#jobs-toc-heading-5)
  - [4.1、公开头文件](#jobs-toc-heading-6)
  - [4.2、核心 API](#jobs-toc-heading-7)
  - [4.3、Pod 依赖](#jobs-toc-heading-8)
- [五、验证方式](#jobs-toc-heading-9)
- [六、风险说明](#jobs-toc-heading-10)
- [七、架构脉络与关键设计](#jobs-toc-heading-11)
  - [7.1、设计目的与职责划分](#jobs-toc-heading-12)
  - [7.2、运行脉络](#jobs-toc-heading-13)
  - [7.3、关键设计与边界](#jobs-toc-heading-14)
  - [7.4、阅读与重建顺序](#jobs-toc-heading-15)
- [八、目录计数与安装边界](#jobs-toc-heading-16)
- [九、本轮单元验证](#jobs-toc-heading-17)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：122（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**模态控制器转场**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsPresentTransitionMgr/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

以指定方向和占屏比例弹出控制器，统一控制遮罩、圆角与动画时间。

**适用环境**　`JobsPresentTransitionMgr 1.0.0` · `iOS 12.0 及以上`　[JobsPresentTransitionMgr.podspec](./JobsPresentTransitionMgr.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsPresentTransitionMgr', :path => './JobsOCModules/JobsPresentTransitionMgr@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsPresentTransitionMgr
```

**调用示例**　self 是可见控制器，detail 是待展示的 UIViewController。示例从底部弹出，占容器高度的一半。

```objc
#import <JobsPresentTransitionMgr/JobsPresentTransitionMgrHeader.h>

[self jobs_presentViewController:detail
                       configure:^(JobsPresentTransitionMgr *manager) {
    manager.byDirection(JobsTransitionDirectionBottom)
           .byPresentedRatio(0.5)
           .byTime(0.35);
} completion:nil];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsPresentTransitionMgr"]
  P --> A["JobsPresentTransitionMgr"]
  A --> B["计算方向与占屏比例"]
  P -.-> D["JobsBlock · JobsMakes 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["待展示的控制器"] --> B["JobsPresentTransitionMgr"] --> C["计算方向与占屏比例"] --> D["弹出半屏面板"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsPresentTransitionMgr.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsPresentTransitionMgr.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsPresentTransitionMgr@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `JobsPresentTransitionMgr` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsPresentTransitionMgr` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Custom present transition manager for Jobs projects. |
| podspec | `JobsOCModules/JobsPresentTransitionMgr@Pods/JobsPresentTransitionMgr.podspec` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 通过 `UIModalPresentationCustom` 呈现任意 `UIViewController`。
- 支持 `JobsTransitionDirectionTop / Bottom / Left / Right` 四方向进入，并从同方向退出。
- 外部只需要传入待呈现 VC；动画时间、方向、推出比例都有默认值。
- 默认值：`direction = JobsTransitionDirectionBottom`、`time = 0.35`、`presentedRatio = 0.5`。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsPresentTransitionMgr@Pods/
├── JobsPresentTransitionMgr.podspec
├── JobsPresentTransitionMgrHeader.h
├── README.md
├── JobsPodspecKit.rb
├── Core/  # 公开入口与核心实现，4 个文件
│   ├── JobsPresentTransitionMgr/
│   └── UIViewController+JobsPresentTransition/
└── LICENSE
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">4.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsPresentTransitionMgrHeader.h`
- `Core/**/*.h`

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">4.2、核心 API <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
[self jobs_presentViewController:vc
                       configure:^(__kindof JobsPresentTransitionMgr * _Nullable manager) {
    manager.direction = JobsTransitionDirectionBottom;
    manager.time = 0.35;
    manager.presentedRatio = 0.5;
} completion:nil];
```

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">4.3、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBlock`
- `JobsMakes`
- `JobsOCDefs`
- `JobsOCDSL`

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">五、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `JobsPresentTransitionMgr` 后，优先按风险从低到高验证：

```shell
ruby -c JobsPresentTransitionMgr.podspec
```

```shell
pod install --no-repo-update
```

- 修改 `Podfile.deps` 后需要重新执行 `pod install --no-repo-update` 才会进入 `Pods.xcodeproj`。
- 若未执行 `pod install`，`Podfile.lock`、`Pods/` 和 `.官网/Dependencies/graph.json` 仍可能保留旧状态。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">六、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `transitioningDelegate` 是弱引用，`JobsPresentTransitionMgr` 会关联到 presented VC，保证 present 生命周期内不提前释放。
- `presentedRatio` 对上下方向表示高度比例，对左右方向表示宽度比例。
- 如果外部没有设置比例，但 presented VC 已设置 `preferredContentSize` 或兼容字段 `presentUpHeight`，会优先按内容尺寸换算比例。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">七、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">7.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

基于 UIPresentationController 管理方向式模态展示，配置动画时间、占屏比例、遮罩和圆角，并提供 UIViewController 便捷入口。管理器关联到 presented VC 保持展示期间存活。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">7.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

确定宿主与 presented VC → 计算目标尺寸/方向 → 创建遮罩与展示转场 → 处理拖动或关闭 → 恢复容器。

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">7.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- presentedRatio 在上下方向表示高度比例，在左右方向表示宽度比例。
- 未显式给比例时可从 preferredContentSize 或兼容字段推导，尺寸优先级需要保留。
- 交互中的 frame 与普通布局不同，取消和完成应分别恢复到正确状态。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">7.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看 present 入口与尺寸解析，再看遮罩、交互 frame 和结束清理；不要与导航 push/pop 管理器混用。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsPresentTransitionMgr/JobsPresentTransitionMgr.h](<./Core/JobsPresentTransitionMgr/JobsPresentTransitionMgr.h>)
- [Core/UIViewController+JobsPresentTransition/UIViewController+JobsPresentTransition.h](<./Core/UIViewController+JobsPresentTransition/UIViewController+JobsPresentTransition.h>)
- [JobsPresentTransitionMgrHeader.h](<./JobsPresentTransitionMgrHeader.h>)

依赖与编译入口：[JobsPresentTransitionMgr.podspec](<./JobsPresentTransitionMgr.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsMakes`、`JobsOCDefs`、`JobsOCDSL`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">八、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 4 | 4 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级资源直接复制映射：`Resource/**/*.{png,jpg,jpeg,gif,webp,svg,pdf,json,plist,bundle,xib,nib,storyboard,xcassets,strings,stringsdict,ttf,otf,mp3,mp4,wav,caf,aiff,xcprivacy}`。

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">九、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 已配置独立 Stability 测试；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsPresentTransitionMgr
```

`Stability` 测试入口为 `JobsPresentTransitionMgr-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
