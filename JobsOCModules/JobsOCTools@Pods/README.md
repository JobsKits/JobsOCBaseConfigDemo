# `JobsOCTools`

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
- [十、明暗主题契约](#jobs-toc-heading-16)
- [十一、架构脉络与关键设计](#jobs-toc-heading-17)
  - [11.1、设计目的与职责划分](#jobs-toc-heading-18)
  - [11.2、运行脉络](#jobs-toc-heading-19)
  - [11.3、关键设计与边界](#jobs-toc-heading-20)
  - [11.4、阅读与重建顺序](#jobs-toc-heading-21)
- [十二、验证码与致命信号边界](#jobs-toc-heading-22)
- [十三、目录计数与安装边界](#jobs-toc-heading-23)
- [十四、本轮单元验证](#jobs-toc-heading-24)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：240（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**通用界面与应用工具**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCTools/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

集中提供应用级工具和可复用视图，例如用配置对象组装自定义底部标签栏。

**适用环境**　`JobsOCTools 0.0.1` · `iOS 12.0 及以上`　[JobsOCTools.podspec](./JobsOCTools.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[FDFullscreenPopGesture](../FDFullscreenPopGesture@Pods/.官网/index.html)、[FSCalendar](https://github.com/WenchaoD/FSCalendar)、[Masonry](https://github.com/SnapKit/Masonry)、[PPBadgeView](https://github.com/jkpang/PPBadgeView)、[ReactiveObjC](https://github.com/ReactiveCocoa/ReactiveObjC)、[SocketRocket](https://github.com/facebookincubator/SocketRocket)、[ZFPlayer](https://github.com/renzifeng/ZFPlayer)、[lottie-ios](https://github.com/airbnb/lottie-ios)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsModelDSL](../JobsModelDSL@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsCryptography](../JobsCryptography@Pods/.官网/index.html)、[JobsStringUtils](../JobsStringUtils@Pods/.官网/index.html)、[JobsOCTimer](../JobsOCTimer@Pods/.官网/index.html)、[JobsCountdownBtn](../JobsCountdownBtn@Pods/.官网/index.html)、[JobsOCGraphicCaptcha](../JobsOCGraphicCaptcha@Pods/.官网/index.html)、[JobsSuspend](../JobsSuspend@Pods/.官网/index.html)、[JobsOCKeyboardMgr](../JobsOCKeyboardMgr@Pods/.官网/index.html)、[JobsByOCPods](../JobsByOCPods@Pods/.官网/index.html)、[JobsAppTools](../JobsAppTools@Pods/.官网/index.html)、[TFPopupExtra](../TFPopupExtra@Pods/.官网/index.html)、[JobsHotLabel](../JobsHotLabel@Pods/.官网/index.html)、[JobsDeviceInfo](../JobsDeviceInfo@Pods/.官网/index.html)、[AFSecurityPolicyExtra](../AFSecurityPolicyExtra@Pods/.官网/index.html)、[HTMLDocumentExtra](../HTMLDocumentExtra@Pods/.官网/index.html)、[FMDatabaseExtra](../FMDatabaseExtra@Pods/.官网/index.html)、[FSCalendarExtra](../FSCalendarExtra@Pods/.官网/index.html)、[GKCustomNavigationBarExtra](../GKCustomNavigationBarExtra@Pods/.官网/index.html)、[HXPhotoManagerExtra](../HXPhotoManagerExtra@Pods/.官网/index.html)、[HXPhotoViewExtra](../HXPhotoViewExtra@Pods/.官网/index.html)、[IQKeyboardManagerExtra](../IQKeyboardManagerExtra@Pods/.官网/index.html)、[JXCategoryViewExtra](../JXCategoryViewExtra@Pods/.官网/index.html)、[LMJDropdownMenuExtra](../LMJDropdownMenuExtra@Pods/.官网/index.html)、[MGSwipeTableCellExtra](../MGSwipeTableCellExtra@Pods/.官网/index.html)、[RACExtra](../RACExtra@Pods/.官网/index.html)、[ReachabilityExtra](../ReachabilityExtra@Pods/.官网/index.html)、[SRWebSocketExtra](../SRWebSocketExtra@Pods/.官网/index.html)、[SZTextViewExtra](../SZTextViewExtra@Pods/.官网/index.html)、[ZFPlayerExtra](../ZFPlayerExtra@Pods/.官网/index.html)、[ZMJCellExtra](../ZMJCellExtra@Pods/.官网/index.html)、[JobsOCProtocols](../JobsOCProtocols@Pods/.官网/index.html)、[JobsLoadingImage](../JobsLoadingImage@Pods/.官网/index.html)、[JobsOCRuntimeKits](../JobsOCRuntimeKits@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)、[JobsOCCountryCodeCtrl](../JobsOCCountryCodeCtrl@Pods/.官网/index.html)、[JobsFuseAnimation](../JobsFuseAnimation@Pods/.官网/index.html)、[XYColorOC](https://github.com/RayJiang16/XYColor)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCTools', :path => './JobsOCModules/JobsOCTools@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCTools
```

**调用示例**　controllers 和 buttons 分别是控制器、按钮的可变数组，数量和顺序要一一对应。LZTabBarController 自动旋转时，iPad 支持四个方向，iPhone 保持正竖屏和左右横屏。关闭自动旋转后仍只支持正竖屏。

```objc
#import <JobsOCTools/JobsOCTools.h>

JobsCustomTabBarConfig *config = jobsMakeNormalCustomTabBarConfig(^(JobsCustomTabBarConfig *value) {
    value.byTabBarHeight(60)
         .byViewControllers(controllers)
         .byTabBarItems(buttons);
});
JobsCustomTabBarVC *tabs = [[JobsCustomTabBarVC alloc] initWithConfiguration:config];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCTools"]
  P --> A["JobsCustomTabBarConfig"]
  A --> B["组装标签与页面映射"]
  P -.-> D["FDFullscreenPopGesture · FSCalendar 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["子页面与按钮"] --> B["JobsCustomTabBarConfig"] --> C["组装标签与页面映射"] --> D["JobsCustomTabBarVC"]
```

**数据库与版本**　应用文档目录保存诊断日志，NSUserDefaults 保存退出标记，图片缓存由所用图片库管理，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCTools.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCTools.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCTools@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-31 · iPad Air 13 英寸（M4）模拟器 · iOS 27.3 · Xcode 27.3 · Debug。XCTest 通过 4 项，失败 0，跳过 0。验证崩溃日志导入失败后保留原始记录，成功后清理，并检查队列内调用不会死锁。 2026-12-31 · macOS 27.3.1 · Xcode 27.3。Ruby 回归 通过 2 项，失败 0，跳过 0。独立运行 Tests/run_regression.rb，按通过组统计。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「组装标签与页面映射 → JobsCustomTabBarVC」。** |
<!-- /component-guide -->

> 这份自述用于记录 `JobsOCTools` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

补充描述：JobsOCTools is an Objective-C component collection containing UI widgets, crash diagnostics, crypto helpers, tab bar utilities, WebSocket helpers, animation resources, and other reusable iOS toolspec. 登录、注册与忘记密码模板统一由 `JobsAppDoor` Pod 管理。

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsOCTools` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `0.0.1` |
| 平台 | `ios 12.0` |
| 摘要 | Objective-C UI and utility components by Jobspec. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / jobs@example.com` |
| podspec | `JobsOCModules/JobsOCTools@Pods/JobsOCTools.podspec` |
| source | `{ :git => 'https://github.com/Jobs/JobsOCToolspec.git', :tag => spec.version.to_s }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 作为 Jobs 项目内的独立能力 Pod，向 App 或其它 Pod 提供 `JobsOCTools` 相关能力。
- 当 `JobsOCTools` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。
- TabBar 的 `stopAnimationAllLottieView` 直接调用 Lottie 原生 `[lottieView stop]` 停止并复位动画，避免点式 `.stop` 被计时器的 `getter=isStop` 属性解析为错误消息；计时器自身的 `stop` 属性合同保持。保存的动画切换 Block 在 owner 释放后直接返回，不调用 nil Block。验证结果见本 README 统一验收记录。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCTools@Pods/
├── JobsOCTools.podspec  # Pod 描述文件
├── README.md  # 当前自述
├── JobsOCTools.h  # 根入口头文件
├── JobsPodspecKit.rb  # 本地 podspec 基座
├── Core/  # 公开入口与核心实现，185 个文件
├── Support/  # 内部支援，4 个文件
├── Resource/  # 非代码资源，75 个文件
├── LICENSE  # 许可证文件
└── Tests/  # 独立回归，6 个文件
```

- `JobsOCTools.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 当前包含 185 个文件，其中源码 / 头文件 150 个；按 Jobs 规范，它是 `JobsOCTools` 对外公开 API 和核心实现的边界。
- `Support` 当前包含 4 个文件，其中源码 / 头文件 4 个；它只服务当前 Pod 内部实现，不建议被 App 层或其它 Pod 直接引用。
- `Support/UIKit/NSString/NSString+Sys` 提供当前 Pod 内部使用的 `byTrimmingCharactersInSet` 字符串裁剪 DSL，不回引 `JobsByOCPods`。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCTools.h`
- `Core/**/*.h`
- `Core/JobsAdNoticeView/JobsAdNoticeView.h/.m` 提供固定广告提示条，保留原有文案、30 点高度与懒加载布局；通过 `JobsOCTools.h` 公开，宿主在 `jobsRichViewByModel` 中触发显示。依赖沿用已声明的 JobsBaseUI、JobsMakes、JobsOCDSL、JobsLanMgr、JobsBlock、JobsOCDefs、XYColorOC 与 Masonry，不新增依赖。
- `JobsCustomTabBarVC.initWithConfiguration:` 与 `JobsCustomTabBar.initWithConfiguration:` 支持每个 Scene 独立的 `JobsCustomTabBarConfig`、按钮和控制器，不读取 AppDelegate 的全局 UI 缓存；子控制器、Bar 和初始选中项在首次 `viewWillAppear:` 安装，此时初始化传入的配置已就绪；Bar 通过 `jobsMakeCustomTabBarWithConfiguration(configuration, block)` 创建后随本实例布局更新。
- `jobsMakeNormalCustomTabBarVC` / `jobsMakeNormalCustomTabBarConfig` 创建独立实例；`jobsSharedManager()` 与 Shared 工厂保留旧宿主显式共享语义。多窗口宿主为每个根创建独立配置和子控制器后，以 `initWithConfiguration:` 注入；按钮 Block 弱引用所属控制器，禁止用全局 AppDelegate 切换其它 Scene。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCTools.h`
- `Core/**/*.{h,m,mm,c}`
- `Core/在指定的y区间内滑动视图/JobsScrollYView` 的拖拽位移会写入 `jobsPoint`，实现层必须承接 `UILocationProtocol_synthesize`，避免运行时缺失 `setJobsPoint:`。
- `Core/在指定的y区间内滑动视图/JobsScrollViewVC` 作为演示入口，页面内展示 GK 导航栏、返回键、导航标题、使用文案、最高 / 最低锚点提示和绿色拖拽区提示；上滑释放会按最高点提示行的实际布局位置吸附，下滑释放回到底部初始位置。
- `Core/CrashLog` 提供 `JobsOCCrashLogCenter`、日志文件信息和内存快照模型；默认写入 `Documents/jobs_crash.log`，记录启动会话、前后台安全点、异常退出判定、Signal / NSException 和周期内存轨迹，日志超过 `1 MB` 时保留最近 `512 KB`。
- `JobsAppDoor` 认证模块已下沉到独立 Pod；`JobsOCTools` 不再公开认证控制器、表单视图或认证配置。
- `Core/XXTools` 的非标准 `UIFontWeight = -0.4` 通过 `JobsOCDefs` 的 `UIFontSystemFontOfSizeAndWeight` 工厂创建，不在上层直接调用系统 UIFont 工厂。

多窗口配置示例（`controllers` / `buttons` 必须为当前窗口单独创建）：

```objective-c
JobsCustomTabBarConfig *configuration = jobsMakeNormalCustomTabBarConfig(^(JobsCustomTabBarConfig *config) {
    config.byTabBarHeight(JobsWidth(60))
        .byTabBarWidth(0)
        .byViewControllers(controllers)
        .byTabBarItems(buttons);
});
JobsCustomTabBarVC *tabBarController = [JobsCustomTabBarVC.alloc initWithConfiguration:configuration];
```

`tabBarWidth = 0` 让 Bar 使用所在容器宽度；窗口缩放时按自身 bounds 重排按钮，不读取主屏幕宽度。验证时分别创建两组 Normal 实例，确认根 / 导航 / 配置 / 按钮 / 子控制器身份均不同；同一 Shared 工厂多次调用仍返回同一实例。随后在两个窗口分别切换 Tab，另一个窗口的选择不应改变。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UIKit`
- `Foundation`
- `QuartzCore`
- `CoreText`
- `EventKit`
- `UserNotifications`
- `NetworkExtension`

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `FDFullscreenPopGesture`
- `FSCalendar`
- `Masonry`
- `PPBadgeView`
- `ReactiveObjC`
- `SocketRocket`
- `ZFPlayer`
- `lottie-ios`
- `JobsBlock`
- `JobsMakes`
- `JobsModelDSL`
- `JobsOCDSL`
- `JobsBaseUI`
- `JobsOCDefs`
- `JobsCryptography`
- `JobsStringUtils`
- `JobsOCTimer`
- `JobsCountdownBtn`
- `JobsOCGraphicCaptcha`
- `JobsSuspend`
- `JobsOCKeyboardMgr`
- `JobsByOCPods`
- `JobsAppTools`
- `TFPopupExtra`
- `JobsHotLabel`
- `JobsDeviceInfo`
- `AFSecurityPolicyExtra`
- `HTMLDocumentExtra`
- `FMDatabaseExtra`
- `FSCalendarExtra`
- `GKCustomNavigationBarExtra`
- `HXPhotoManagerExtra`
- `HXPhotoViewExtra`
- `IQKeyboardManagerExtra`
- `JXCategoryViewExtra`
- `LMJDropdownMenuExtra`
- `MGSwipeTableCellExtra`
- `RACExtra`
- `ReachabilityExtra`
- `SRWebSocketExtra`
- `SZTextViewExtra`
- `ZFPlayerExtra`
- `ZMJCellExtra`
- `JobsOCProtocols`
- `JobsLoadingImage`
- `JobsOCRuntimeKits`
- `JobsLanMgr`
- `JobsOCCountryCodeCtrl`
- `JobsFuseAnimation`
- `XYColorOC`

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<JobsOCTools/JobsOCTools.h>)
#import <JobsOCTools/JobsOCTools.h>
#else
#import "JobsOCTools.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- 如果 `JobsOCTools.h` 不是最终公开入口，请先修正 `JobsOCTools.podspec` 的 `public_header_files` 和入口头设计，再修改调用方。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Swift Package 构建从模块资源包读取引导页占位图、数字按钮背景和内置的底栏 Lottie 动画。自定义底栏动画仍可从宿主读取。

- 当前 `Resource` 目录包含 74 个资源文件。
- podspec 通过 `JobsOCToolsCore` resource bundle 递归声明图片、JSON、plist、bundle、xib、storyboard、字体、音视频和 `xcprivacy` 等资源；新增资源时继续放入真实 `Resource` 目录并复核 bundle 映射。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `JobsOCTools` 后，优先按风险从低到高验证：

```shell
ruby -c JobsOCTools.podspec
```

```shell
pod lib lint JobsOCTools.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Tab 容器及菜单的功能 Block 在弱引用提升后，通过 `self->_xxx` 读取既有配置与成员，保留首次安装门禁和原有容器装配顺序。

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- `XDTextBtnView` 生成的按钮使用 `onClickBy` Block 链式入口绑定点按，不在调用方新增 `byAddTarget`。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十、明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsSystemBackgroundColor` / `JobsSecondarySystemBackgroundColor`，正文、说明和占位文字使用 `JobsLabelColor` / `JobsSecondaryLabelColor` / `JobsPlaceholderTextColor`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer`、CoreText 或自绘上下文时，需要在主题通知或 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">十一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">11.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

这是多个历史工具与 UI 能力的集合入口，包含崩溃日志、图标 / 通知、缩放、页面组合等分支，并依赖已拆出的独立 Pod。它不对应单一业务流程，阅读时应沿具体功能目录与聚合入口定位。系统 VPN 的配置、凭据和连接不属于本库公开能力。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">11.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

从需求选择功能分支 → 进入独立工具或组合视图 → 调用所依赖的基础 Pod → 返回结果或呈现 UI。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">11.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Core 中既有自维护工具也有历史来源组件，不能仅凭目录或统一文件头认定全部为自研。
- 崩溃日志的启动标记、写入、尾部读取和清理是一套独立生命周期，不应与普通 UI 工具混作同一初始化。
- 已拆出的计时器、验证码、悬浮等能力应按真实依赖引用，避免在重建集合库时重复生成。

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">11.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先从业务入口反查所属子目录，再区分本库实际实现与外部依赖；按功能逐块重建，不一次复制整套聚合依赖。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCTools.h](<./JobsOCTools.h>)
- [Core/FSAppIconManager/FSAppIconManager.h](<./Core/FSAppIconManager/FSAppIconManager.h>)
- [Core/JobsRightMenuView/JobsRightMenuView.h](<./Core/JobsRightMenuView/JobsRightMenuView.h>)
- [Core/JobsShowNumView/JobsShowNumView.h](<./Core/JobsShowNumView/JobsShowNumView.h>)
- [Core/JobsStepView/JobsStepView.h](<./Core/JobsStepView/JobsStepView.h>)

依赖与编译入口：[JobsOCTools.podspec](<./JobsOCTools.podspec>)。其中根级依赖声明包括 `FDFullscreenPopGesture`、`FSCalendar`、`Masonry`、`PPBadgeView`、`ReactiveObjC`、`SocketRocket`、`ZFPlayer`、`lottie-ios`、`JobsBlock`、`JobsMakes`、`JobsModelDSL`、`JobsOCDSL`、`JobsBaseUI`、`JobsOCDefs`、`JobsCryptography`、`JobsStringUtils`、`JobsOCTimer`、`JobsCountdownBtn`、`JobsOCGraphicCaptcha`、`JobsSuspend`、`JobsOCKeyboardMgr`、`JobsByOCPods`、`JobsAppTools`、`TFPopupExtra`、`JobsHotLabel`、`JobsDeviceInfo`、`AFSecurityPolicyExtra`、`HTMLDocumentExtra`、`FMDatabaseExtra`、`FSCalendarExtra`、`GKCustomNavigationBarExtra`、`HXPhotoManagerExtra`、`HXPhotoViewExtra`、`IQKeyboardManagerExtra`、`JXCategoryViewExtra`、`LMJDropdownMenuExtra`、`MGSwipeTableCellExtra`、`RACExtra`、`ReachabilityExtra`、`SRWebSocketExtra`、`SZTextViewExtra`、`ZFPlayerExtra`、`ZMJCellExtra`、`JobsOCProtocols`、`JobsLoadingImage`、`JobsOCRuntimeKits`、`JobsLanMgr`、`JobsOCCountryCodeCtrl`、`JobsFuseAnimation`、`XYColorOC`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十二、验证码与致命信号边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`ImageCodeView` 背景更新遵循 `UIView` 的普通 `setBackgroundColor:` 合同；自定义背景属性负责触发重新绘制。渲染对非有限 / 非正尺寸和空 `CodeStr` 提前退出，字符位置按可用空间计算，避免零尺寸除法及负随机范围。

独立 Pod 为 tab 控制器提供 `NSUInteger DefaultIndex` 的弱定义默认 0；宿主可保留自己的同类型强定义，优先使用宿主索引。当前主工程强定义 2 不变。真实 Apple 静态 archive 链接 / 运行分别验证了无宿主默认 0、宿主强定义 2，独立 XCTest 与主工程构建结果按本轮单元验证回填。

致命信号处理只通过预打开的文件描述符写入固定长度 C 记录，不在 signal 上下文分配 Objective-C 对象、格式化日志或操作 Foundation。只接管仍使用系统默认处理的 `SIGABRT`、`SIGILL`、`SIGSEGV`、`SIGFPE`、`SIGBUS`；既有自定义 handler 和 `SIG_IGN` 保持原设置，`SIGPIPE` 不由本模块接管。写入后恢复系统默认动作并重新发送信号，保留系统 fatal 退出行为。

二进制记录由下次正常启动在安全上下文解析并转为常规崩溃日志。导入先检查整份 journal 的长度、magic 和版本；任一记录不合法时保留整份原始文件，不先导入有效前缀。普通日志写入在当前实例的串行 IO 队列执行，同队列重入直接执行；完整处理短写和 `open` / `write` / `fsync` 的 `EINTR`，并检查 `fsync` 与一次 `close` 的结果。仅普通日志完整写入、同步与关闭成功后才尝试原子清空 journal；写入或清空失败保留原记录供后续启动重试。部分写入、同步 / 关闭失败或清空失败后重试可能重复常规日志文本，本接口不提供 exactly-once 导入保证。公开的 `writeCrashSync` 仍保留原 `void` Block ABI，成功结果由私有导入内核使用。

生产信号实现为私有辅助文件 [JobsCrashSignalRecorder.c](<./Core/CrashLog/JobsCrashSignalRecorder/JobsCrashSignalRecorder.c>)，不提供业务公开调用入口。[Tests/run_regression.rb](<./Tests/run_regression.rb>) 先编译同一纯 C 源码并启用 UndefinedBehaviorSanitizer，核验记录、默认 fatal、既有 handler / ignore 和 `SIGPIPE` 边界；随后抽取当前生产普通写入与导入内核，以 Mac Foundation harness 注入 open、写入、短写、零写入、fsync、close 失败及 EINTR，核验原 journal 保留、成功清空、损坏 / 截断拒绝、清空失败和自身 / 跨实例队列归属。该故障注入不进入 signal handler。

验证码的独立 XCTest 位于 [JobsImageCodeViewStabilityTests](<./Tests/JobsImageCodeViewStabilityTests/JobsImageCodeViewStabilityTests.m>)；[JobsCrashLogImportStabilityTests](<./Tests/JobsCrashLogImportStabilityTests/JobsCrashLogImportStabilityTests.m>) 直接调用生产私有导入内核，核验实际文件打开失败后保留记录、合法重试清空、损坏记录拒绝与同队列重入。测试只操作独立临时目录，不安装崩溃 handler；最终 iOS 编译与 XCTest 结果随主控验收记录。

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十三、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 183 | 148 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 4 | 4 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/` | 75 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 6 | 5 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级私有头模式：`Core/CrashLog/JobsCrashSignalRecorder/*.h`；相应实现照常编译，头文件不从公共聚合入口消费。

`Core/CrashLog/JobsCrashSignalRecorder/JobsCrashSignalRecorder.c` 是生产 C 实现，包含在 `Core/**/*.{h,m,mm,c}`；其头文件为私有，测试 harness 编译同一实现。

根级命名资源 bundle：`JobsOCToolsCore.bundle`、`JobsOCToolsPrivacy.bundle`；已有运行资源保持各自 bundle 查找合同。

隐私声明入口：[Resource/PrivacyInfo.xcprivacy](<./Resource/PrivacyInfo.xcprivacy>)，通过 `JobsOCToolsPrivacy.bundle` 安装。声明类别与理由按该文件记录：

| API 类别 | 理由标识 | 当前代码用途 |
| --- | --- | --- | --- |
| `NSPrivacyAccessedAPICategoryUserDefaults` | `CA92.1` | 本应用本地偏好或状态的读取与保存 |
| `NSPrivacyAccessedAPICategoryFileTimestamp` | `C617.1` | 文件时间戳读取，用于本地文件 / 缓存生命周期处理 |

理由使用合同：`CA92.1`：仅供本 App 访问自身偏好；`C617.1`：仅访问本 App、同组或 CloudKit 容器内文件。范围依据 [Apple 理由定义](https://developer.apple.com/documentation/bundleresources/app-privacy-configuration/nsprivacyaccessedapitypes/nsprivacyaccessedapitypereasons)。

该文件记录当前 Pod 使用的 API 类别；宿主仍需按自身实际调用和数据行为维护自己的声明。最终产物是否包含该命名 bundle，随独立 Pod 与主工程资源验收一起核对。

## <span id="jobs-toc-heading-24" data-jobs-toc="v2">十四、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

历史结果：**清理 VPN 示例之前的 Debug / Release 单 Pod 编译、Debug Stability 回归和 macOS 生产实现回归见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。源码或公开头变化后，旧指纹对应的记录不能作为当前编译结果，需刷新安装映射并重新验证。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCTools
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsOCTools --simulator '<UDID>'
```

本地生产实现回归 harness：

```shell
ruby JobsOCModules/JobsOCTools@Pods/Tests/run_regression.rb
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>

Debug 构建为自带 Demo 的手势控件提供 `jobs.coverage.surface.JobsScrollViewVC.scrollYView` 可访问性标识，供项目内确定性巡检在真实控件上执行手势；标识本身不表示相机、麦克风或硬件能力已通过验证。
