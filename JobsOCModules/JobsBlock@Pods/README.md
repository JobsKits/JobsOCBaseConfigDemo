# `JobsBlock`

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
  - [5.3、默认安装边界](#jobs-toc-heading-9)
  - [5.4、系统框架](#jobs-toc-heading-10)
  - [5.5、Pod 依赖](#jobs-toc-heading-11)
- [六、引用方式](#jobs-toc-heading-12)
- [七、资源说明](#jobs-toc-heading-13)
- [八、验证方式](#jobs-toc-heading-14)
- [九、风险说明](#jobs-toc-heading-15)
- [十、目录计数与安装边界](#jobs-toc-heading-16)
- [十一、本轮单元验证](#jobs-toc-heading-17)
- [十二、架构脉络与关键设计](#jobs-toc-heading-18)
  - [12.1、设计目的与职责划分](#jobs-toc-heading-19)
  - [12.2、运行脉络](#jobs-toc-heading-20)
  - [12.3、关键设计与边界](#jobs-toc-heading-21)
  - [12.4、阅读与重建顺序](#jobs-toc-heading-22)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：179（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**强类型回调定义**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsBlock/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

把常用参数和返回值组合成可复用的 Block 类型，让不同模块共享回调签名。

**适用环境**　`JobsBlock 1.0.4` · `iOS 12.0 及以上`　[JobsBlock.podspec](./JobsBlock.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[SDWebImage](https://github.com/SDWebImage/SDWebImage)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsBlock', :path => './JobsOCModules/JobsBlock@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsBlock
```

**调用示例**　label 为已创建的 UILabel，更新界面需在主线程执行。长期持有回调时检查闭包捕获关系。

```objc
#import <JobsBlock/JobsBlock.h>

jobsByStrBlock showStatus = ^(__kindof NSString *value) {
    label.text = value ?: @"";
};
showStatus(@"已同步");
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsBlock"]
  P --> A["jobsByStrBlock"]
  A --> B["执行回调体"]
  P -.-> D["SDWebImage"]
```

**关键流程图**

```mermaid
flowchart LR
  A["业务字符串"] --> B["jobsByStrBlock"] --> C["执行回调体"] --> D["更新界面文字"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsBlock.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsBlock.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsBlock@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `JobsBlock` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

补充描述：JobsBlock is a header-only Objective-C definitions library containing common block typedefs, business block typedefs, and parameterized block macro helpers used across Jobs projects.

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsBlock` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.4` |
| 平台 | `ios 12.0` |
| 摘要 | Objective-C block type definitions for Jobs projects. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/JobsBlock@Pods/JobsBlock.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 作为 Jobs 项目内的独立能力 Pod，向 App 或其它 Pod 提供 `JobsBlock` 相关能力。
- `JobsOCDeviceGuardConfiguration` 的 BOOL / NSUInteger 链式配置 Block 统一在 `JobsBlock.h` 声明，只前向声明配置类，不反向依赖设备安全 Pod。
- 当 `JobsBlock` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsBlock@Pods/
├── JobsBlock.podspec  # Pod 描述文件
├── README.md  # 当前自述
├── JobsPodspecKit.rb  # 本地 podspec 基座
├── Core/  # 公开入口与核心实现，8 个文件
├── LICENSE  # 许可证文件
└── Resource/  # 非代码资源，1 个文件
```

- `JobsBlock.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 当前包含 8 个文件，其中源码 / 头文件 8 个；按 Jobs 规范，它是 `JobsBlock` 对外公开 API 和核心实现的边界。
- 当前目录没有 `Support` 文件夹；如后续补内部兼容代码，优先放入 `Support` 并让 podspec 动态映射。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBlock.h`
- `JobsBlockDef.h`
- `JobsBlockHeader.h`
- `Core/**/*.h`
- `JobsRetUINavigationItemByNSStringBlock` 描述接收可空标题、返回原 `UINavigationItem` 的链式签名，由 `JobsOCDSL` 的 `UINavigationItem.byTitle(...)` 使用；通用请求参数绑定继续复用 `JobsRetNSObjectByIDBlock`。

- `Core/确定参数的Block/ReturnByCertainParametersBlock.h` 集中维护带返回值的确定参数 Block，`UITextView`、`UIBezierPath / CALayer / UIView` 方法型 DSL 相关返回类型统一从这里暴露。
- `JobsOCDSL` 新增系统类 DSL 时，所需 `JobsRet<Class>By<Type>Block` 统一先在 `ReturnByCertainParametersBlock.h` 查找；缺失时补在这里，避免 DSL 头文件私自定义 Block。
- `ReturnByCertainParametersBlock.h` 统一提供 `JobsRetUNUserNotificationCenterByDelegateBlock`、`JobsRetBarAppearanceByCorBlock`，并集中维护按钮任意组合状态的 `JobsRetBtnByImageAndControlStateBlock`、`JobsRetBtnByCorAndControlStateBlock`、`JobsRetBtnByStringAndControlStateBlock`、`JobsRetBtnByAttributedStringAndControlStateBlock`、`JobsRetBtnBySymbolConfigurationAndControlStateBlock` 以及状态型 Symbol Configuration 查询 `JobsRetSymbolConfigurationByControlStateBlock`；业务 Pod 不再私自声明同签名 Block。
- `ReturnByCertainParametersBlock.h` 统一提供 `UIStackView` 与 `UISwitch` 返回型 Block，供布局轴、分布、对齐、间距以及开关状态 / 颜色 DSL 返回当前主对象。
- `VoidByCertainParametersBlock.h` 与 `ReturnByCertainParametersBlock.h` 分别提供 `UISegmentedControl` 创建回调和链式返回 Block，供 `JobsMakes` / `JobsOCDSL` 共同复用。
- `VoidByCertainParametersBlock.h` 集中提供 `UIAction` / `UIMenu` / `UIContextMenuConfiguration` / `UINib` / `UIBarButtonItem` 工厂回调，以及 `UIView` 普通动画、options、spring 和 transition 终止动作签名。
- `ReturnByCertainParametersBlock.h` 提供圆角矩形与指定圆角的 `UIBezierPath` 工厂 Block；弧线工厂与 `addArcWithCenter:` 参数完全相同，直接复用 `JobsRetBezierPathByAddArcBlock`，不重复定义同签名 Block。
- `UIContextualAction` 与 `UISwipeActionsConfiguration` 的创建回调 / 链式返回 Block 统一由 `JobsBlock` 暴露，供滑动操作工厂和图片、颜色、标题、全滑触发属性 DSL 复用。
- `UIBarAppearance`、`UINavigationBarAppearance`、`UINavigationBar` 与 `UITabBar` 的返回型 Block 按属性所属层集中维护；父类背景 / 阴影能力不在子类重复定义。
- `JobsBlock.h` 提供 `JobsRetOCGraphicCaptchaViewByFontBlock`，供自建 `JobsOCGraphicCaptchaView+DSL` 复用；对应类型只在 `JobsBlockHeader.h` 前向声明，不反向依赖业务 Pod。
- `ReturnByCertainParametersBlock.h` 提供 `JobsOCCalendar` 数据源、代理链式返回 Block；类型和协议只在 `JobsBlockHeader.h` 前向声明，避免 `JobsBlock` 反向依赖日历 Pod。
- `JobsBlock.h` 暴露 `JobsRetUIViewModelByJobsByTextModelBlockBlock`、`JobsRetUIButtonModelByJobsByTextModelBlockBlock` 等嵌套 Model 配置返回类型，用于 `JobsModelDSL` 在大 Model 里回调配置子 Model 后继续返回自身。
- `JobsBlock.h` / `ReturnByCertainParametersBlock.h` 暴露 `FSCalendar` 子对象配置相关 Block 类型，用于 `JobsOCDSL` 在 `appearance`、`calendarHeaderView`、`swipeToChooseGesture` 回调配置后继续返回主 `FSCalendar`。
- `JobsBlock.h` / `ReturnByCertainParametersBlock.h` 统一承接 `JobsOCDSL` 第三方 DSL 所需 Block typedef，包括 `YTKNetwork`、`GKNavigationBar`、`ZFPlayer`、`Texture` 的链式配置返回类型。
- `JobsBlock.h` 集中提供 `CMMotionManager` 的频率、启停、队列回调和参考坐标系链式返回 Block；回调参数类型来自 `CoreMotion`，DSL 头不再重复声明 typedef。
- `JobsBlock.h` 提供 `jobsByGKCustomNavigationBarBlock` 与 `JobsRetGKNavVCByNavigationBarBlock`，让控制器通过 `byGKNavigationBarBlock(...)` 配置 GK 导航栏子对象后仍返回原控制器继续主链。
- `HXPhotoPickerObjC` 相关 DSL 需要的 `HXPhotoView`、`HXPhotoManager`、`HXPhotoConfiguration` Block 别名统一在 `JobsBlock.h` 暴露，协议 / 类向前声明集中放在 `JobsBlockHeader.h`。
- `JobsOCTimerMgr` 相关 DSL 的 `JobsTimerMgr` 与内部 `_JobsTimerMgrEntry` 返回型 Block 统一由 `JobsBlock.h` 管理；其中包含 Scope upsert、实例安全取消和 Scope 生命周期链式签名，相关类向前声明集中放在 `JobsBlockHeader.h`。
- `JobsPresentTransitionMgr` 的配置回调使用 `jobsByPresentTransitionManagerBlock`，由 `JobsBlock.h` 统一暴露，类向前声明集中放在 `JobsBlockHeader.h`。
- `VoidByCertainParametersBlock.h` 暴露常用数据容器配置 Block，包括 `jobsByMutableIndexSetBlock`，供 `JobsMakes` 创建可变索引集合时复用。
- `VoidByCertainParametersBlock.h` 统一承接 `JobsOCRefresher` 的 `JobsOCRefreshActionBlock` 别名和 `jobsByOCRefreshConfigBlock` 配置回调，避免业务 Pod 内散落同签名 Block。
- `JobsBlockHeader.h` 集中维护向前声明，避免 `@class` / `@protocol` 分散在业务头文件中。
- `JobsBlockHeader.h` 对 `YTKNetwork`、`GKNavigationBar`、`ZFPlayer`、`Texture` 采用条件导入和能力宏；`JobsBlock.podspec` 不因此强制新增这些第三方依赖。
- OC `byPods` 分支自建 Pod、应用 / Demo 与 OC `main` 分支中 Jobs 自维护的 0 / 1 入参功能方法统一使用本模块的 Block typedef；类型只按“返回类型 + 入参类型”去重，不在业务头文件重复声明。
- 普通 Jobs 功能 API 直接改为无参 getter 返回 Block；系统回调、协议、Target-Action、Runtime 等固定 ABI 保留原 selector trampoline，功能内核收入 `jobsXxx` Block 门面。两种形态都只改 API 表达，不改副作用顺序和业务返回值。
- 固定 ABI trampoline 必须通过 `JobsBlockInstanceMethodIMP` / `JobsBlockClassMethodIMP` 绑定当前定义类取得 Block 门面，不能使用 `self.jobsXxx` 动态派发；Runtime helper 同时兼容 `NSObject` 与 `NSProxy`，并避免父子类生命周期在 `[super ...]` 链路中回跳递归。
- Block 捕获实例时统一使用 `@jobs_weakify(self)` / `@jobs_strongify(self)`；`JobsBlock` 自身为避免对 `JobsOCDefs` 形成反向循环，是保留显式 `__weak` / `__strong` 的唯一底层例外。
- 属性、协议和跨模块公开 getter 保留原 selector 与原返回类型，另设 `jobsXxx` Block 门面；协议声明与实现返回类型必须完全一致。
- `dealloc` 不调用会创建弱引用的 Block 门面；析构清理保留传统入口。可能为 `nil` 的接收者必须先守卫，不能直接执行其返回的 Block。
- Block getter 的返回类型必须显式 `_Nonnull`；新增 Model、控制器或业务对象 DSL 时，先按签名复用本模块 typedef，缺失才在这里补齐。应用层不直接赋值：在属性真实宿主提供返回该具体类型的 Block，子模型配置结束后继续返回主对象，保证整段调用一链到底。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBlock.h`
- `JobsBlockDef.h`
- `JobsBlockHeader.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Foundation`
- `UIKit`
- `CoreMotion`
- `MessageUI`
- `QuartzCore`
- `Metal`

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `SDWebImage`

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<JobsBlock/JobsBizBlock.h>)
#import <JobsBlock/JobsBizBlock.h>
#else
#import "JobsBizBlock.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- 如果 `JobsBizBlock.h` 不是最终公开入口，请先修正 `JobsBlock.podspec` 的 `public_header_files` 和入口头设计，再修改调用方。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前目录扫描到资源类文件 1 个，`Resource` 目录文件 1 个。
- podspec 资源声明如下：

- 资源通过当前 podspec 的 `resources` / `resource_bundles` 映射；物理文件计数与运行时复制范围分别核对。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `JobsBlock` 后，优先按风险从低到高验证：

```shell
ruby -c JobsBlock.podspec
```

```shell
pod lib lint JobsBlock.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 第三方 DSL Block typedef 只在对应第三方头文件可见时启用；调用方应由 `JobsOCDSL` 这类上层 Pod 持有第三方依赖，不要反向要求 `JobsBlock` 兜底安装所有第三方 Pod。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 8 | 8 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/` | 1 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级资源直接复制映射：`Resource/**/*.{png,jpg,jpeg,gif,webp,svg,pdf,json,plist,bundle,xib,nib,storyboard,xcassets,strings,stringsdict,ttf,otf,mp3,mp4,wav,caf,aiff}`。

`Resource/icon.png` 用于文档展示，podspec 通过 `exclude_files` 排除运行时资源复制，同时 `preserve_paths` 保留文件以供文档使用。这样避免通用 `icon.png` 名称在宿主资源中发生冲突；已有业务图片 / bundle 的查找位置沿用原合同。

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">十一、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 已配置独立 Stability 测试；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsBlock
```

`Stability` 测试入口为 `JobsBlock-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>

- QuartzCore 子类 DSL 已同步补齐返回当前子类类型的通用 Block typedef，避免链式调用中从 CAShapeLayer/CAGradientLayer 等降级为 CALayer。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-18" data-jobs-toc="v2">十二、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">12.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

为 OC 各模块提供共享的 Block 类型语言。按有/无返回值、确定/不定参数及业务类型分组，NSObject 的回调属性工具负责挂载回调，类型声明本身不执行业务。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">12.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

定义匹配输入/输出的 Block 类型 → 接口使用该类型 → 对象保存回调 → 业务时机触发。

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">12.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 回调参数、可空性和返回对象类型是调用契约，不能只按名称生成 void Block。
- 类型别名、回调存储和回调执行分属不同职责；存入 Block 不等于立即调用。
- 底层类型层应控制依赖方向，避免为某个业务类型引入整套上层实现。

### <span id="jobs-toc-heading-22" data-jobs-toc="v2">12.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看聚合头和基础返回/参数类型，再进入业务类型与 NSObject 回调存储；重建依赖模块前先建立最小公共类型集。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsBlock.h](<./JobsBlock.h>)
- [JobsBlockDef.h](<./JobsBlockDef.h>)
- [JobsBlockHeader.h](<./JobsBlockHeader.h>)
- [Core/JobsBizBlock/JobsBizBlock.h](<./Core/JobsBizBlock/JobsBizBlock.h>)
- [Core/Tools/NSObject+CallBackInfoByBlock/NSObject+CallBackInfoByBlock.h](<./Core/Tools/NSObject+CallBackInfoByBlock/NSObject+CallBackInfoByBlock.h>)

依赖与编译入口：[JobsBlock.podspec](<./JobsBlock.podspec>)。其中根级依赖声明包括 `SDWebImage`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。
