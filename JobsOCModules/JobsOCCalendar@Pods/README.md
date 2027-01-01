# `JobsOCCalendar`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、用途](#jobs-toc-heading-2)
  - [1.1、适用场景](#jobs-toc-heading-3)
  - [1.2、能力边界](#jobs-toc-heading-4)
- [二、核心差异](#jobs-toc-heading-5)
- [三、目录结构](#jobs-toc-heading-6)
- [四、公开能力](#jobs-toc-heading-7)
  - [4.1、引用方式](#jobs-toc-heading-8)
  - [4.2、创建入口](#jobs-toc-heading-9)
  - [4.3、稳定性 API](#jobs-toc-heading-10)
- [五、依赖关系](#jobs-toc-heading-11)
- [六、验证方式](#jobs-toc-heading-12)
- [七、风险说明](#jobs-toc-heading-13)
- [八、明暗主题契约](#jobs-toc-heading-14)
- [九、架构脉络与关键设计](#jobs-toc-heading-15)
  - [9.1、设计目的与职责划分](#jobs-toc-heading-16)
  - [9.2、运行脉络](#jobs-toc-heading-17)
  - [9.3、关键设计与边界](#jobs-toc-heading-18)
  - [9.4、阅读与重建顺序](#jobs-toc-heading-19)
- [十、目录计数与安装边界](#jobs-toc-heading-20)
- [十一、本轮单元验证](#jobs-toc-heading-21)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：136（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**可切换周月的日历**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCCalendar/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

在排班或预约页面切换周视图与月视图，支持多选日期和定制日期单元格。

**适用环境**　`JobsOCCalendar 1.0.0` · `iOS 12.0 及以上`　[JobsOCCalendar.podspec](./JobsOCCalendar.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCCalendar', :path => './JobsOCModules/JobsOCCalendar@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCCalendar
```

**调用示例**　示例预选今天。宿主负责布局日历，业务标记和选择事件分别通过数据源与代理接入。

```objc
#import <JobsOCCalendar/JobsOCCalendarHeader.h>

JobsOCCalendar *calendar = [JobsOCCalendar new];
calendar.byScope(JobsOCCalendarScopeMonth)
        .byAllowsMultipleSelection(YES);
calendar.selectDate([NSDate date]);
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCCalendar"]
  P --> A["JobsOCCalendar"]
  A --> B["按周或月排列日期"]
  P -.-> D["JobsBlock · JobsMakes 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["待选日期"] --> B["JobsOCCalendar"] --> C["按周或月排列日期"] --> D["更新选中日期"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCCalendar.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCCalendar.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCCalendar@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsOCCalendar` 是 Jobs OC 工程里的独立日历控件。它不继承、不包裹、不依赖任何第三方日历视图，内部自己负责年月标题、星期栏、日期格、选中态、翻页、最小/最大日期、节假日副标题和安全刷新。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、用途 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-3" data-jobs-toc="v2">1.1、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Demo、业务页、组件页需要稳定的月历视图，同时希望避免横竖屏、宽度变化、异步刷新导致的日历错位。
- 业务层需要通过 `JobsOCCalendarDataSource`、`JobsOCCalendarDelegate` 和 `JobsOCCalendarAppearance` 配置标题、副标题、日期范围、选中态和外观。
- 需要把日历能力收口成 Jobs 自己可控、可审计、可继续扩展的本地 Pod。

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">1.2、能力边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCCalendar` 继承 `UIView`，内部固定 7 列、最多 6 行日期格，年月标题始终按自身 bounds 居中。
- `JobsOCCalendar` 的目标是替代旧日历入口；后续新能力应继续落在 Jobs 自己的 API 和实现里。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">二、核心差异 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 维度 | 旧第三方入口 | JobsOCCalendar |
| --- | --- | --- |
| 来源关系 | 第三方控件在主工程中直接暴露 | Jobs 自研 `UIView`，无第三方日历依赖 |
| 功能覆盖 | 日历 UI、数据源、代理、外观和选择能力由外部控件提供 | Jobs 自己实现年月、星期、日期、占位日期、选择、多选、翻页、范围限制、副标题和事件点 |
| 布局刷新 | 依赖调用方正确处理 frame / constraints 变化 | bounds 变化后自动触发布局刷新，并可防抖 reload |
| Header 对齐 | 初次布局或约束变化后，年月标题可能被内部滚动状态影响 | 年月标题是普通 `UILabel`，frame 按当前 bounds 计算，默认居中 |
| 线程边界 | 调用方需要保证 UI 操作在主线程 | `reloadData` / `jobsReloadDataSafely` 自动回到主线程 |
| Jobs 集成 | 业务层感知外部 API 命名 | 业务层只感知 `JobsOCCalendar`、`JobsOCCalendarDataSource` 和 `JobsOCCalendarDelegate` |

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCCalendar@Pods
├── JobsOCCalendarHeader.h
├── JobsOCCalendar.podspec
├── LICENSE
├── README.md
└── Core  # 公开入口与核心实现，7 个文件
    ├── JobsOCCalendar
    │   ├── JobsOCCalendar.h
    │   └── JobsOCCalendar.m
    ├── JobsOCCalendarDefines
    │   └── JobsOCCalendarDefines.h
    ├── JobsOCCalendarAppearance
    │   ├── JobsOCCalendarAppearance.h
    │   └── JobsOCCalendarAppearance.m
    └── JobsOCCalendarDayCell
        ├── JobsOCCalendarDayCell.h
        └── JobsOCCalendarDayCell.m
```

- `JobsOCCalendarHeader.h` 位于 Pod 根目录，是对外公共入口头；`Core/JobsOCCalendar/JobsOCCalendar.h` 是真实 `JobsOCCalendar` 类头，因同名类头已存在，不再另建同名根聚合头，避免 public header 冲突。
- `Core` 只放对外暴露的代码文件，多组 `*.h` / `*.m` 已按同名文件夹分组。
- 当前 Pod 暂无 `Support` 和 `Resource`；后续内部支援代码放 `Support`，图片、bundle、声音、json、`*.xcprivacy` 等非代码资源放 `Resource`，`README.md` 保持在 Pod 根目录。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">四、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">4.1、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsOCCalendar/JobsOCCalendarHeader.h>)
#import <JobsOCCalendar/JobsOCCalendarHeader.h>
#else
#import "JobsOCCalendarHeader.h"
#endif
```

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">4.2、创建入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
JobsOCCalendar *calendar = jobsMakeJobsOCCalendar(^(__kindof JobsOCCalendar * _Nullable calendar) {
    calendar
        .byDataSource(self)
        .byDelegate(self);
    calendar.allowsMultipleSelection = YES;
});
```

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">4.3、稳定性 API <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| API | 说明 |
| --- | --- |
| `jobsAutomaticallyInvalidateLayoutOnBoundsChange` | bounds 变化时在当前 `layoutSubviews` 完成排版，不在布局回调内再次同步 `layoutIfNeeded` |
| `jobsReloadDataAfterBoundsChange` | bounds 变化后在下一轮主线程防抖 reload |
| `jobsInvalidateCalendarLayout` | 手动触发内部布局刷新 |
| `jobsReloadDataSafely` | 主线程安全刷新日历 |
| `setCurrentPage:animated:` | 切换当前月份 |
| `selectDate:` / `deselectDate:` | 主动选中或取消日期 |

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">五、依赖关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 依赖 | 用途 |
| --- | --- |
| `JobsBlock` | 统一承接 `byDataSource` / `byDelegate` 链式返回 Block |
| `JobsMakes` | 统一创建内部 `UIView`、`UILabel` 和 `UIImageView` |
| `JobsOCDSL` | 使用链式属性、事件与视图装配 API |
| `JobsOCDefs` | 使用 Jobs 属性宏和基础定义 |

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsOCCalendar.podspec
pod install --no-repo-update
```

完成 `pod install` 后，还应确认 `Pods/Pods.xcodeproj` 能打开，`JobsOCCalendar` target 存在，并编译使用日历功能的 App scheme。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">七、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 日历初始化功能 Block 显式写入 `self->_currentPage`，保留原有日期归一化与初始化顺序，避免隐式捕获原始 `self`。

- `JobsOCCalendar` 目前主打月历稳定渲染、翻页、选择、范围限制和基础外观；复杂农历、跨时区业务规则、深度自定义 cell 需要在 Jobs API 上继续扩展。
- `JobsOCCalendarDayCell` 是 `UIControl` 子类，点按通过 `onJobsTap` Block 链式入口绑定，不使用按钮专属 `onClickBy`。
- 如果业务页仍然给日历设置大于屏幕的固定宽度，JobsOCCalendar 会尽量稳定内部布局，但正确做法仍然是让外层约束限制在 safe area / 父视图宽度内。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">八、明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsSystemBackgroundColor` / `JobsSecondarySystemBackgroundColor`，正文、说明和占位文字使用 `JobsLabelColor` / `JobsSecondaryLabelColor` / `JobsPlaceholderTextColor`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer`、CoreText 或自绘上下文时，需要在主题通知或 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">九、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">9.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

由日历容器、日期 Cell、Appearance 和公共定义组成自研日历。容器根据 Calendar、当前页和 scope 组织日期，数据源提供内容，delegate 接收选择和页面变化，外观对象统一样式。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">9.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

确定月份/周范围 → 生成日期单元 → 应用占位和外观 → 响应滚动或日期选择 → 更新页与选择集合。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">9.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前页、今天与已选日期是不同状态。
- 多选、滑动选择和占位日期策略分别影响交互与布局。
- 月份变化可能影响高度，bounds 变化后的布局失效与 reload 策略需按配置处理。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">9.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看 scope/placeholder 定义和容器公开接口，再看 DayCell/Appearance；先重建日期模型，再重建布局与选择。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsOCCalendar/JobsOCCalendar.h](<./Core/JobsOCCalendar/JobsOCCalendar.h>)
- [JobsOCCalendarHeader.h](<./JobsOCCalendarHeader.h>)
- [Core/JobsOCCalendarAppearance/JobsOCCalendarAppearance.h](<./Core/JobsOCCalendarAppearance/JobsOCCalendarAppearance.h>)
- [Core/JobsOCCalendarDayCell/JobsOCCalendarDayCell.h](<./Core/JobsOCCalendarDayCell/JobsOCCalendarDayCell.h>)
- [Core/JobsOCCalendarDefines/JobsOCCalendarDefines.h](<./Core/JobsOCCalendarDefines/JobsOCCalendarDefines.h>)

依赖与编译入口：[JobsOCCalendar.podspec](<./JobsOCCalendar.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsMakes`、`JobsOCDSL`、`JobsOCDefs`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-20" data-jobs-toc="v2">十、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 7 | 7 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-21" data-jobs-toc="v2">十一、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 已配置独立 Stability 测试；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCCalendar
```

`Stability` 测试入口为 `JobsOCCalendar-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
