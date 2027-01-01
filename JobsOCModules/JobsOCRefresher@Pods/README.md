# `JobsOCRefresher`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、用途](#jobs-toc-heading-2)
- [二、目录结构](#jobs-toc-heading-3)
- [三、安装方式](#jobs-toc-heading-4)
- [四、使用方式](#jobs-toc-heading-5)
  - [4.1、纵向刷新 / 加载更多](#jobs-toc-heading-6)
  - [4.2、横向刷新 / 加载更多](#jobs-toc-heading-7)
  - [4.3、震动 / 声音反馈](#jobs-toc-heading-8)
  - [4.4、动画插件与热替换](#jobs-toc-heading-9)
- [五、公开能力](#jobs-toc-heading-10)
- [六、风险边界](#jobs-toc-heading-11)
- [七、明暗主题契约](#jobs-toc-heading-12)
- [八、架构脉络与关键设计](#jobs-toc-heading-13)
  - [8.1、设计目的与职责划分](#jobs-toc-heading-14)
  - [8.2、运行脉络](#jobs-toc-heading-15)
  - [8.3、关键设计与边界](#jobs-toc-heading-16)
  - [8.4、阅读与重建顺序](#jobs-toc-heading-17)
- [九、状态机与 inset 所有权](#jobs-toc-heading-18)
- [十、目录计数与安装边界](#jobs-toc-heading-19)
- [十一、本轮单元验证](#jobs-toc-heading-20)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：190（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**滚动视图刷新与加载**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCRefresher/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

给 UIScrollView 添加下拉刷新和边缘加载动作，按请求结果结束刷新或提示没有更多。

**适用环境**　`JobsOCRefresher 1.0.0` · `iOS 12.0 及以上`　[JobsOCRefresher.podspec](./JobsOCRefresher.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsFuseAnimation](../JobsFuseAnimation@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCRefresher', :path => './JobsOCModules/JobsOCRefresher@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCRefresher
```

**调用示例**　示例刷新已有表格的本地数据。异步请求时把状态恢复移至请求结束处，失败路径也要结束刷新。

```objc
#import <JobsOCRefresher/JobsOCRefresher.h>

__weak UITableView *weakTable = tableView;
tableView.jobs_byRefreshHeaderWithAction(^{
    [weakTable reloadData];
    [weakTable jobs_switchRefreshAt:JobsOCRefreshPositionHeader
                            toState:JobsOCRefreshStateIdle];
});
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCRefresher"]
  P --> A["UIScrollView 分类"]
  A --> B["触发刷新回调"]
  P -.-> D["JobsBlock · JobsLanMgr 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["拖动到刷新阈值"] --> B["UIScrollView 分类"] --> C["触发刷新回调"] --> D["恢复空闲状态"]
```

**数据库与版本**　刷新音效可以读取本地文件，业务列表和分页存储由宿主管理，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCRefresher.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCRefresher.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCRefresher@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsOCRefresher` 是 Jobs [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 侧刷新 / 加载更多组件，设计目标是保留 [**MJRefresh**](https://github.com/CoderMJLee/MJRefresh) 的低学习成本，同时补齐横向刷新、横向反向语义、统一状态机和动画热插拔。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、用途 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCRefresher` 通过 `UIScrollView` 分类挂载能力，`UITableView` 和 `UICollectionView` 可以共用。
- 支持纵向 `Header` / `Footer`，也支持横向 `Left` / `Right`。
- 横向支持两种语义模式：
  - `JobsOCRefreshHorizontalModeRefreshRightLoadLeft`：右拉刷新，左拉加载更多。
  - `JobsOCRefreshHorizontalModeLoadRightRefreshLeft`：右拉加载更多，左拉刷新。
- 状态机覆盖 `idle`、`pulling`、`ready`、`refreshing`、`ending`、`failed`、`disabled`、`noMoreData`、`removed`。
- 默认皮肤支持横向竖排文案与最近一次刷新时间；动画表现只依赖 `JobsRefreshAnimatorProtocol`，不再写死具体素材类型。
- `JobsFuseAnimation` 内置系统菊花、单图、多图定时轮播、GIF、Lottie、今日头条风格双三角和抖音风格双球动画。
- 配置阶段通过 `config.animator` 注入；挂载后通过 `jobs_replaceRefreshAnimator:atPosition:` 原位热替换，不重建刷新状态机。
- 默认配置开启刷新触发时的震动反馈，可用 `jobs_enableRefreshHaptics(NO)` 显式关闭；声音反馈可通过 `soundName` 或 `jobs_setRefreshSound` 指定主 bundle 内音频资源。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCRefresher@Pods
├── JobsOCRefresher.h
├── JobsOCRefresher.podspec
├── JobsPodspecKit.rb
├── README.md
├── Core  # 公开入口与核心实现，8 个文件
    └── JobsOCRefresher
        ├── JobsOCRefreshDefines
        │   ├── JobsOCRefreshDefines.h
        │   └── JobsOCRefreshDefines.m
        ├── JobsOCRefreshConfig
        │   ├── JobsOCRefreshConfig.h
        │   └── JobsOCRefreshConfig.m
        ├── JobsOCRefreshComponent
        │   ├── JobsOCRefreshComponent.h
        │   └── JobsOCRefreshComponent.m
        └── UIScrollView+JobsOCRefresher
            ├── UIScrollView+JobsOCRefresher.h
            └── UIScrollView+JobsOCRefresher.m
└── Tests/  # 独立回归，2 个文件
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、安装方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 默认核心：

  ```ruby
  pod 'JobsOCRefresher', :path => 'JobsOCModules/JobsOCRefresher@Pods'
  ```

- 动画实现统一由 `JobsFuseAnimation` 提供，`JobsOCRefresher` 会通过 podspec 自动接入，不再提供按具体素材类型拆分的子规格。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、使用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">4.1、纵向刷新 / 加载更多 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
__weak UITableView *weakTable = tableView;
tableView.jobs_byRefreshHeaderWithAction(^{
    /// 请求完成后恢复
    [weakTable jobs_switchRefreshAt:JobsOCRefreshPositionHeader
                             toState:JobsOCRefreshStateIdle];
});

tableView.jobs_byRefreshFooterWithAction(^{
    /// 没有更多数据时
    [weakTable jobs_switchRefreshAt:JobsOCRefreshPositionFooter
                             toState:JobsOCRefreshStateNoMoreData];
});
```

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">4.2、横向刷新 / 加载更多 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
collectionView.jobs_setHorizontalRefreshMode(JobsOCRefreshHorizontalModeRefreshRightLoadLeft);

[collectionView jobs_bySideRefreshAt:JobsOCRefreshPositionLeft
                               config:nil
                               action:^{
    [collectionView jobs_switchRefreshAt:JobsOCRefreshPositionLeft
                                 toState:JobsOCRefreshStateIdle];
}];

[collectionView jobs_bySideRefreshAt:JobsOCRefreshPositionRight
                               config:nil
                               action:^{
    [collectionView jobs_switchRefreshAt:JobsOCRefreshPositionRight
                                 toState:JobsOCRefreshStateIdle];
}];
```

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">4.3、震动 / 声音反馈 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
JobsOCRefreshConfig *config = JobsOCRefreshConfig.defaultHeaderConfig();
config.enablesHaptics = YES;
config.soundName = @"refresh.wav";

[tableView jobs_byRefreshHeaderWithConfig:config
                                   action:^{
    [tableView jobs_switchRefreshAt:JobsOCRefreshPositionHeader
                             toState:JobsOCRefreshStateIdle];
}];

tableView.jobs_enableRefreshHaptics(YES);
tableView.jobs_setRefreshSound(@"refresh.wav");
```

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">4.4、动画插件与热替换 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
JobsOCRefreshConfig *config = JobsOCRefreshConfig.defaultHeaderConfig();
config.showsText = NO;
config.animator = [[JobsTodayNewsRefreshView alloc] initWithConfig:JobsTodayNewsRefreshConfig.config()];

[tableView jobs_byRefreshHeaderWithConfig:config action:^{
    [tableView jobs_switchRefreshAt:JobsOCRefreshPositionHeader
                             toState:JobsOCRefreshStateIdle];
}];
```

```objc
id<JobsRefreshAnimatorProtocol> douyinAnimator =
    [[JobsDouyinRefreshView alloc] initWithConfig:JobsDouyinRefreshConfig.config()];
[tableView jobs_replaceRefreshAnimator:douyinAnimator
                            atPosition:JobsOCRefreshPositionHeader];
```

首次挂载没有旧动画视图时会直接安装新插件；运行时热替换只在旧视图存在时先停用并卸载，再挂载新视图并同步当前刷新状态。

其它内置实现：

```objc
config.animator = [[JobsImageRefreshView alloc] initWithImage:singleImage];
config.animator = [[JobsImageRefreshView alloc] initWithImages:images frameInterval:0.08];
config.animator = [[JobsGIFRefreshView alloc] initWithGIFNamed:@"refresh.gif"];
config.animator = [[JobsLottieRefreshView alloc] initWithAnimationNamed:@"refresh.json"];
```

业务自定义插件只需实现 `refreshAnimatorView`、`refreshAnimatorPreferredSize` 和 `refreshAnimatorApplyPhase:progress:`。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">五、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCRefresher.h`：聚合头，随 `Core` 子规格一起进入 Public Headers，外部固定通过 `<JobsOCRefresher/JobsOCRefresher.h>` 引用。
- `JobsOCRefreshDefines`：方向、位置、语义、横向模式与状态；刷新回调类型由 `JobsBlock` 统一承接。
- `JobsOCRefreshConfig`：触发距离、组件长度、文案、声音、震动、动画协议对象；默认文案走 `JobsLanMgr` 的 `.tr` 国际化入口。
- `JobsOCRefreshComponent`：把刷新状态映射为动画阶段，负责协议视图托管与布局，不识别具体动画类型。
- `UIScrollView+JobsOCRefresher`：挂载、切换状态、热替换动画、移除刷新组件。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、风险边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前 Core 不依赖 `MJRefresh` / `XZMRefresh`，行为由本 Pod 自己维护。
- 当前 Core 直接依赖 `JobsBlock`、`JobsLanMgr`、`JobsMakes`、`JobsOCDSL`、`JobsOCDefs` 和 `JobsFuseAnimation`；素材解码、计时和品牌动画继续留在动画框架内。
- 协议替换发生在当前刷新槽位中；正在刷新时替换，新插件会立即接收当前 `refreshing` 阶段。
- 修改 `podspec` 后建议执行 `pod install --no-repo-update`，并检查 `Pods/Pods.xcodeproj` 是否能正常展开 `Development Pods > JobsOCRefresher`。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">七、明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsSystemBackgroundColor` / `JobsSecondarySystemBackgroundColor`，正文、说明和占位文字使用 `JobsLabelColor` / `JobsSecondaryLabelColor` / `JobsPlaceholderTextColor`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer`、CoreText 或自绘上下文时，需要在主题通知或 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">八、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">8.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

由滚动视图分类托管刷新挂载与状态，Config 定义触发位置和策略，Component 展示文案、时间与动画。动画通过统一协议接入 JobsFuseAnimation，刷新治理与表现分离。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">8.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

挂载刷新组件 → 滚动产生拉动进度 → 到达条件触发刷新 → 业务完成后结束 → 更新状态/时间并恢复布局。

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
flowchart TD
    A["观察滚动距离"] --> B["下拉进度"]
    B --> C{"达到阈值并释放？"}
    C -->|否| A
    C -->|是| D["刷新状态与 inset 占位"]
    D --> E["业务回调发起加载"]
    E --> F{"宿主交付结果"}
    F -->|结束| G["收尾并恢复 inset"]
    F -->|失败或无更多| H["对应终态与表现"]
    G --> A
    D -.-> I["动画插件消费当前阶段"]
```

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">8.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 上下左右位置影响布局与触发距离，不能假定只有竖向下拉。
- replaceAnimator 支持原位替换表现，不能因此丢失当前进度和刷新状态。
- 刷新回调只表示触发，业务需要明确结束或无更多数据状态。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">8.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Defines/Config，再追踪 UIScrollView 分类的状态推进，最后看 Component 到动画协议的映射。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCRefresher.h](<./JobsOCRefresher.h>)
- [Core/JobsOCRefresher/JobsOCRefreshConfig/JobsOCRefreshConfig.h](<./Core/JobsOCRefresher/JobsOCRefreshConfig/JobsOCRefreshConfig.h>)
- [Core/JobsOCRefresher/UIScrollView+JobsOCRefresher/UIScrollView+JobsOCRefresher.h](<./Core/JobsOCRefresher/UIScrollView+JobsOCRefresher/UIScrollView+JobsOCRefresher.h>)
- [Core/JobsOCRefresher/JobsOCRefreshComponent/JobsOCRefreshComponent.h](<./Core/JobsOCRefresher/JobsOCRefreshComponent/JobsOCRefreshComponent.h>)
- [Core/JobsOCRefresher/JobsOCRefreshDefines/JobsOCRefreshDefines.h](<./Core/JobsOCRefresher/JobsOCRefreshDefines/JobsOCRefreshDefines.h>)

依赖与编译入口：[JobsOCRefresher.podspec](<./JobsOCRefresher.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsLanMgr`、`JobsMakes`、`JobsOCDSL`、`JobsOCDefs`、`JobsFuseAnimation`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-18" data-jobs-toc="v2">九、状态机与 inset 所有权 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

四个方向按实际安装的槽位独立处理；没有安装、仅安装一个方向或重复移除均为正常状态。替换同方向组件时先移除旧组件并归还旧 inset。

槽位记录自己追加的 inset 长度，只撤销这份贡献，不从当前动画器重新读取长度，也不把宿主的负 inset 夹到 0。移除、失败、禁用、无更多数据和正常结束均归还贡献；宿主修改其它边的 inset 会被保留。ending 动画的 generation 与当前状态必须匹配才可收尾，旧 completion 不能覆盖后续刷新。

`JobsOCRefreshStateFailed` 会执行失败动作；footer/side 的 NoMoreData 先结束正在运行的刷新。内部观察代理析构直接清理已注册的 KVO，不执行 weak getter。所有状态变更在主线程完成。

回归测试位于 `Tests/JobsOCRefresherStabilityTests/`。在包含该 Pod 的 XCTest 宿主中运行，覆盖以上生命周期和边界合同；源码编译通过不能替代这些行为断言。

## <span id="jobs-toc-heading-19" data-jobs-toc="v2">十、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 8 | 8 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-20" data-jobs-toc="v2">十一、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCRefresher
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsOCRefresher --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
