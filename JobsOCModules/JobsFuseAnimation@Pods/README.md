# `JobsFuseAnimation`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、功能说明](#jobs-toc-heading-2)
- [二、接入示例](#jobs-toc-heading-3)
- [三、目录边界](#jobs-toc-heading-4)
- [四、验证方式](#jobs-toc-heading-5)
- [五、架构脉络与关键设计](#jobs-toc-heading-6)
  - [5.1、设计目的与职责划分](#jobs-toc-heading-7)
  - [5.2、运行脉络](#jobs-toc-heading-8)
  - [5.3、关键设计与边界](#jobs-toc-heading-9)
  - [5.4、阅读与重建顺序](#jobs-toc-heading-10)
- [六、目录计数与安装边界](#jobs-toc-heading-11)
- [七、本轮单元验证](#jobs-toc-heading-12)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：141（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**刷新指示与融合动画**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsFuseAnimation/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

为刷新状态提供双点跳动、图片、GIF 等指示动画，也可在视图上发射气泡。

**适用环境**　`JobsFuseAnimation 1.1.0` · `iOS 12.0 及以上`　[JobsFuseAnimation.podspec](./JobsFuseAnimation.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsOCTimer](../JobsOCTimer@Pods/.官网/index.html)、[lottie-ios](https://github.com/airbnb/lottie-ios)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsFuseAnimation', :path => './JobsOCModules/JobsFuseAnimation@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsFuseAnimation
```

**调用示例**　示例展示双点指示器。请求完成、失败或取消时调用 indicator.byStop()，防止持续播放。

```objc
#import <JobsFuseAnimation/JobsFuseAnimation.h>

JobsDouyinRefreshConfig *config = JobsDouyinRefreshConfig.config();
JobsDouyinRefreshView *indicator = [[JobsDouyinRefreshView alloc] initWithConfig:config];
indicator.frame = (CGRect){CGPointMake(40, 80), [config indicatorSize]};
[self.view addSubview:indicator];
indicator.byStart();
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsFuseAnimation"]
  P --> A["JobsDouyinRefreshView"]
  A --> B["按配置驱动双点运动"]
  P -.-> D["JobsOCDefs · JobsBlock 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["刷新开始"] --> B["JobsDouyinRefreshView"] --> C["按配置驱动双点运动"] --> D["加载状态指示"]
```

**数据库与版本**　GIF 刷新视图可读取本地文件，帧和动画进度由运行时管理，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsFuseAnimation.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsFuseAnimation.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsFuseAnimation@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsFuseAnimation` 是 OC 版本地 Pod，对齐 Swift 项目里的 `JobsFuseAnimation`：提供长按导火索外圈、按压放大、持续冒泡、资源音效反馈，以及可插拔刷新动画族。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、功能说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 外圈使用 `CAShapeLayer` 画在视图自身 `bounds` 内侧，`masksToBounds` 场景仍可见。
- 增长阶段由 `CADisplayLink` 驱动，松手后按当前进度退潮到 0，再短暂淡出移除。
- `JobsFuseOuterRingConfig` 提供链式配置入口。
- `byFuseTapScale` 提供点击后先放大再回弹的按钮反馈动画。
- `JobsFuseBubbleConfig` 管理冒泡发射间隔、上浮距离、漂移、缩放和并发上限。
- `byFuseBubbleStartInView:config:bubbleProvider:onEmit:` 只负责动画，冒泡内容、手势状态和震动由业务层负责。
- `byFusePlaySound:` 从 App 或内嵌资源 Bundle 查找音频，并缓存 `SystemSoundID` 供连续反馈复用。
- `byFusePlaySystemSound:` 仅播放调用方已创建并负责管理的有效 `SystemSoundID`。
- 开启“减少动态效果”时，冒泡自动降级为短距离淡出。
- `JobsDouyinRefreshView` 使用红、绿双球交叉换位、上下错峰跳跃和尺度切换表达刷新状态。
- `JobsDouyinRefreshConfig` 可配置颜色、球径、水平行程、跳跃高度和单轮时长。
- 双球刷新视图提供 `byStart` / `byPause` / `byResume` / `byStop`，离开 window、进入后台或开启“减少动态效果”时自动暂停空间运动。
- `JobsRefreshAnimatorProtocol` 是刷新宿主与表现层之间的唯一契约，统一接收下拉、松手、刷新、结束和停用状态。
- `JobsSystemRefreshView`：系统菊花。
- `JobsImageRefreshView`：单图静态展示；多图使用 `JobsTimer` 轮播。
- `JobsGIFRefreshView`：支持资源名、文件路径和 `NSData`。
- `JobsLottieRefreshView`：下拉进度同步 Lottie 进度，刷新时循环播放。停止与“减少动态效果”分支直接调用原生 `[lottieView stop]`，随后分别保留进度 0 / 1 的设置；避免点式 `.stop` 被计时器的 `getter=isStop` 属性解析为错误消息。验证结果见本 README 统一验收记录。
- `JobsTodayNewsRefreshView`：按录屏还原红色轮廓的“蝴蝶结 → 左尖三角 → 四边形 → 右尖三角 → 蝴蝶结”循环形变。
- `JobsDouyinRefreshView`：红、绿双球交叉换位、上下错峰跳跃。
- 品牌动画会响应 App 前后台与“减少动态效果”，避免离屏空转。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、接入示例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#import <JobsFuseAnimation/JobsFuseAnimation.h>

JobsFuseOuterRingConfig *config = JobsFuseOuterRingConfig.config()
    .byLineWidth(4)
    .byStrokeColor(UIColor.whiteColor)
    .byTrackColor([UIColor.whiteColor colorWithAlphaComponent:0.22])
    .byGrowDuration(1.2)
    .byRepeatsWhileHolding(NO);

[button byFusePressStart:config scale:1.18];
button.byFusePressStop(YES);
button.byFusePlaySound(@"Sound.wav");
```

```objc
[sourceView byFuseBubbleStartInView:self.view
                              config:JobsFuseBubbleConfig.config()
                      bubbleProvider:^__kindof UIView *{
    return UIImageView.new;
} onEmit:nil];

sourceView.byFuseBubbleStop();
```

```objc
JobsDouyinRefreshConfig *refreshConfig = JobsDouyinRefreshConfig.config()
    .byRedColor(RGB_COLOR(254, 44, 85))
    .byGreenColor(RGB_COLOR(37, 244, 238));
JobsDouyinRefreshView *refreshView = [[JobsDouyinRefreshView alloc] initWithConfig:refreshConfig];

refreshView.byStart();
refreshView.byPause();
refreshView.byResume();
refreshView.byStop();
```

作为刷新插件时，不需要手动控制播放：

```objc
#import <JobsOCRefresher/JobsOCRefresher.h>

JobsOCRefreshConfig *config = JobsOCRefreshConfig.defaultHeaderConfig();
config.showsText = NO;
config.animator = [[JobsTodayNewsRefreshView alloc] initWithConfig:JobsTodayNewsRefreshConfig.config()];

[scrollView jobs_replaceRefreshAnimator:[[JobsDouyinRefreshView alloc] initWithConfig:JobsDouyinRefreshConfig.config()]
                             atPosition:JobsOCRefreshPositionHeader];
```

自定义动画只需实现三个协议方法：返回宿主视图、声明首选尺寸、消费刷新阶段与下拉进度。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsFuseAnimation.h`：公开聚合头。
- `Core/JobsFuseAnimation/JobsFuseOuterRingConfig.*`：外圈动画配置对象。
- `Core/JobsFuseAnimation/JobsFuseBubbleConfig.*`：冒泡动画配置对象。
- `Core/JobsFuseAnimation/JobsDouyinRefreshConfig.*`：双球刷新动画配置对象。
- `Core/JobsFuseAnimation/JobsDouyinRefreshView.*`：双球刷新动画视图。
- `Core/JobsFuseAnimation/JobsRefreshAnimatorProtocol.*`：刷新表现层插件协议。
- `Core/JobsFuseAnimation/JobsSystemRefreshView.*`：系统刷新插件。
- `Core/JobsFuseAnimation/JobsImageRefreshView.*`：单图与多图轮播刷新插件。
- `Core/JobsFuseAnimation/JobsGIFRefreshView.*`：GIF 刷新插件。
- `Core/JobsFuseAnimation/JobsLottieRefreshView.*`：Lottie 刷新插件。
- `Core/JobsFuseAnimation/JobsTodayNewsRefreshConfig.*`：今日头条风格配置。
- `Core/JobsFuseAnimation/JobsTodayNewsRefreshView.*`：今日头条红色轮廓形变刷新插件。
- `Core/JobsFuseAnimation/UIView+JobsFuseAnimation.*`：`UIView` 动画分类。
- `JobsPodspecKit.rb`：本地 podspec 基座。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsFuseAnimation.podspec
```

```shell
pod install --no-repo-update
```

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

将品牌刷新动效、图片/GIF/Lottie 动画及视图动画封装成表现组件。每种效果由配置描述尺寸、颜色和时间，动画视图负责绘制与播放，通过刷新动画协议与外部状态机协作。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择动画类型与配置 → 创建动画视图 → 接收阶段/进度 → 播放、暂停或结束 → 替换时清理旧动画。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 刷新视图初始化 Block 显式使用 `self->_contentLayer`、`self->_markLayer` 和圆点图层成员，保持原有图层创建与添加顺序，避免额外捕获原始 `self`。

- 刷新状态机属于 Refresher，动画组件不能自行触发网络请求或决定刷新是否完成。
- 尺寸、周期和运动范围都是配置的一部分，不能仅用动画名称表达完整效果。
- 资源型动画依赖对应文件与运行库；几何绘制型动画则依赖图层/路径，重建方式不同。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先选一种动画读配置与视图，再看公共协议的阶段映射；保持状态治理与表现层可替换。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsFuseAnimation.h](<./JobsFuseAnimation.h>)
- [Core/JobsFuseAnimation/JobsFuseOuterRingConfig/JobsFuseOuterRingConfig.h](<./Core/JobsFuseAnimation/JobsFuseOuterRingConfig/JobsFuseOuterRingConfig.h>)
- [Core/JobsFuseAnimation/UIView+JobsFuseAnimation/UIView+JobsFuseAnimation.h](<./Core/JobsFuseAnimation/UIView+JobsFuseAnimation/UIView+JobsFuseAnimation.h>)
- [Core/JobsFuseAnimation/JobsDouyinRefreshConfig/JobsDouyinRefreshConfig/JobsDouyinRefreshConfig.h](<./Core/JobsFuseAnimation/JobsDouyinRefreshConfig/JobsDouyinRefreshConfig/JobsDouyinRefreshConfig.h>)
- [Core/JobsFuseAnimation/JobsDouyinRefreshView/JobsDouyinRefreshView/JobsDouyinRefreshView.h](<./Core/JobsFuseAnimation/JobsDouyinRefreshView/JobsDouyinRefreshView/JobsDouyinRefreshView.h>)

依赖与编译入口：[JobsFuseAnimation.podspec](<./JobsFuseAnimation.podspec>)。其中根级依赖声明包括 `JobsOCDefs`、`JobsBlock`、`JobsOCDSL`、`JobsMakes`、`JobsOCTimer`、`lottie-ios`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 23 | 23 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/`（无目录） | 0 | 0 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">七、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 无独立 Stability 回归；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsFuseAnimation
```

当前没有 `Stability` test_spec；单独 Pod 的编译覆盖不能等同于行为测试通过，集成场景由宿主验收。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
