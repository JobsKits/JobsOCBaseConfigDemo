# OC老工程 App骨架功能盘点

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [工作区与依赖边界 · 2027-01-01](#jobs-toc-heading-1)
- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、OC新旧共同需求与资产矩阵](#matrix)
  - [1.1、下拉头像为轮播图](#avatar-history-demo-20261126)
  - [1.3、语音消息与倍速播放](#voice-seek-demo-20261127)
  - [1.4、联系人、搜索与站内信](#contact-and-message-navigation)
- [二、实现形态与已知差异](#shape)
- [三、后续比对与验收](#verification)
- [四、Core Data 专项接入资产](#coredata-assets)
- [五、报告目录](#reports)
- [当前时区卡片与制式标题合同（2026-11-16）](#jobs-toc-heading-11)
- [首页返回、侧栏与开屏浮控增量](#home-return-sidebar-20261116)
- [六、中英混排核心与源码状态](#mixed-script-source-20261117)
- [应用间跳转与功能实验室图标](#app-jump-20261123)
- [2026-11-24 原生 Demo 修复与数据库目录](#native-demo-fixes-20261124)
- [Core Text、ARKit 与四项交互 Demo](#six-demo-interactions-20261124)
- [2026-11-25 下拉列表、JX 与导航 Demo](#native-jx-navigation-20261125)
- [2026-11-26 搜索历史与首页抽屉](#ios-search-drawer-20261126)
- [2026-11-26 首页数据库分组与 WCDB](#database-home-20261126)
- [2026-11-27 ObjectBox 数据库 Demo](#objectbox-demo-20261127)
- [2026-11-26 Demo 首页菜单](#demo-menu-theme-20261126)
- [头像伸缩与历史轮播](#avatar-history-build-20261127)
- [语音消息与倍速播放](#voice-playback-demo-20261127)
- [2026-11-27 开屏与 Demo 回归](#oc-demo-regression-20261127)
- [崩溃日志分组和编辑](#crash-log-groups-20261129)
- [冷启动与短视频本地缓存](#douyin-local-cache-startup)
- [JobsAsyncUIKit Demo](#jobsasyncuikit-assets)
- [七、离线消息恢复与确认去重](#jobs-mobile-db)
- [JobsRemoteKits 离线授权练习](#jobs-remote-kits)
- [八、官网双入口交互体验](#website-lab)

</details>
<!-- jobs-toc:end -->

---

时钟的当前时区卡片采用背景、主文字和次文字三个主题角色。首页悬浮时钟使用固定深蓝底色，保持白字对比。主题切换沿用现有设置，页面只取语义色。 UIKit 工程的调色入口为宿主的 `JobsThemeResources.json`，首页菜单底色和搜索操作文字也通过同一入口配置。

2026-12-12 已使用 iOS 27.2 模拟器运行生产色板。九个角色在两种外观下的 18 个 RGB 均与预期一致。载入缺少这些角色的旧主题包时，18 个回退色均可见。首页折叠卡、选中的 Tab 与设置实色分隔线统一从主题包取色。本轮验收覆盖独立主题组件，完整 App 页面尚待端到端验证。

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">工作区与依赖边界 · 2027-01-01</span><!-- jobs-toc:heading-end -->

| 入口与代码位置 | 默认行为与生命周期 | 持久化、差异与验证 |
| --- | --- | --- |
| [JobsOCWithTelegram.xcworkspace](../项目入口/JobsOCWithTelegram.xcworkspace/contents.xcworkspacedata) | 在 Xcode 选择 JobsOCBaseConfigDemo 或 TelegramOCKitDemo，分别启动和退出 | Xcode 记住最近选择。应用沙盒独立，稳定应用使用 [JobsOCModules](../JobsOCModules/README.md)。 |
| [项目入口](../项目入口/) | 聚合工作区默认列在菜单首位。两个独立入口各含工作区和工程，Finder 和 Sourcetree 用 fzf 单选，取消不打开。 | 工程和工作区直接保存在此目录，Bazel 生成的独立工程位于原应用入口。Xcode 维护窗口状态。[索引校验](../TelegramBazel/verify.rb)核对两个顶层应用及各自 Pods 子工程。菜单另由 Jobs 本机工具部署，需安装 fzf。自动验收覆盖路径与 Scheme，首次终端授权需在实际 Mac 核实。 |
| [TelegramOCKit](../TelegramOCKit/README.md) | 默认列出 57 个可运行示例，其余为研究索引。切换示例只改变演示内容 | 独立 Podfile.lock 固定组件。空缓存禁网安装和模拟器 171 组输入已验。未验证真机。 |
| [//TelegramBazel:assemble](../TelegramBazel/BUILD.bazel) | 在临时目录安装和构建，结束后清理副本 | Bazel 保留模拟器 App。工作区检查见 [verify.rb](../TelegramBazel/verify.rb)，持续构建见 [工作流](../.github/workflows/build_simulator_app.yml)。 |
| [安装和更新选择器](../Scripts/ScriptsByPods/jobs_pod_targets.rb/README.md) | 交互默认全部，先演示、再原工程。单应用保持原路径。Esc 取消 | 不保存选择。自动构建用 JOBS_POD_SCOPE 固定范围，fzf 异常停止。 |

## 🔥 <span id="前言">前言</span>

> 当前总行数：313（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<span id="tablet-window">**2026-12-31 · iPad 窗口与个人资料**</span>　[主应用](../JobsOCBaseConfigDemo/Info.plist)沿用通用设备和四个 iPad 方向，不锁全屏。[基类](../Libs/JobsOCBaseCustomizeUIKitCore/UIViewController/BaseVC/JobsMonitorVC/JobsMonitorVC.m)默认放开 iPad 倒竖屏，保留子页的独立方向策略。[导航栏](../Libs/JobsOCBaseCustomizeUIKitCore/UIViewController/BaseVC/JobsNavSettingVC/JobsNavSettingVC.m)按当前窗口顶部安全区定位，排除非全屏弹层。[首页](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)浮钟默认显示，首组预留可滚动空间。搜索、关闭或手动拖动时收回，退出搜索后按实际状态恢复。沿用显隐偏好，不保存表头高度。抽屉行高为 64 点。

[编辑个人资料](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@双端功能对齐/JobsSwiftParityEditProfileDemoVC/JobsSwiftParityEditProfileDemoVC.m>)在平板上居中显示，宽度最多 760 点。点按性别或情感时，系统菜单锚定当前表格行，选择后写入原有 `JobsSwiftParityEditProfileDemoVC.ProfileValues`。头像和行高按点布局，不随整屏放大。

[组件目录](../JobsOCModules/README.md)中的六项能力在 main 由宿主直接集成。[JobsOCDefs](../Libs/OCBaseConfig/JobsOCDefs/Core/MacroDef_Others/MacroDef_Size.h)按前台窗口与安全区换算布局，窗口尚未就绪时沿用屏幕回退，设备长短边仍取物理屏幕。JobsByOCPods 与 JobsNavigationTransitionMgr 对应的[视图分类](../Libs/JobsOCBaseCustomizeUIKitCore/NSObject/NSObject+Category/NSObject+Extra/NSObject+Extra.m)从宿主视图取宽高，按所在窗口判断布局方向，未入窗时回退到视图边界。

[JobsOCVideoRecorder](../Libs/OCBaseConfig/JobsMixFunc/JobsOCVideoRecorder/JobsOCVideoRecorderVC/JobsOCVideoRecorderVC.m)和 [JobsOCTools 的标签栏](../Libs/OCBaseConfig/JobsMixFunc/UITabBarCtr/LZTabBarController/LZTabBarController/LZTabBarController.m)在 iPad 上默认支持四个方向。标签栏关闭自动旋转后仅支持正竖屏。[SYSAlertControllerExtra](../Libs/JobsOCBaseCustomizeUIKitCore/NSObject/NSObject+Category/NSObject+Alert/NSObject+SYSAlertController/NSObject+SYSAlertController.m)展示操作菜单时锚定当前窗口的触发控件，控件缺失、离窗或尺寸为空时改用展示视图中心。窗口尺寸、方向和菜单位置均不持久化。

组件同步后，以独立副本重新编译 main 的 Debug 宿主，在 iPad Air 13 英寸（M4）模拟器（iOS 27.3）重跑上述 3 项界面测试，全部通过，无跳过。核对安装包的设备族 `[1, 2]`、四个 iPad 方向，主程序与调试动态库均与本次构建逐字节一致。资料菜单使用专用行锚点，未单独验证通用菜单的离窗回退、关闭自动旋转、自由缩窗和真机录像。

[界面测试](../JobsOCBaseConfigDemoUITests/JobsOCBaseConfigDemoUITests.m)在独立副本构建。iPad Air 13 英寸（M4）和 iPhone 17 Pro 模拟器（27.3）各通过 3 项，覆盖浮钟拖动、进入世界时钟、关闭与设置恢复、首页布局、搜索进入资料页及两处菜单选择。iPad 另验横竖屏、首组位置、抽屉和资料行尺寸，核对安装包主程序与调试动态库。未验真机、自由缩窗和全量 Demo。

[Fastlane](../Scripts/fastlane/README.md)与 [Bazel 宿主测试](../Bazel/host.rb)均可用 `JOBS_STABILITY_SIMULATOR` 指定 iPad，分别通过 9 项选机检查。[Bazel 验证应用](../Bazel/App/Info.plist)补齐四方向，已构建模拟器包并核对设备族与方向，未运行该独立示例。

<span id="oc-bridge">**[Unity · Web · Flutter](../README.md#oc-bridge)**</span>　功能实验室 → 数据、网络与文本。[控制器](../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据、网络与文本/Demo@跨端交互/JobsBridgeDemoVC/JobsBridgeDemoVC.m)加载[随包页面](../JobsOCBaseConfigDemo/其他/Resources/JobsBridgeDemo.html)，只接收本地主帧的编号消息。默认 Web，Unity WebGL 与 Flutter Web 手动连接。会话使用非持久数据存储，退出时解除脚本处理器，释放网页和计数。Chrome 390 和 1360 像素下验证文件预览、HTTP 访问、三项回执、深色、十语切换及返回。HTTP 下连接 Flutter Web 实测收到 Dart 结果和网页宿主回执。 Xcode 工作区 arm64 模拟器 Debug 构建及随包页面比对通过。设备与 Unity 构建联调待验。

<span id="oc-jobsocmodules">**2026-12-31 · [JobsOCModules 与构建入口](../README.md#bazel)**</span>　[JobsOCModules](../JobsOCModules/README.md) 保留手工 Pod 与组件目录。122 组自建能力按[源码映射](../Bazel/main_sources.rb)归入原工程目标。[模块目标](../JobsOCModules/BUILD.bazel)统一提供 `//JobsOCModules:组件名` 和 `//JobsOCModules:native_modules`，兼容根标签。[构建脚本](../build-ios.command)默认通过 `assemble` 一次构建宿主并导出组件，`--quick` 只构建宿主，`--native` 编译 6 个[原生库](../Bazel/native.bzl)和头像示例。`--xcode` 与 `--xcode-all` 分别生成同一份 `JobsOCBazel.xcodeproj` 的聚焦与完整视图。[模拟器工作流](../.github/workflows/build_simulator_app.yml)编译原生库和示例并检查聚焦工程的 `JobsOCBazel` Scheme。App 入口、默认值、持久化和生命周期不变。

已按[宿主注册表](../Bazel/registry.bzl)与原生目标核对组件数量。[官网构建页](../.官网/index.html#bazel)与路由只读检查通过，3 张流程图重复生成一致。Chrome 离线 1366 像素和本地 HTTP 375 像素均已切换十语和明暗外观，检查五种一键命令、原生流程图与 CI 说明，实点组件目录进入本分支。已核对本次调整涉及的 18 处 JobsOCModules 本地文档链接。

**本机验收（2026-12-31）**　Xcode 27.3 下分步执行精简模式 `pod install` 和 Bazel 构建，Pod 版本和依赖关系不变。

[安装检查](../Bazel/registry.rb)覆盖本地 Pod 路径。用迁移前的锁文件在隔离目录复测，快速构建、宿主测试和校验均能识别失效路径并提示重新准备依赖。

`//:verify` 与目标归属检查覆盖 765 个实现文件、10 个宿主阶段及 1,609 项目标归属。`//:assemble` 一次构建宿主并导出 122 组组件，`//JobsOCModules:JobsBluetooth` 单独构建通过。将可写的 App 副本安装到 iPhone 17 模拟器，启动 8 秒后进程仍在运行。6 个原生库、头像示例与 `//:JobsOCNativeTests` 通过，聚焦和完整工程分别列出 2 个、8 个 Scheme。

老工程保留主工程源码归属，未新增本地 Pod。链接时两处旧版系统库桩文件提示缺少 arm64，最终链接成功。

**验证范围**　工作流静态检查、配置回归和两分支官网本地导出通过。复用本地 OCR 产物，未重编 OCR，未跑真机和远端工作流。迁移前已存在的 407 个业务路径仍缺失，完整设备巡检待补。下方 12 月 27 日的构建结果仅对应当时版本。

<span id="oc-bazel">**2026-12-27 · [Bazel 构建入口](../README.md#bazel)**</span>　[目标清单](../BUILD.bazel)与[工作区命令](../Bazel/workspace.rb)保留原工作区、安装钩子与构建阶段。默认使用 Debug 模拟器，测试用临时签名，跳过 IPA 快照。App 页面、默认值、持久化和生命周期无变更。

核对 122 个源码分组、765 个实现文件和 10 个宿主构建阶段。全量从 Xcode 链接输入核对 764 个对象，导出 119 个静态库、2 组纯头和 1 个图标生成器。JobsWallet、LMJDropdownMenuExtra、RACExtra、ZMJCellExtra 位于手工第三方目录，不注册为自建组件。单组导出仍需增量构建宿主。原有两份 libstdc++ 模拟器存根缺少 arm64，链接器发出警告，宿主仍构建成功。

Bazel 8.5.0、Xcode 27.3、arm64、iOS 27.3 模拟器实测通过 `verify`、`JobsBluetooth`、`all_modules`、`app`、`stability --audit-only` 与宿主 `tests`（189 项通过，零跳过）。本机复用已安装依赖。`prepare` 在小型隔离示例中验证安装前后钩子与失败传递。另在两份工程并存的本项目隔离副本，按 CI 的纯安装参数实跑 `pod install --no-repo-update`，共 68 个 Pod。依赖版本与规格校验值不变，原工作区只集成宿主和 Pods，生成工程的配置文件未变。未在原工作区重装，未跑完整稳定性矩阵、真机、Release 或远端工作流。

<span id="oc-bazel-native">**2026-12-27 · [第二轮原生构建](../README.md#native-bazel)**</span>　[双击入口](../build-ios.command)默认运行 OCR 安装、Pods 准备与一次 `//:assemble`，`--quick` 只编译宿主。实测 `assemble` 只调用一次 工作区 build-for-testing，导出 122 组组件、带 Widget 的模拟器 App，排除测试插件。安装可写副本后已启动。快速入口实跑通过，完整入口的步骤与失败处理用隔离替身验证。文档打包提前跳过生成物，固定输入下与旧版的文档及资源内容一致，重复运行保留相同文件。

[原生目标](../Bazel/native.bzl)直接编译 6 个组件、16 个 Objective-C 实现文件。[独立测试](../Bazel/JobsOCNativeTests.m) 6 项通过。隔离副本使用空输出目录，本机磁盘缓存命中 26 项，含 16 次编译、6 次归档、4 个工具动作。仅改副本的头像实现，重新执行一次编译和一次归档。工作区动作仍使用本地 Xcode。CI 缓存恢复和保存条件已本地核对，远端命中待实跑。

[JobsOCBazel 头像示例](../Bazel/App/AvatarDemo.m)由独立 [Scene](../Bazel/App/Info.plist) 创建。默认显示 Jobs，输入框变化时更新头像。随系统切换外观和语言，名字不持久化。模拟器已启动并核对浅色、深色，键盘输入与语言切换仅核对源码。未接入业务 App 的导航。

`JobsOCBazel.xcodeproj` 两种视图均用 `xcodebuild` 构建示例通过。完整视图含测试，8 个原生 Target，工程配置 73475 字节，生成 7.73 秒，构建 160.35 秒。头像视图2 个原生 Target，工程配置 23349 字节，生成 3.73 秒，构建 12.03 秒。配置大小只统计 `project.pbxproj`。本机先生成完整再生成聚焦视图，机器负载与缓存条件不同，单次耗时不用于计算加速比例。Xcode 首次打开、索引和断点调试耗时未测。

2026-12-27 · [iOS OCR 构建](../BUILD.bazel) 已从仓内共享源码独立生成 XCFramework，并通过真机 arm64 与模拟器 arm64、x86_64 的 C 接口和 ONNX Runtime 链接检查。仅涉及构建输入，识别入口、界面、默认值、存储和生命周期不变。本轮未作该宿主的设备识别验收。

<span id="component-sites"></span>**[OC/JobsOCModules · main](../JobsOCModules/.官网/index.html)**　3 个手工接入的 Pod。[汇总页生成器](../JobsOCModules/.官网/生成目录.mjs)从当前工程清单与各组件资料读取统计，支持 Three.js 分类环图、搜索、排序、卡片与列表切换。[扇区标注](../JobsOCModules/.官网/Directory.js)随扇区移动，常显分类数量和占目录总数的百分比，筛选不改变分母。已在离线 Chrome 逐项核对三维和平面模式的读数与点击筛选。桌面 Chrome 断网实测 320、375、912、1440 像素布局、主题、无 WebGL 回退和所有卡片新标签页跳转。筛选仅保留在当前页面。[接入说明](../JobsOCModules/README.md)放在目录官网内。核对 Podfile.deps、Podspec 和本地锁文件，排除空目录。顶栏并排选择主题和语言，默认跟随系统，浏览器允许时在本地保留两项偏好。未把主应用或真机运行计为已验。接入示例在宽窄屏均先展示安装，再展示调用。调用代码右上角的「体验调用」打开本页 Three.js 模拟，关闭后焦点回到按钮。演示状态不持久化。离线核对本目录下 3 处体验入口的开关、操作反馈、折叠状态和无 WebGL 回退。[Pages 工作流](https://github.com/JobsKits/JobsOCBaseConfigDemo/actions/runs/51934660861) 已部署并核对线上页面和目录跳转。

**2026-12-27 官网主题与语言**　[工程首页](../.官网/index.html)实测 320、390、768、1080、1360 像素宽度，检查三项主题、十种语言、刷新恢复及存储受限时的操作。[组件站控件](../JobsOCModules/.官网/Language.js)和[离线词典](../JobsOCModules/.官网/LanguageData.js)覆盖目录与子页。桌面浏览器断网逐页打开本地导出的 4 页，在 375 像素下切换中英文及明暗外观。目录、3 个手工接入页另验十语切换和 1300 像素刷新恢复，目录支持按译文搜索。组件标题和导航支持十语，简介有简中、繁中和英文，技术长文、部分演示和图表保留原文。独立验证[分支选择页](../.github/ComponentPages/Build.mjs)的双分支导出及 375 像素英文、黑夜切换，范围仅含当前仓库的模板，未修改独立的 byPods 分支。本轮未发布或验证真机。

核查日期：2026-11-15。范围为 App 的启动、开屏、根容器、首页目录、导航、菜单、搜索、侧栏、设置、悬浮控件和全局生命周期。

## 一、<span id="matrix">OC新旧共同需求与资产矩阵</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**单列两个 Demo 的搜索高亮，其余 Demo 子页面内的业务功能不计**；菜单目的页只核对是否真正路由进入。本文区分源码实现、构建和交互验收；本轮新增菜单、最近使用、自适应浮钟与世界时钟的验证记录，其它条目沿用已注明的证据边界。

两工程需求完全相同；下表以同一组稳定编号分别记录实现。列中的源码行号来自本次工作区，未将代码存在当作设备验收。

| 编号 | 入口／资产 | 当前行为 | 默认／边界 | 持久化／状态键 | 状态 | OC新工程证据 | OC老工程证据 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SKEL-01 | 进程启动与风险门禁 | AppDelegate启动先决策；被阻断则Scene展示拦截页并跳过业务初始化 | 门禁按设备结果决策；本次未运行实体风险场景 | `无首页偏好键` | 已核查接线；设备效果待验 | [AppDelegate+UIApplicationDelegate.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/入口/AppDelegate/AppDelegate+UIApplicationDelegate/AppDelegate+UIApplicationDelegate.m>) 第 36 行（`JobsOCDeviceGuardLaunchGate.prepare`） | [AppDelegate+UIApplicationDelegate.m](<../JobsOCBaseConfigDemo/入口/AppDelegate/AppDelegate+UIApplicationDelegate/AppDelegate+UIApplicationDelegate.m>) 第 36 行（`JobsOCDeviceGuardLaunchGate.prepare`） |
| SKEL-02 | Scene与独立Window | 每Scene创建Window；会话恢复分支直接路由Scene页面；进入后台写安全点 | 正常Scene进入根容器；存在恢复activity走恢复分支 | `UISceneSession.persistentIdentifier / NSUserActivity` | 已核查接线 | [SceneDelegate+UISceneDelegate.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/入口/SceneDelegate/SceneDelegate+UISceneDelegate/SceneDelegate+UISceneDelegate.m>) 第 55 行（`JobsOCMakeAppRootViewController`） | [SceneDelegate+UISceneDelegate.m](<../JobsOCBaseConfigDemo/入口/SceneDelegate/SceneDelegate+UISceneDelegate/SceneDelegate+UISceneDelegate.m>) 第 55 行（`JobsOCMakeAppRootViewController`） |
| SKEL-03 | 启动入口 | 启动时安装首页；启用开屏时先全屏覆盖，退出覆盖后可操作首页。设置可切换 Demo 列表与原生 TabBar，退出设置后重建当前应用窗口的首页。底栏配色随生效主题刷新，五个标签使用独立导航栈。 | 默认进入 Demo 列表，底部无 TabBar。启用 TabBar 时仍从首个 Demo 列表标签进入。 | `com.BSports.JobsOCDemoListUsesTabBarEntryUserDefaultsKey` | 2026-11-24 旧 OC arm64 构建通过。在 iPhone 17 Pro／iOS 27.2 验证列表入口无底栏、白天与黑夜原生底栏、五项共 14 次连续切换，含 CONTACT US → 邀请 → 奖励。崩溃实证为离页时 Lottie 收到不存在的 isStop，两侧各四处已改用 stop。新 OC 改动文件通过 arm64 语法检查，整包重建受本机磁盘空间限制。 | [AppDelegate+TabBarCtr.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+TabBarCtr/AppDelegate+TabBarCtr.m>)（`JobsOCMakeAppRootViewController`） | [AppDelegate+TabBarCtr.m](<../JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+TabBarCtr/AppDelegate+TabBarCtr.m>)（`JobsOCMakeAppRootViewController`） |
| SKEL-04 | 开屏显示与移除 | Scene 先安装当前 Scene 的真实首页，独立开屏窗口在同一 Scene 全屏覆盖导航与底栏；手动跳过或 8 秒结束时移除覆盖层。点击图片与摇动维持无动作。 | 默认启用，默认本地图片。可选本地图片、本地 GIF、远程图片、本地视频、远程视频。关闭开屏或恢复专用 Scene 时直接安装对应页面。 | `com.BSports.JobsOCSplashEnabledUserDefaultsKey / com.jobs.splash.contentTypeForNextLaunch` | 本次源码已对齐，运行证据见[本轮回归](#oc-demo-regression-20261127)。 | [AppDelegate+Func.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+Func/AppDelegate+Func.m>)（`makeJobsLaunchAdConfig`） | [AppDelegate+Func.m](<../JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+Func/AppDelegate+Func.m>)（`makeJobsLaunchAdConfig`） |
| SKEL-05 | 根导航与返回 | 独立导航容器进入功能页；返回策略可保持原样或回顶部刷新 | 默认回顶部并刷新 | `com.BSports.JobsOCDemoListReturnToTopAndRefreshUserDefaultsKey` | 已实现 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 1948 行（`demoListReturnToTopAndRefreshEnabled`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 1981 行（`demoListReturnToTopAndRefreshEnabled`） |
| SKEL-06 | 右上唯一菜单 | 32pt空心／实心圆圈省略号切换；搜索Demo／全部展开或收缩／设置三项动作；独立阴影壳承载圆角内容，外点收起 | 默认收起；宽至少112pt且随翻译扩宽，16pt字、行高至少48pt、上下内边距8pt、圆角8pt；真实按钮右缘对齐，向下4pt，安全区8pt防越界；布局与主题变化重定位 | `仅内存显示态` | 源码及前轮两工程arm64构建通过；两OC中文浅色菜单阴影／圆角／按钮右缘／下方间距及右缘不裁切均实看通过；深色／长文本待验；两OC AX源码补线与arm64构建通过；前轮CUA未完整暴露，末轮XCTest已实际读取三行完整标题／稳定ID；左按钮／右标签的CUA暴露仍待核 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 2305 行（`updateFunctionMenuLayout`）；`functionMenuShadowView / functionMenuTableWidth / functionMenuRowHeight` | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 2338 行（`updateFunctionMenuLayout`）；同组外观与尺寸方法 |
| SKEL-07 | 搜索独占与恢复 | 由首页菜单进入。独占搜索期间隐藏首页导航、浮控、Bug 调试入口和可选 TabBar，并暂停侧栏手势。取消恢复先前显隐、滚动与展开状态，收键盘仍留在搜索。搜索输入控件按生效主题绘制独立底色与 1pt 边框。 | 首页无常驻搜索框。进入时先显示空查询及历史。白天输入底色 #F2F2F7、边框 #7D838F，黑夜边框 #6F7580。 | `com.BSports.JobsOCDemoSearchHistoryUserDefaultsKey` | 2026-11-24 旧 OC 已实测白天、黑夜打开及取消搜索，启用可选底栏时搜索隐藏并取消恢复。截图像素与两套输入底色、边框色一致。白天边框对页底、输入底分别为 3.81∶1、3.41∶1。新 OC 改动文件通过 arm64 语法检查，整包与实屏待验。 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)（`setSearchEnabled`）／[搜索输入样式](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCModules/JobsOCSearcher@Pods/Core/JobsOCSearcherView/JobsOCSearcherView.m>) | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)（`setSearchEnabled`）／[搜索输入样式](<../Libs/OCBaseConfig/JobsMixFunc/JobsOCSearcher/JobsOCSearcherView/JobsOCSearcherView.m>) |
| SKEL-08 | 搜索匹配、关键词高亮与空态 | 首页目录、独立 Searcher Demo、Markdown 文档目录按原各自字段过滤。可见结果的标题、副标题、释义或相对路径中，每段匹配按当前主题显示为白天黄底白字（#927000）、黑夜灰底白字（#616161）。 | 空关键词显示原落地态或完整文档目录。输入、清空、切换主题或复用列表行时根据当前关键词重新渲染。 | 沿用 SKEL-07 的首页历史键及 Searcher Demo 原历史键。文档目录关键词与高亮仅在当前页面内存。 | 2026-11-24 两套实现共用逐字一致的高亮逻辑，arm64 Debug 模拟器 App 均构建通过，安装的主程序与调试动态库均与构建产物核对一致。在 iOS 27.2 模拟器实际点开首页搜索、输入关键字并核验结果，另验 Searcher Demo 白天／黑夜的重复命中与清空，以及 Markdown 文档目录的路径匹配。两套截图的高亮背景像素分别核对为指定黄、灰色。旧工程首页保留首次成功截图，后续重试在原有菜单触发处间歇未命中。隔离 UIKit 断言覆盖重复中文、大小写及重音、空关键词和结果行复用。真机待验。 | [首页入口](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)／[结果行](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRootFoldTableCell/JobsOCRootFoldTableCell.m>)／[Searcher Demo](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@JobsOCSearcherCore/JobsOCSearcherDemoVC/JobsOCSearcherDemoVC.m>)／[Markdown 文档目录](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@JobsOCMarkdown/JobsOCMarkdownDocumentsDemoVC/JobsOCMarkdownDocumentsDemoVC.m>) | [首页入口](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)／[结果行](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRootFoldTableCell/JobsOCRootFoldTableCell.m>)／[Searcher Demo](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@JobsOCSearcherCore/JobsOCSearcherDemoVC/JobsOCSearcherDemoVC.m>)／[Markdown 文档目录](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@JobsOCMarkdown/JobsOCMarkdownDocumentsDemoVC/JobsOCMarkdownDocumentsDemoVC.m>) |
| SKEL-09 | 左侧栏结构 | 左上按钮及左缘手势打开；用户信息／崩溃日志／最近使用／设置／关于 | 默认following，比例0.5，宽不超过320缩放单位；左导航源码已设置“打开侧栏”AX语义与稳定标识 jobs.coverage.open.sideMenu，本批原生UI测试已实际点击并确认首页平移 | `JobsOCDemoSideDrawerFixed（false为following）` | 最近使用接入实际列表；关于仍Toast占位 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 1406 行（`demoSideMenuTitles / handleDemoSideMenuItemAtIndex`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 1203 行（同入口） |
| SKEL-10 | 侧栏内容联动与比例 | 设置切following与fixed；following将主页向右推移，fixed覆盖主内容；公共配置支持比例 | 首页当前固定0.5，设置未提供半开／全宽比例选择 | `JobsOCDemoSideDrawerFixed` | 跟随／固定已接入；首页全宽选择缺失 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 1484 行（`byPresentedRatio(0.5)`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 1517 行（`byPresentedRatio(0.5)`） |
| SKEL-11 | 分组展开／收缩 | 每组可单独展开收起；右上菜单批量切；搜索匹配时展开结果 | 默认第一组展开；展开集合在内存，非跨启动记忆 | `expandedDemoSectionIndexSet（内存）` | 已实现 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 3706 行（`foldDemoSectionsWithFirstUnfolded`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 3739 行（`foldDemoSectionsWithFirstUnfolded`） |
| SKEL-12 | 分组拖放顺序 | 长按组头及编辑移动；释放写顺序；移动时同步展开状态；“其他”强制末尾 | 保存终点顺序并在下次启动恢复；未找到“不记忆”设置 | `com.BSports.JobsOCDemoListSectionOrderUserDefaultsKey` | 持久排序已实现；记忆开关缺失 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 3297 行（`saveDemoSectionOrder`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 3330 行（`saveDemoSectionOrder`） |
| SKEL-13 | 功能置顶／取消 | 功能项置顶后出现独立顶部section并从原组移除；取消回原组并展开，定位顶部 | 默认无置顶；与最近使用独立；按稳定类型key保存 | `com.BSports.JobsOCDemoPinnedDemoUserDefaultsKey` | 已实现 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 2677 行（`pinDemoViewModel`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 2710 行（`pinDemoViewModel`） |
| SKEL-14 | 悬浮时间外观与移动 | 深蓝#1565C0／白字（静态对比5.75:1）、标题18粗体／时间13等宽数字随字体缩放，按本地化字形和安全区测量，padding16/10；短按进入世界时钟，原地长按 0.5 秒后松手直接隐藏，不弹确认。达到 8 pt 即拖动，松手吸附最近一边 | 默认显示在导航栏下方，详见 SKEL-32。保留设置显隐和全屏四边吸附、布局／字体／语言变化保持吸附边并钳制，禁止固定宽和持续缩字 | `com.jobs.demoList.showsSuspendTimeButton；拖动坐标本页内存` | 2026-12-13 两个工程分别在独立副本完成 arm64 Debug 构建。两端手势处理函数一致，提取原函数用临时事件桩验证了 13 种事件序列，覆盖取消、失败与拖回。此前共享生产测量实现单轮UIKit 682断言通过；两最终arm64包与中文浅色物理用例通过：长按位移／松手互斥／导航区可触／计时不拉回／push返回保位；字体和旋转实机矩阵待验 | [OC新首页](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)（字号／测量／布局、push与长按） | [OC旧首页](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)（字号／测量／布局、push与长按） |
| SKEL-15 | 时间隐藏恢复与计时 | 设置可重显；隐藏暂停时间Timer，显示恢复；不影响其它浮控 | 长按取消、拖回起点均不隐藏。关闭后重启保持隐藏，设置可重开 | `com.jobs.demoList.showsSuspendTimeButton` | 首页与 `JobsOCDemoListSettingsVC` 共用存储，正常启动使用标准偏好，覆盖路由单独隔离 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) （`handleSuspendTimeLongPress`、`refreshSuspendTimeButtonVisibility`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) （`handleSuspendTimeLongPress`、`refreshSuspendTimeButtonVisibility`） |
| SKEL-16 | 左下“按” | 紫色50×50；短按音效并切顶部／底部；0.8秒长按后1.2秒白色环进度和1.18缩放；释放／取消停止并吞随后短按 | 默认显示；支持拖动与吸边；短按位置开关在内存 | `suspendFuseLongPressConsumed / button.selected（内存）` | 已实现 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) （`updateSuspendCornerLayout`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) （`updateSuspendCornerLayout`） |
| SKEL-17 | 右下旋转计时 | 橙色50×50，22pt粗体秒值；默认旋转，每秒加1；点击同时暂停／恢复动画和Timer，长按Toast | 默认显示且运行；计时与暂停态不跨启动记忆 | `ViewController_1.suspendSpinBtn.timer（注册ID，不是偏好）` | 已实现 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) （`updateSuspendCornerLayout`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) （`updateSuspendCornerLayout`） |
| SKEL-18 | Bug调试入口 | Debug悬浮Bug图可拖，长按0.8秒隐藏，摇动恢复；点击调试面板；搜索临时抑制入口 | Debug默认隐藏，第一次摇动显示；隐藏不销毁拖动位置 | `隐藏态内存；环境使用com.jobs.debugPanel.environmentIdentifier` | 已核查组件源码；实体摇动待验 | [JobsDebugPanelManager.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCModules/JobsDebugPanel@Pods/Core/JobsDebugPanelManager/JobsDebugPanelManager.m>) 第 369 行（`hideForCurrentLaunch`） | [JobsDebugPanelManager.m](<../Libs/OCBaseConfig/JobsMixFunc/JobsDebugPanel/Core/JobsDebugPanelManager/JobsDebugPanelManager.m>) 第 369 行（`hideForCurrentLaunch`） |
| SKEL-19 | 调试环境 | App注册本地Mock／httpbin／postman环境，切换回写网络基址；面板有环境和动作 | Debug默认local，恢复先前有效选择；Release不启动面板 | `com.jobs.debugPanel.environmentIdentifier` | 已实现；外部服务可用性未测试 | [AppDelegate+Func.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/入口/AppDelegate/AppDelegate+Func/AppDelegate+Func.m>) 第 134 行（`byEnvironments`） | [AppDelegate+Func.m](<../JobsOCBaseConfigDemo/入口/AppDelegate/AppDelegate+Func/AppDelegate+Func.m>) 第 171 行（`byEnvironments`） |
| SKEL-20 | 设置基础项 | 开屏开关、返回行为、时间显隐、主题、侧栏固定／跟随、启动入口、销毁提示；分区可收缩 | 按已有偏好恢复；开屏与入口变更按其下次启动／返回时机生效 | `各项key见对应资产；销毁提示key未在本次追到底层` | 已实现 | [JobsOCDemoListSettingsVC.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCDemoListSettingsVC/JobsOCDemoListSettingsVC.m>) 第 640 行（`generalSettingTitleArr`） | [JobsOCDemoListSettingsVC.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCDemoListSettingsVC/JobsOCDemoListSettingsVC.m>) 第 640 行（`generalSettingTitleArr`） |
| SKEL-21 | 语言与主题 | 语言支持系统＋简繁藏英日法西德俄韩Filipino。独立设置页右上留空，点按主题行按白天 → 黑夜 → 跟随系统 → 白天循环，即时更新当前值。设置列表组内分隔线统一按生效主题取实色，白天 #E4E4E4，黑夜 #38383A。普通 Demo 的导航快捷菜单仍可直接选择三态。 | 未保存时沿主题包默认白天；currentStyle保留任意legacy raw，followingSystem独立保存kind；effectiveStyle按真实Scene解析；手动模式固定，前台重校准 | `LanMgr / JobsTheme.currentStyle / JobsTheme.followingSystem`（不保留任何raw名称或前缀） | 旧 OC 的 arm64 模拟器 App 已构建，iPhone 17 Pro／iOS 27.2 实测 1 项通过，覆盖从首页进入设置、右上留空、单次点按循环、无弹层及重启恢复。最终属性宏写法通过两个修改编译单元的 arm64 语法检查。新 OC 设置源码逐字一致，导航例外已做双侧静态核查。原导航菜单及系统外观的历史证据见 RustOCR 主题验收。 2026-11-24 新旧 OC 的 Debug arm64 模拟器整包及设置页三态测试均通过。从首页进设置，在 iPhone 17 Pro／iOS 27.2 分别核对白天、黑夜和跟随系统浅色，主题行下方与相邻两条分隔线的像素一致。 | [JobsOCDemoListSettingsVC.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCDemoListSettingsVC/JobsOCDemoListSettingsVC.m>)（jobs_hidesDemoNavigationMenu／主题行点按） | [JobsOCDemoListSettingsVC.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCDemoListSettingsVC/JobsOCDemoListSettingsVC.m>)（jobs_hidesDemoNavigationMenu／主题行点按） |
| SKEL-22 | 列表文字策略 | 一般／省略号／缩小字体／连续跑马灯／左右往返；设置回写并刷新目录 | 默认continuous策略；不同主题配对前景背景 | `com.jobs.demoList.cellTextDisplayStrategy` | 已核查枚举与设置；默认以Preferences源码为准 | [JobsOCDemoListSettingsVC.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCDemoListSettingsVC/JobsOCDemoListSettingsVC.m>) 第 670 行（`cellTextDisplayStrategyTitleArr`） | [JobsOCDemoListSettingsVC.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCDemoListSettingsVC/JobsOCDemoListSettingsVC.m>) 第 670 行（`cellTextDisplayStrategyTitleArr`） |
| SKEL-23 | 刷新、空态与手势 | 首页下拉反馈／尾部刷新接线；列表空态按钮；滚动收菜单；搜索隔离侧缘手势；子页不得抢开侧栏 | 本地目录，不是服务端分页；空态保留恢复动作 | `刷新状态内存` | 已核查接线；取消竞态与完整无障碍待验 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 3885 行（`demoListEmptyDataButtonModel`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 3918 行（`demoListEmptyDataButtonModel`） |
| SKEL-24 | 前后台与离屏Timer | 时间与旋转两Timer均配置JobsTimerBackgroundPolicyPauseAndResume；Scene记录前后台，Root销毁移除Timer，离开首页收侧栏 | 配置为后台暂停／前台恢复；首页viewWillDisappear未显式暂停两项浮控Timer，实际回调与离屏行为待验 | `Timer注册ID；无新偏好` | 后台策略已核查配置；运行与离屏效果待验 | [ViewController@1.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 804 行（`JobsTimerBackgroundPolicyPauseAndResume`） | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 837 行（`JobsTimerBackgroundPolicyPauseAndResume`） |
| SKEL-25 | 全局通知、日志与共享数据 | App 启动注册本地通知、崩溃监控、主题资源、键盘／导航基础配置。桌面小组件由 `iOS Widget` Demo 读写计数并请求 WidgetKit 重载。 | 风险门禁放行后首次同步语言快照，语言变化时再次同步。计数缺省为 8，时间缺省为读取时刻，语言缺省为系统首选语言或 `en`，译文表缺省为空。扩展将下一次常规刷新请求设在约 15 分钟后，实际刷新由系统调度。 | `group.com.JobsOCBaseConfigDemo` 下原有 `jobs.widget.counter`、`jobs.widget.updatedAt`、`jobs.widget.languageCode`、`jobs.widget.localizedStrings` | 旧 OC 扩展通过 arm64 模拟器构建及 Objective-C 类链接检查。宿主构建计划包含共享存储及两个 OC 调用方，隔离副本已编译 `WidgetVC.o` 和 `JobsWidgetCenterBridge.o`。完整构建先遇到既有 RustOCR 旧路径，隔离修正路径后因可用磁盘空间不足提前停止。桌面安装与跨进程刷新待验。 | [AppDelegate+UIApplicationDelegate.m](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+UIApplicationDelegate/AppDelegate+UIApplicationDelegate.m>)／[共享存储](../../../JobsOCBaseConfigDemo@ByPods/JobsOCWidgetShared/JobsOCWidgetSharedStore/JobsOCWidgetSharedStore.m) | [AppDelegate+UIApplicationDelegate.m](<../JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+UIApplicationDelegate/AppDelegate+UIApplicationDelegate.m>)／[Demo](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@系统能力与多媒体/Demo@Widget/ViewController/WidgetVC/WidgetVC.m>)／[共享存储](../JobsOCWidgetShared/JobsOCWidgetSharedStore/JobsOCWidgetSharedStore.m) |
| SKEL-26 | 最近使用 | 侧栏进入独立最近列表；普通首页／搜索结果／最近列表统一真实跳转时记录，稳定Demo标识去重前插；返回保留最近来源 | 初始为空，最多30项；忽略已删除注册项；图标、标题、轻点重载完整空态；显示时及语言／主题通知重新读取，随宿主明暗和十语切换 | `com.BSports.JobsOCDemoRecentDemoUserDefaultsKey`（NSUserDefaults；重启恢复） | 源码已实现且前轮两工程arm64构建通过；新OC由搜索真实进入后已读回持久化cls:JobsMicroSandboxDemoVC；最近页重启UI／从最近进入并返回、30项上限和主题／十语仍待验 | [根目录记录与过滤](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 2528 行（`rememberRecentDemo / recentDemoEntries / pushDemoViewModel`）；[最近列表](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRecentDemosVC/JobsOCRecentDemosVC.m>) | [根目录记录与过滤](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) 第 2561 行（同入口）；[最近列表](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRecentDemosVC/JobsOCRecentDemosVC.m>) |
| SKEL-27 | 仓库根目录 `.项目相关报告/` | OC 新旧工程均从磁盘查阅报告，[**Xcode**](https://developer.apple.com/xcode/) 工程导航不显示报告目录 | 不关联任何 target，不参与编译、资源复制或打包 | 仅存磁盘，无 App 偏好或运行时生命周期 | 两份工程配置均已解析，未实看 OC 导航 | [新工程配置](<../../../JobsOCBaseConfigDemo@ByPods/项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcodeproj/project.pbxproj>) | [老工程配置](<../项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcodeproj/project.pbxproj>) |
| SKEL-28 | 世界时钟与首页名称 | 源码已实现：短按悬浮时间进入独立世界时钟页，按页面中线居中标题，为返回按钮对称留白。首页统一“功能实验室”，保留项目来源副标题；不增加Demo入口、不记最近、不改变目录计数 | 设备当前时区独立置顶；世界时区按当前有效UTC偏移各1代表、可与本地偏移重复；Paris／New York优先其组；包含30／45分钟偏移；完整日期、星期、秒值、UTC偏移和IANA；DST／系统时区准确 | 当前时区按系统、顶部独立强调卡片；制式原生开关默认关（24h），左标题随值显示24／12小时制，偏好键`com.jobs.worldClock.uses12HourFormat`，空值按关；只影响世界页，切换立即刷新并保留滚动；12h明确大写AM／PM（午夜12AM、正午12PM）；前台1秒刷新，离开／后台停 | 本工程在 iPhone 18 Pro 模拟器（iOS 27.2，简中）实跑 `testHomeClockDragOpenHideAndRestore`，29.216 秒，0 失败。覆盖拖动、短按、带返回按钮的标题中线（误差 ≤ 2 pt）、长按松手直接关闭、设置重开。测试用隔离偏好，真机和跨重启显隐待核。此前共享生产目录实现单轮1134断言通过；主体两arm64包和中文浅色完整物理链路通过（正式标题、24↔12、保持滚动、重启记忆、返回）；末尾返回文案补线新6／旧4已构建，新共享设备上的旧端返回短回归13.641秒通过；十语三主题与系统时区／DST实际切换待验 | [世界页](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCWorldClockVC/JobsOCWorldClockVC.m>)／[目录模型](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCWorldClockVC/Model/JobsOCWorldClockCatalog/JobsOCWorldClockCatalog.m>) | [世界页](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCWorldClockVC/JobsOCWorldClockVC.m>)／[目录模型](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCWorldClockVC/Model/JobsOCWorldClockCatalog/JobsOCWorldClockCatalog.m>) |
| SKEL-29 | 测试target Pods上下文 | 安装时显式声明真实Tests并继承Pods搜索路径；同名配置仅合并App显式头／framework／library搜索设置，保留Tests已有值与继承变量 | 安装后、实际组件测试构建前校验Tests专属xcconfig及App自有搜索上下文；缺失明确失败；未安装Pods仍可audit-only盘点 | `构建配置；无App运行时偏好、行为或生命周期变化` | 源码与正式CI已验：Tests专属Debug／Release xcconfig真实生成并通过安装后门禁；52组件配置审计、53次XCTest调用共168case全过（App15、DeviceGuard5分别核验）、10个生产harness、最终GUI App构建与产物上传均通过；[72c55121／run44111252268](https://github.com/JobsKits/JobsOCBaseConfigDemo/actions/runs/44111252268)。本机App完整15项中英文均通过；官方Debug App已按官方摘要与真实Mach-O身份核验，同原包无重签／重编正常启动并实看首页；详见[最终CI与制品验收](./GitHubActions修复/README.md#final-ci-20261117)，不外推完整OCR交互或硬件矩阵 | 新OC正式Tests配置与冻结守卫已同步；[3ba49910／run44170184730](https://github.com/JobsKits/JobsOCBaseConfigDemo/actions/runs/44170184730)已成功，112Pod双配置、168例次／10个harness及Debug／Release构建已核验，官方Debug包身份与启动由新侧原件独立记账；UI不跨宿主外推 | [Podfile.deps](../Podfile.deps)／[Podfile](../Podfile)；[集成适配器](<../Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_stability_integrated.rb/jobs_stability_integrated.rb>)的`inherit_test_search_context / installed_test_configuration`。2026-12-14 本地复验沿用已安装的 Pods 和 Rust OCR 库。[组件清单](../Tests/ComponentStability/manifest.json)已同步迁移路径和用例数，[网络聚合头](<../JobsOCBaseConfigDemo/业务逻辑/Common/网络请求/App 的所有网络请求Api/JobsNetworkingHeader.h>)显式引入域名接口，[宿主测试](../JobsOCBaseConfigDemoTests/JobsOCBaseConfigDemoTests.m)加载正式主题资源并按 8 毫秒间隔检查面板入场。Xcode 27.2 模拟器 Debug 186 例、Release 4 例及 10 个生产回归入口通过，Debug App 构建和打包通过。[原失败运行](https://github.com/JobsKits/JobsOCBaseConfigDemo/actions/runs/49205429418)的修复待远端验收。 |
| SKEL-31 | 宿主隐私清单 | `post_integrate` 核对宿主资产并更新资源复制脚本，构建时在 Pods 资源复制后恢复宿主清单。 | 生成宿主资源复制脚本时默认启用，纯净安装同样执行。归档按 Xcode 安装路径恢复。 | 工程中的 `PrivacyInfo.xcprivacy` 与 App Bundle 中的对应资源，无运行时偏好键。 | 新旧两仓隔离副本的 Xcode 基础安装和 Sourcetree 安装均通过。生成脚本包含唯一恢复段，模拟构建和归档复制结果与源文件逐字节一致。老工程的缺失清单报错已隔离验证。实际 App 构建和归档待验。 | [宿主清单](../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/启动配置/PrivacyInfo.xcprivacy)／[Podfile](../../../JobsOCBaseConfigDemo@ByPods/Podfile) | [宿主清单](../JobsOCBaseConfigDemo/启动配置/PrivacyInfo.xcprivacy)／[Podfile](../Podfile) |
| SKEL-32 | iPhone Duo 首页窗口变化 | 折叠、展开、旋转或安全区改变后，左上时钟默认距导航栏下沿 8 pt。左下按键和右下旋转计时按钮距侧边 15 pt、底边 20 pt，均以安全区为准。手动拖动后保留吸附边 | 允许竖屏和左右横屏。保留拦截页与专用横屏 Demo 的方向约束。首页列表、搜索、最近、设置、世界时钟按当前安全区布局，已打开的侧栏随宿主重排 | 位置仅保留于当前首页实例。显隐沿用 SKEL-15，重排不重启计时 | 见[窗口验证](#duo-validation) | [首页](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)、[方向](<../../../JobsOCBaseConfigDemo@ByPods/JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+UIApplicationDelegate/AppDelegate+UIApplicationDelegate.m>) | [首页](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)、[方向](<../JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+UIApplicationDelegate/AppDelegate+UIApplicationDelegate.m>) |

<span id="duo-validation">2026-12-22 窗口验证</span>。新旧两端已替换首页悬浮按钮的首次定位逻辑。分别提取生产布局方法，使用临时视图与手势桩覆盖九组窗口和安全区、导航栏高度变化、吸附与拖动保护，各通过 220 条断言。[首页窗口测试](<../JobsOCBaseConfigDemoUITests/JobsOCBaseConfigDemoUITests.m>) `testHomeFloatingControlsFollowWindow` 已用模拟器 SDK 编译为 arm64 对象，本轮未直接执行该用例。本工程 workspace 的 Debug 1.0（1）使用模拟器 SDK 27.3 构建通过，主程序为 arm64，调试动态库 SHA-256 前 12 位为 `3acc23d77494`。分组说明沿用容器测宽，侧栏继续使用自动安全区调整。本工程在 iOS 27.3 的 iPhone Duo 模拟器中通过独立测试进程启动正式首页，逐张核对展开、闭合、半折、旋转和重新展开五张截图。浮钟避让导航，两个底部按钮保持在安全区两角。[导航基类](<../Libs/JobsOCBaseCustomizeUIKitCore/UIViewController/BaseVC/JobsNavSettingVC/JobsNavSettingVC.m>) 已修正侧边安全区误算为顶部留白的问题。真机、分屏、各 Demo 内页及拖动手势未在本轮逐项实测。
| SKEL-32 | AppIcon 环境绶带 | App 构建时读取主工程 `其他/Resources` 下的原始 AppIcon 并生成环境图标。老工程通过宿主 Build Phase 生成同级派生图标。新工程通过本地 Pod 生成独立 catalog，由主 App Resources 编译注册的 `DerivedAppIconAssets.xcassets`，该派生引用独立于 Xcode 导航树。 | Debug 和 Release 分别生成相应绶带，原始 AppIcon 保持只读。生成失败时中止构建。 | 构建期资源，无 App 运行时偏好。 | 老工程已在隔离的中文空格路径执行实际构建阶段，Debug／Release 均通过 iPhoneOS `actool` 编译并核对图标名称，原始文件逐字节一致。2026-11-23 两侧 Debug arm64 整包均通过构建和模拟器首启，成品主图标名均为 `JobsAppIconRibbon-Debug`。新工程恢复主 App Resources 注册后，Debug／Release 已通过生成与 `actool` 编译。Release 整包和真机桌面显示待验。 2026-11-24 确认导航树无派生引用，主 App 的 Debug 整包构建通过，App 包内主图标确认为 `JobsAppIconRibbon-Debug`。使用生产生成器与原始资源的隔离工程通过 Debug 模拟器和 Release iPhoneOS 图标编译。 | [JobsAppIconRibbon 配置](../../../JobsOCBaseConfigDemo@ByPods/JobsOCModules/JobsAppIconRibbon@Pods/JobsAppIconRibbon.config) | [JobsAppIconRibbon 配置](<../Libs/构建工具/JobsAppIconRibbon/JobsAppIconRibbon.config>)／[宿主 Xcode Build Phase](../项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcodeproj/project.pbxproj) |

### 1.1、<span id="avatar-history-demo-20261126">下拉头像为轮播图</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

2026-11-28 的视频加载增量通过 iOS 模拟器 arm64 完整构建。选中视频后由宿主准备文件，进度已知时显示百分比，未知时显示转圈。准备完成后从本地播放，默认静音。切页、折叠、离开或进入后台取消未完成的准备。Demo 使用本地样片演示分段传输和页内缓存命中，无持久化及网络请求。在 iPhone 17e／iOS 27.2 的实际 Demo 验证下拉展开、左滑至视频、显示「下载中 43%」、完成后进度消失、默认静音、切换喇叭和点击页码返回后再次进入视频命中页内缓存。模拟器验收覆盖喇叭状态，实际出声和震动待真机确认。

功能实验室可搜索「下拉头像为轮播图」。默认显示圆形当前头像。列表顶端下拉后渐进放大，松手达到阈值后留在轮播，上滑复原。历史可手动横向浏览，页面可见、历史多于一张且没有视频时通过 JobsOCTimer 轮播。长按后确认删除对应项，最后一张删除后显示默认头像。示例图片仅存本页内存，无网络及用户资料写入。组件采用主 App target，见[伸缩组件](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@头像伸缩与历史/JobsOCAvatarHistoryView/JobsOCAvatarHistoryView.m>)和[验收需求](./头像伸缩与历史轮播需求.md)。iPhone 17／iOS 27.2 的独立宿主已通过六项组件检查及一项 XCUITest 手势回归。Demo 完整工作区通过 arm64 和 x86_64 模拟器构建。旧 OC App 安装到 iPhone 17／iOS 27.2 后，独立测试运行器通过真实 Demo 路由完成同一项手势回归。

系统相册可选照片和视频。视频沿用原始媒体类型读取并复制到应用临时目录，选中后更新当前头像封面，下拉轮播时当前视频排在第一项。视频缓存随 Demo 销毁清理，删除当前视频后使用最近的历史头像。头像页不启用全局空数据占位。iPhone 17e／iOS 27.2 两套均实测从系统相册选择 MP4，首屏下拉轮播呈现视频且静音按钮可切换。

列表从导航栏底边与安全区所允许的可见区域开始。点头像打开共用的全宽深色资源面板，其入口依次为「📷 拍摄」「从手机相册选择」及独立的「取消」。相册可以选图片或视频，照相拍摄静态头像，取消保留当前项。视频通过 ZFPlayer 的 AVPlayer 子规格播放，默认静音，在准备或缓冲时中央旋转指示，右上角切换音量。导入的视频临时文件随 Demo 生命周期清理。相册／照相选择面板直接编入主 App target。

2026-11-28 补齐视频轮播规则。下拉到上限释放后触发一次轻触感和随包短声。当前和历史资源只要含视频便暂停自动翻页，删除或替换后重新计算；纯图片遵循组件开关，默认开启。展开视频默认静音，可在当前页手动开声。离页和进入后台停止播放，折叠态对视频显示预先缩采样的无声 GIF。样片保留原 H.264 画面并加入演示用合成短音轨，咻声来自 JobsIM 随包素材。

「注册/登陆/忘记密码」增加「认证卡片」演示，原两种样式继续可用。登录、注册、找回密码共用卡片，含焦点清除、密码显隐、切换触感和行内反馈。可复用组件注册下限默认 15 字符，演示设置为 4 字符。成功账号建议只记录最近一次通过本地校验的登录用户名，记住密码通过公开回调由宿主处理。演示无后台账号请求和密码存储。[认证卡片 API](<../Libs/OCBaseConfig/JobsMixFunc/JobsAppDoor/View/JobsAppDoorContentView/JobsAppDoorContentView.h>)。

本次通过 Debug 模拟器完整构建，并在 iPhone 17／iOS 27.2 上用独立 XCTest 运行器进入实际 Demo。交互覆盖下拉展开、含视频时保持当前页、横滑进入视频、静音开关、认证模式、错误提示、密码眼睛、输入清除和四位密码注册校验。运行器按现有偏好关闭开屏广告测试，两端 App 包核对 H.264＋AAC 视频、15 帧 GIF 和 170 毫秒短声。实体设备的触感与实际出声待核。

**<span id="oc-voip">系统来电与 VoIP 推送</span>**

- [功能实验室](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@系统能力与多媒体/Demo@JobsOCCallKit/JobsOCCallDemoVC/JobsOCCallDemoVC.m>)搜索「CallKit · PushKit」。进入页面时创建通话中心，默认关闭推送注册，不录音。「模拟 VoIP 载荷」生成本地 call.invite、callId 和 expiresAt，经过宿主解码后上报。「测试过期载荷」只显示本地拒绝，不触发来电。「模拟系统来电」直接上报。系统拒绝时展示错误，支持接听、挂断、本页结束模拟、30 秒超时及退出清理。仅在内存保留本次状态。
- [封装](../Libs/OCBaseConfig/JobsMixFunc/JobsOCCallKit/Core/JobsOCCallCenter/JobsOCCallCenter.m)由主工程管理。宿主实现 `JobsOCCallHost`，启动时强持有 `[[JobsOCCallCenter alloc] initWithHost:self registerForVoIP:YES]`。启用 Push Notifications、Voice over IP 后台模式并配置匹配签名。令牌更新交给宿主按账号和环境登记，收到空令牌时撤销。前台与推送共用 UUID。只同步解析本地合法来电。按[系统必须上报标记](https://developer.apple.com/documentation/pushkit/pkvoippushmetadata/mustreport)分流，必报通知在回调内提交，重复通知分别完成。单通话、最近 128 个终态 ID 只在内存保存。信令成功后才能确认接听，收到系统音频激活再接通媒体。对端结束用 `endCall:reason:`，登出用 `center.stopCallCenter()`。
- iOS 27.3 模拟器已通过应用构建、3 项组件测试和 1 项[首页搜索回归测试](../JobsOCBaseConfigDemoUITests/JobsOCBaseConfigDemoUITests.m)。组件用内存上报器核验。界面实测从首页搜索进入、三个按钮可用、过期载荷拒绝并恢复可操作状态，见[模拟器截图](./JobsOCCallKit-过期载荷.png)。模拟器验证请设 `JOBS_SKIP_BUILD_IPA=YES` 保留已有构建快照。真机推送、系统来电画面、锁屏、冷启、多端首答和音频路由待验，示例不代表生产推送已开通。

### 1.3、<span id="voice-seek-demo-20261127">语音消息与倍速播放</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

功能实验室搜索「语音消息与倍速播放」。初始只显示预置语音，倍速默认 1×。短按倍速轮换，横向拖动波形定位，暂停状态保持。按录音按钮使用系统麦克风，完成后在当前列表新增临时语音。非波形区域左滑删除，退出清理本轮文件。录音与播放通过串行音频队列切换。组件直接编入主 App target。业务入口见[演示控制器](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@语音消息与倍速播放/JobsOCVoicePlaybackDemoVC/JobsOCVoicePlaybackDemoVC.m>)，行为见[需求](./语音消息与倍速播放需求.md)。完整 `Debug` 工作区的 arm64 模拟器构建与 iOS 设备签名构建均通过。模拟器安装后通过原生 UI 回归，覆盖倍速轮换、暂停时拖动并继续播放、麦克风录音和回放、滑动删除及离页清理。删除并离页后 App 沙盒无残留录音。物理设备交互待核。

### 1.4、<span id="contact-and-message-navigation">联系人、搜索与站内信</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<span id="contact-index-demo-20261128">联系人字母索引</span>从「功能实验室」打开，列表从实际导航栏下方的安全区域开始。右侧 A–Z / # 以每项 14pt 居中排列，纵向空间不足时收缩。英文及中文姓名按首字母分组，数字和 Emoji 归入 `#`。行首圆形头像取姓名的第一个完整字符，保留汉字、数字和组合 Emoji。头像依归一化后的姓名计算底色，同名固定同色，白色字形可在浅色和深色主题中辨识。点头像或整行都会显示姓名提示，通过 `contactSelectionHandler` 接入后续业务。每次打开重新加载进程内样例。入口使用项目现有 iconfont 排序图标，组件直接编入主 App target。[Demo 宿主](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@联系人字母索引/JobsOCContactIndexDemoVC/JobsOCContactIndexDemoVC.m>)。

右侧点按、拖动或列表滚动更新同一选中态。选中字母的字形放大 15%，触摸时显示尖头提示，松手收起。分组与选中态位于当前页内存，退出后释放。2026-11-28 的 iPhone 17e／iOS 27.2 点按 G、拖到 S 与松手测试属于上一版。2026-11-29 已在 iPhone 17e／iOS 27.2 模拟器验证导航下方布局、索引垂直居中、A 与 # 点按、向 C 拖动、松手收起字母提示以及点头像显示 Tips。英文、汉字、数字和组合 Emoji 均在 Demo 中检查。同一模拟器复验两套工程的联系人颜色截图。Objective-C Foundation 对十组姓名校验取色结果，包含全角、大小写和组合音标等价输入。色板与白字最低计算对比度为 5.34∶1。

首页搜索结果沿用首页当前分组序号，包含置顶分组占用的首位和用户拖动后的排序。结果继续显示匹配条目数及原有的条目副标题，缺少副标题时留空。搜索历史与展开状态沿用现有机制。[搜索结果行](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRootFoldTableCell/JobsOCRootFoldTableCell.m>)。

「功能实验室」→「站内信」提供两个入口。一般站内信沿用原列表，列表顶部内距为 4 个适配单位。进阶系统消息用模态导航，交互条可切换真实表格或集合视图。编辑时行内容让出复选框，选中显示绿色勾选。红色删除按钮确认选中项，左删除、右取消。默认左滑删除，可注入多项并继续横向滚动。长按默认用系统菜单删除、置顶或取消置顶。示例数据仅保留在本次模态生命周期中。iPhone 17e／iOS 27.2 两套均验证普通页返回、进阶页多选删除和取消、集合长按置顶、横滑多项及默认删除。[主 target 列表组件](<../JobsOCBaseConfigDemo/业务逻辑/Common/JobsOCEditableList/JobsOCEditableList.h>)。

## 二、<span id="shape">实现形态与已知差异</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**2026-12-15 · [Xcode 依赖管理](../Scripts/ScriptsByPods/README.md)**　`Pod Install` 和 `Pod Update` 默认回车执行基础模式，精确输入大写 `YES` 进入完整模式。选用官方 CDN 时，[Specs 适配器](<../Scripts/ScriptsByPods/Cocoapods相关脚本/【MacOS】🌐CocoaPods源自动选择.command/jobs_cocoapods_source.rb/jobs_cocoapods_source.rb>)在 HTTP/2 帧或流错误后，将同一 URL 的原生重试切到 HTTP/1.1。标记仅存于当前进程，不改变私有源和重试次数。工程定位、伪终端模式选择和请求回退已隔离验证，未执行完整依赖安装或更新。

Rust OCR 独立 Demo 的输入、结果、SDK 装配、生命周期与验证状态另见 [Rust OCR 集成资产盘点](./RustOCR集成/README.md)，不以首页登记替代识别功能验收。

- OC新工程：`byPods`，公共能力集中于 `JobsOCModules` 的 Jobs自建本地Pod；OC老工程：`main`，对应能力集成于 `Libs/OCBaseConfig/JobsMixFunc` 等主工程目录。需求保持同一口径，形态差异不产生两套产品要求。
- 两侧根控制器、设置与Scene文件路径相同，函数行号可因导入和封装有差异。首页显示项目名不同属于识别信息。
- 两侧侧栏“用户信息”“崩溃日志”“最近使用”“设置”进入实际页面；收藏占位由最近使用替代，置顶保留；“关于”当前只弹Toast，不能计为完整关于流程。
- “记住组拖放终点”已有；“不记忆／重启还原”的显式设置本次未找到。首页半开／全宽比例选择也未找到；公共Drawer能配置比例不等于首页有可操作入口。

## 三、<span id="verification">后续比对与验收</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 对照Flutter先逐项核查相同资产编号对应的入口、状态变化和返回恢复，再补缺口；不要以另建Demo子页替代App骨架能力。
- 原生后续应验证：开屏倒计时／跳过／前后台恢复／移除后不可返回；搜索取消恢复；侧栏两内容模式及手势取消；组拖放终点重启恢复；置顶与取消的原组归属。
- 浮控应验证全屏边界、吸边、长按取消、隐藏恢复、进后台与离屏Timer策略；Bug应实体摇动、长按隐藏、临时抑制及多Scene验证。源码未显式表达的Timer后台策略仍为待核项。
- 主题入口现状须与“白天／黑夜／跟随系统”要求区分；语言入口存在不代替所有文案完整翻译验收。空态、无障碍、大字体、离线媒体缓存和外部权限服务均需独立验证。

- 归档联动例外：本轮曾调用现有 CoverageCatalog 生成器 `--apply`，更新本工程巡检 `Coverage/routes.json / Flows.json / SourceAudit.json` 的报告路径与文档登记；两 OC 合计 6 份输出。生成器校验 valid=true，业务 route 243／scenario 204、业务源码证据哈希更新数 0；文档数新工程307／老工程187各增加本盘点1份。这属于生成文档清单写入，不能描述成纯只读核查。生成前没有可靠逐字快照且工作区已有改动，未用HEAD覆盖或推算逆改；后续审阅需保留此边界。

- 2026-11-15 菜单视觉与锚定需求：用户确认以 [**Flutter**](https://flutter.dev/) 首页菜单为参考，将三原生首页菜单整理为紧凑圆角卡片、柔和投影与可辨识的表面层次；保留唯一圆圈省略号触发、搜索／批量展开收缩／设置三项动作及外点关闭。菜单必须将真实按钮坐标转换到承载浮层后定位，核对右侧对齐、按钮下方间距、安全区与屏幕边界；明暗主题、长翻译及布局变化下避免偏位或裁切。本轮源码按此合同实现：表面浅色 `#E8EFEB`／深色 `#232C28`，黑色投影半径8pt、偏移(0,4)、透明度0.18／0.42，菜单内容单独裁切，不绘制分隔线；原先左移一个按钮宽度的锚点已改为按钮右缘。构建与模拟器结果在下方单列记录。

- 2026-11-15 本轮验证：两工程均以 `ARCHS=arm64 ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO` 完成 Debug 模拟器构建；24份语言字典通过 `plutil -lint`，新增键各一次，两份工程文件通过语法校验。修正新工程同步目录裸拷贝 README 的重复资源冲突，老工程将最近列表 `.m` 加入主App源码成员。源码核对菜单／锚定与最近行为相同，最近列表文件逐字一致；未修改公共组件或第三方代码。主控曾受 DeviceHub/CUA 窗口错误与超时影响；恢复后已实际验证两OC中文浅色菜单外观与位置，新OC搜索真实进入通过；最近列表重启恢复仍待验。

- 2026-11-16 无障碍补线：两OC首页中文浅色菜单的阴影、圆角、按钮右缘锚定、下方间距、屏幕右缘不裁切已实际验收；新OC点击搜索并由结果进入真实沙箱页通过。首页两个现有图像按钮源码已配置AX语义：左“打开侧栏”（`jobs.coverage.open.sideMenu`）、右“更多”（`jobs.coverage.open.functionMenu`，展开态名称不变）；名称随语言刷新，三菜单Cell源码已配置独立AX行，沿用各自完整标题与编号0／1／2标识，透明外壳／表格不作为独占AX元素。仅修改首页与24份语言字典，未调整布局或公共框架；首轮增量曾因磁盘空间不足在构建准备阶段中断，可用空间恢复后顺序重跑；两OC补线arm64增量构建通过；新包英文资源已读回 More／Open sidebar；两最终补线包实际AX读取仍仅见右上一个无label button、首行text／编号0，左导航与其余菜单行未完整暴露；产物与安装包哈希一致，已排除装旧包。最近页入口／返回／重启UI仍待验。

- 新OC最近使用已有单次真实写入证据：从独占搜索输入“微应用沙箱”，选择结果进入真实 `JobsMicroSandboxDemoVC`，宿主 `NSUserDefaults` 回读最近数组为 `cls:JobsMicroSandboxDemoVC`。这证明搜索真实路由的记录与落盘；不代替最近页重启恢复、从最近进入及返回来源验收。子页自定义返回缺AX且坐标操作受窗口错误影响，未将受阻动作写成通过。

- 2026-11-16 只读诊断：新增AX标识及中文标签确实存在于新包二进制；UIBarButtonItem工厂保留原customView，Jobs导航配置交付原bar items，GK setter直接赋予navigationItem，未检出显式重建按钮、accessibilityElements覆盖或隐藏子AX的源码。UIKit导航代理层、运行时属性与读取层差异尚未定位，不能把源码补线或构建通过当成AX交互通过；本次诊断未改代码、未重建。

- 2026-11-16 新确认骨架合同：时钟按本地化两行内容与字体缩放自适应；短按进入世界时钟、长按拖动替代旧隐藏确认，设置显隐保留。世界页本地专栏与全球UTC偏移代表列表分开，巴黎／纽约优先，完整当地日期／星期／秒值／UTC偏移／IANA，按系统DST和时区重算，前台刷新、离开及后台停止。首页改“功能实验室”且来源副标题保留；这属于App骨架，不新增Demo登记或最近使用。新增12小时制开关合同已确认：默认24h、独立持久偏好、明确AM／PM并覆盖12AM／12PM边界，仅作用世界页，首页继续24h。两OC源码已实现，模拟器Foundation 1134项目录／格式断言与UIKit 682项测量／布局断言通过，均为已核对两仓同实现的共享单轮计数；该阶段主App构建及真实交互尚未验收，最终状态见后续验收记录。

- 2026-11-16 世界页首轮真实XCTest（新OC final3）：长按移动、释放不push、进入导航区域仍可短按、秒刷新不拉回、进入世界页、24→12即时AM／PM与冷启动恢复12h均通过；12→24后可见行已24h，但离屏AX缓存仍有AM／PM，测试明确失败。截图另发现标题被基类覆盖为类名；两侧已补切换全表缓存／行高重建并保持offset；普通title／viewModel／GK标题修复在第二轮真实测试仍失败，已限定新页自有UILabel标题视图作为最终修复，禁止以字符串源码配置替代验收。最终两App（新final5／旧final3）arm64构建通过；共享独占模拟器上的最终真实XCTest均0失败，新41.692秒／旧38.931秒，已修复标题与缓存问题。新页次文字／组头改为72%主题主文字增强对比。旧OC首构建在规划写manifest时因errno28磁盘满中断、空间恢复后重跑通过，未计源码失败；仅本任务自建模拟器已删除可再生数据释放空间，xcresult／截图／日志保留。

- 2026-11-16 最终物理验收：独立轻Runner安装正常App，不使用coverage直达或debug自动打开；两OC分别长按0.7秒真实移动、松手不push、再拖到导航区域且仍可短按、等两个tick不拉回、短按进入世界页、同一根页面返回x／y不变均通过。世界页正式本地化标题、24→12即时大写AM／PM、滚动锚点与位置不变、终止／重启后12h恢复、关回24h且AX无离屏旧AM／PM、返回首页均通过。完整24份语言资源与最终App包逐键一致；实际仅中文浅色，藏文等十语、三主题、真实旋转／后台／系统时区与跨DST运行切换未完整遍历。最终截图发现旧世界页继承返回控件仍显示英文Back，新工程显示返回；已通过本页既有GK公开barItem.customView接口，仅给原UIButton刷新“返回”本地化与AX，保原动作／图标／尺寸，未改公共导航。末尾小增量（新final6／旧final4）构建通过，旧端返回文案真实短回归13.641秒0失败通过。日志new-ui-final2.log／old-ui-final.log及NewOCFinal2.xcresult／OldOCFinal.xcresult保留，失败轮次亦保留。

- 2026-11-16 外部环境重置：用户已确认清理模拟器设备集。新final5／旧final3先前已完成的完整物理通过证据保留，不计App失败；末尾页级返回文案新final6／旧final4构建通过，并在新共享设备609B上完成旧端13.641秒返回文案／实际点击回首页短回归。按用户授权仅重建一台共享设备继续尾项，不各自新建；延伸Flutter原包clock物理用例14.506秒通过、7个验证动作；原始日志与长拉证据由总表继续登记，不据有限场景宣布引擎错误已修复。

## 四、<span id="coredata-assets">Core Data 专项接入资产</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

2026-11-16 用户明确要求现有模型“接入、使用”，本节仅为本轮新增的 [**Core Data**](https://developer.apple.com/documentation/coredata) 专项资产，不将其它 Demo 子页纳入原骨架盘点范围。原有模型与持久化栈已连接到可达的手动操作页面，进入页面自动插入 Alice／Bob 的日志演示已替换；下表记录当前源码，不以源码存在替代运行验收。

| 编号 | 入口／资产 | 当前行为与默认值 | 持久化／生命周期／差异 | 代码位置 | 验证状态 |
| --- | --- | --- | --- | --- | --- |
| CD-01 | 首页、搜索与最近使用 | 「首页 → 数据库 → 原生数据库 → Core Data本地数据库示例」直达 `CoreDataVC`，沿用共同注册及跳转路径 | 搜索／最近使用消费同一控制器注册；稳定路由 `CoreDataVC` | [首页注册](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)、[页面](<../JobsOCBaseConfigDemo/业务逻辑/功能模块/Demo@数据库/Core Data/ViewController/CoreDataVC/CoreDataVC.m>) | 两工程最终构建通过，最终App均安装并冷启动到CoreDataVC；普通首页／搜索／最近使用点击仍未验 |
| CD-02 | 模型与容器 | 保留 `User(name: String, age: Int32)` 与固定 `JobsOCBaseConfigDemo` 模型名；容器加载成功后才缓存 | 两OC继续 `NSPersistentCloudKitContainer` 及既有默认存储描述，不更名／清库；没有模型或加载失败可再次重试，不再中止进程 | [模型](<../JobsOCBaseConfigDemo/其他/CoreData/JobsOCBaseConfigDemo.xcdatamodeld/JobsBaseConfig.xcdatamodel/contents>)、[AppDelegate](<../JobsOCBaseConfigDemo/入口/AppDelegate/AppDelegate.m>) 的 `persistentContainer` | 两份momd均在最终包；OC旧App实际创建SQLite，OC新重启新PID88560后读同一共享bundle库，均已有读回证据 |
| CD-03 | 数据与表单默认值 | 新安装空库，不自动写样例；有历史记录则继续读取。添加表单姓名／年龄均为空 | 姓名去两端空白后不能为空，年龄须为0～150整数；按姓名、年龄升序查询。Swift UIKit表单年龄默认18，为实际实现差异 | [CoreDataVC](<../JobsOCBaseConfigDemo/业务逻辑/功能模块/Demo@数据库/Core Data/ViewController/CoreDataVC/CoreDataVC.m>) 的 `editorAlert / saveEditor`、[存储层](<../JobsOCBaseConfigDemo/业务逻辑/功能模块/Demo@数据库/Core Data/JobsCoreDataUserStore/JobsCoreDataUserStore.m>) | 同源Store27项断言通过；OC旧初始0，种子后两最终App均显示姓名、年龄42、数量1；OC新继承同bundle库，非第二个全新空库 |
| CD-04 | 增删改查与失败处理 | 导航提供添加、重载、清空；点行编辑，左滑单删；清空须确认 | 每次写入立即 `save`，失败 `rollback`；错误显示于页面／编辑器，不用清库掩盖加载错误 | 同上 `reloadUsers / presentUserEditor / clearAction` 与存储层 `insertName / updateUser / deleteUser / deleteAllInContext` | 实际生产Store27项断言通过，含CRUD、非法输入及只读SQLite保存失败回滚；iOS按钮CRUD、清空取消／确认未验 |
| CD-05 | 生命周期与线程 | 页面出现及回前台重读；重新加载可再次请求尚未成功建立的容器 | 上下文操作通过 `performBlockAndWait`；成功写入不依赖退后台。App后台保存只处理已经加载的容器，不主动创建数据库 | [页面](<../JobsOCBaseConfigDemo/业务逻辑/功能模块/Demo@数据库/Core Data/ViewController/CoreDataVC/CoreDataVC.m>)、[AppDelegate](<../JobsOCBaseConfigDemo/入口/AppDelegate/AppDelegate.m>) 的 `saveContext` | 生命周期补线增量构建exit0；OC旧／新冷启动后同一库记录读回显示已实看；前后台／离页交互未验 |
| CD-06 | 空态、语言与主题 | `JobsEmptyAuto`完整空态含本地数据库图标、说明与重载；失败呈现错误；沿用全局语言和主题刷新 | 不增加私有语言开关；本地数据库教学页不请求业务API，不用假数据或网络图片；两OC源码语义一致，老工程直接编译主工程存储适配层，不增Pod | [页面](<../JobsOCBaseConfigDemo/业务逻辑/功能模块/Demo@数据库/Core Data/ViewController/CoreDataVC/CoreDataVC.m>) 的 `emptyButtonModel / refreshPresentation` | 两最终读回图已实看姓名／年龄／数量，通知弹窗仍遮挡其它区域；实际菜单按钮、空态与十语三主题全遍历未验 |
| CD-07 | 本地图标与主词库 | `CoreDataDatabaseIcon`矢量模板图标；12份现有语言资源各增25键，共同32键完整 | 仅追加缺失键；旧字节前缀与全部旧字典值保留；`%@`占位一致；十语及原fil／fil-PH保留 | [图标](<../JobsOCBaseConfigDemo/其他/libs/图片资源文件/xcassets/Assets.xcassets/CoreDataDatabaseIcon.imageset/Contents.json>)、`其他/libs/语言包` | 两App各12份完整词典与当前源解析字典逐项一致，momd均在包；图标资源与词库静态校验通过，图标UI和完整翻译界面待验 |

数据库图标于2026-11-16复用上一轮已取得的 [**iconfont**「迈鼎icon」集合](https://www.iconfont.cn/collections/detail?cid=51731)中 `charts_数据库_data`（ID `43964161`，作者 `G_G曉楠`）；取得时为原创、免费素材，使用依据见[平台法律声明第三节第4条](https://terms.alicdn.com/legal-agreement/terms/product/20220705100131999/20220705100131999.html)，不推断为开源许可证。从同一原始SVG重导出44×44pt矢量PDF，仅调整逻辑页尺寸以适配UIKit按钮，不改变图形路径；原图与最终版同尺寸渲染已实看无差异、无裁切。保留矢量与模板渲染，随本工程既有Assets目录打包。

2026-11-16本轮验证：OC新旧最终完整Debug arm64模拟器构建通过，补齐 `viewDidAppear` 生命周期后两次增量构建均exit0；外部 `coredata-native/oc-old-final-incremental.log` 与 `oc-new-final-incremental.log` 保留最终结果。首次 `byMJRefreshHeader` 刷新链类型降级错误及失败日志保留，两侧均已改用现有 `UIScrollView.byMJ_header` 后再接视图DSL。实际生产Store与实际模型共编译的27项MacOS存储断言通过，范围见[测试说明](../Tests/CoreData/README.md)。OC旧独立模拟器启动直达 `CoreDataVC` 已创建 `Application Support/JobsOCBaseConfigDemo.sqlite`，初始数量0；使用同一Store和App内模型向该隔离库写入 `Jobs CoreData runtime / 42` 后，重启探针读取数量1。该写入来自测试程序；实际菜单／按钮CRUD、清空取消／确认、语言和主题遍历尚未验收。最终包冷启动读回图oc-old-readback.png已实看姓名Jobs CoreData runtime、年龄42和数量1；通知授权弹窗遮挡其它区域。OC新最终包安装后明确终止旧进程，再以新PID88560启动；oc-new-readback.png同样实看姓名／年龄42／数量1，oc-new-runtime-read.log只读Probe为数量1。两OC包读取同一bundle标识下的共享模拟器库，OC新继承已有种子记录，不能表述为两个全新空库。首次辅助RuntimeProbe使用安装迁移前的过期container UUID失败，日志oc-runtime-probe-stale-container.log保留；动态取得新container后已成功，属于验证工具定位失败，不计为产品数据故障。三App打包的完整词典按OC旧12／OC新12／Swift11共35份与当前源解析字典逐项一致，三份momd均在包。Mac锁定下的完整点击、清空确认和十语三主题遍历仍未验。

## 五、<span id="reports">报告目录</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

本目录用于项目资产与审阅报告；根README保留为仓库入口，原有报告仅迁移并修正相对引用，不删减原文。其它源码旁README和OCDoc文档体系保留原位。


## <span id="jobs-toc-heading-11" data-jobs-toc="v2">当前时区卡片与制式标题合同（2026-11-16）</span><!-- jobs-toc:heading-end -->

用户明确要求原生世界页向Flutter学习：开关下方独立圆角当前时区卡片，以适配白天／黑夜的柔和强调底色、清晰主副文字和大号当前时间形成层级；卡内保留城市／IANA／UTC偏移、日期及星期，支持大字换行。全球列表仍在卡片之后。开关左侧标题反映已持久化的实际制式：ON为12小时制，OFF为24小时制，即时切换且十语完整。仅表现层增量，不改变偏好键、AM／PM、时区模型、生命周期、Demo注册或最近记录。

盘点：三个UIKit工程原为普通首分组行；SwiftUI虽为insetGrouped首分组，但没有独立强调底色与大号当前时间。实施前状态为待补齐；现四端生产源码已改，Swift语法通过，35份原生词典与SwiftUI十语言制式词条有效；实际UIKit字体／生产formatter小测1项0失败（160组合）通过。卡片主／副字浅色与深色四对对比均≥4.5。字体测量不代替实际AutoLayout接线；本工程当前合并arm64最终3包构建通过，22.030秒卡片真实用例1项0失败：当前卡片独立、IANA／UTC／星期完整、大号时间、24↔12标题立即同步与AM／PM、每秒推进保持frame，以及卡片滚出到世界行再返回仍完整。当前卡片使用私有独立复用标识，避免Default／Subtitle共用ID。两态及滚动归位图已导出，12h图已实看；测试结束恢复原格式。实际范围限iPhone18Pro／iOS27.2简中浅色，其它语言／深色／极端字号画面仍待验。


## <span id="home-return-sidebar-20261116">首页返回、侧栏与开屏浮控增量</span>

2026-11-16用户新需求，先登记后实现：设置增加真实开关“返回首页时收缩分组”，默认开；只从具体Demo返回主首页时自动收缩，关闭后保留离开时展开与滚动位置，手动单组／批量收缩仍可用。选择持久保存，不能被既有“返回回顶部并刷新”间接覆盖；设置、搜索、最近列表和世界时钟返回不冒充具体Demo返回。首页分组展开与浮钟坐标仍属视图内存，不泛称所有状态均跨启动保存。

用户报告左上侧栏点击无反应，并补充Swift疑似异常、OC正常：优先核查Swift实际按钮事件、宿主查找与呈现链路，OC只回归既有路径；没有既有侧栏的工程不额外创造侧栏入口。用户还报告浮钟盖住开屏：实际开屏呈现期间隐藏且不接收触摸，真正结束且首页可交互后恢复；重播／根切换／多Scene以当前owner的生命周期为准，不使用固定延迟。

收口复核补充：三UIKit时间Timer原先使用全局固定注册ID，两个首页实例会共用同一个Timer，按ID暂停可能影响另一Scene。现仅时间Timer改为每首页实例唯一ID：两OC懒注册`ViewController_1.suspendTimeBtn.<实例地址>`，Swift为`RootListVC.suspendBtn.<UUID>`；恢复／暂停／销毁使用自己的ID，旋转Timer与手势不扩围。原单Scene首页／开屏真实用例证据保留。另以生产源码逐字提取的两个ID及实际JobsTimerMgr／JobsSwiftTimerMgr后端验证暂停、恢复与移除隔离，独立XCTest两项／零失败；OC新旧Manager源码哈希相同。收口ID增量先受并行RustOCR集成阻断，旧失败日志保留；OCRowner修复guarded调用方及旧target membership后，两OC final6普通arm64增量均构建通过，独立冻结App及逐文件哈希，在A3以冻结包完成最终开屏短验：新10.225秒／旧7.214秒，两项／零失败；两端倒计时画面均无浮钟，skip后恢复可命中，四张截图已实看。该包未集成OCR Apple SDK，不代表OCR识别已验。Swift隔离副本已同步guarded OCR类与适配，唯一ID普通增量构建通过，在新共享设备A3（JobsDemoSharedFinal3）真实开屏短验1项／零失败（13.072秒），倒计时画面无浮钟、skip后恢复可命中且截图实看通过。各阶段包和证据明确对应，实际多Scene窗口组合仍待验。

起始缺口：新返回收缩开关尚未提供；UIKit原有返回刷新可能重建展开集合；SwiftUI当前只有一个未提供收缩交互的“系统 UI Demo”分组、没有侧栏，也没有独立开屏。新增开关须在SwiftUI补齐该既有组的手动展开／收缩语义；不新增侧栏或开屏。三个UIKit工程的侧栏按钮及开屏期间浮控命中需要本轮复测。当前源码已接入新开关及具体Demo返回门禁：OC新旧键com.BSports.JobsOCDemoListCollapseOnDemoReturn、Swift键RootList.collapseOnDemoReturn、SwiftUI键JobsSwiftUIBaseConfigDemo.collapseOnDemoReturn，均NSUserDefaults／UserDefaults，缺值默认开。三个UIKit的开屏以当前宿主树呈现前抑制、真实finish移除后的下一主队列恢复，首页不可交互时仍隐藏并暂停；不缩小原全屏拖动范围。Swift左菜单改factory显式注入真实drawer owner，避免可选祖先查找静默无动作。HOME-04：两OC/SUI首页按Swift卡片圆角14／H10V8留白、组17/13与内行17/12、基准行56及多行标题测高对齐，保留目录稳定ID和交互。当前源码、构建与限定真实UI验证均已完成，范围见下表；完整矩阵继续单列待验。


OC首页折叠卡片视觉对齐盘点：现有14圆角、水平10／垂直8留白已与Swift一致，保留；组标题16／副标题12、内部条目15／11和50行高与Swift的17／13、17／12、56行高存在差异。按Swift参数统一，深色卡片#191B20、分隔使用同义separator，内部Demo动作、置顶、拖动及图标不变。限定本首页骨架cell，不修改Demo子页。当前状态：源码与调用方测高接线已完成，最终3包合并构建通过；新旧首页卡片截图均已采集，当前新旧两端字体／留白／圆角／分隔和副字层级均已实看。设置／折叠／目录实际交互由同批首页专项分列记录，不把截图扩写为所有设备通过。


| 资产 | 当前行为／存储 | 本轮验证与边界 |
| --- | --- | --- |
| HOME-01 返回收缩开关 | 设置的原生UISwitch／Toggle；缺值默认开，只在本首页实际推入具体Demo后返回时处理；关闭优先保留离开前展开和滚动，普通设置／世界页及最近列表返回不当作Demo。新键UserDefaults落盘；展开集合与浮钟位置仍内存 | 四端实际开关ON／OFF、普通设置返回、具体Demo返回、冷启动新键恢复通过；当前只简中浅色，不冒称所有历史设置都已重新冷启验证 |
| HOME-02 左上侧栏 | Swift由根工厂把实际JobsSideDrawerVC弱引用注入首页，点按不再只依赖可选祖先查找；两OC未改正常侧栏实现；SwiftUI本无侧栏，不新增 | 三UIKit实际按钮点击、首页平移及收回通过并留图；用户信息／最近／设置等其它侧栏目的页不借本次入口测试冒称全验 |
| HOME-03 开屏浮钟 | 当前开屏宿主树中逐个抑制首页时间控件；skip／倒计时实际finish移除后下一主队列恢复，首页未可交互仍隐藏并暂停；多Scene只作用于该owner，不以秒数硬延迟，不限制既有全屏拖动 | 三UIKit实际开屏倒计时画面中控件AX不存在、结束后真实恢复且可点击通过；SwiftUI无开屏。实际多Scene／重播／根切换组合未穷举，源码按同一宿主树门禁处理 |
| HOME-04 首页目录视觉 | 两OC/SUI参照Swift：圆角14、卡片左右10／上下8；组17/13、内行17/12、基准行56，动态字号／自然增高与明暗语义色；两OC标题支持多行，代理高度和点按命中阈值同步；稳定Demo ID、拖排／置顶／最近入口不变 | OC收缩页与SwiftUI展开页实际简中浅色实看；SUI副文字改显式Color.primary的72%以消除控件层级继承变浅，最后纯色包另跑1真实用例；完整语言／主题／设备矩阵待验 |

当前代码入口：[ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)、[JobsOCDemoListSettingsVC.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCDemoListSettingsVC/JobsOCDemoListSettingsVC.m>)、[AppDelegate+Func.m](<../JobsOCBaseConfigDemo/入口/AppDelegate/AppDelegate+Func/AppDelegate+Func.m>)。

新增开关实际保存位置已逐App只读核验：App沙盒`Library/Preferences/<bundleID>.plist`核验时对应新键为true，未读取／展示其它偏好；CLI证据在本机任务产物`native-home-settings/preferences-on-disk.json`。UI通过的是正常主应用，没有`--jobs-coverage-route`或新测试探针；仅语言／旧开屏／旧入口／旧浮钟显隐使用临时launch arguments，新增收缩键没有用启动参数覆盖，冷启动读取的是实际落盘值。已恢复测试前该新开关选择；测试没有清空用户排序或最近记录。 这些四App落盘与冷启证据采自原609设备；随后用户授权的其它任务清理了整个设备集，原设备及其沙盒已不存在，历史证据继续保留。Root按原授权重建的A3为全新沙盒，本轮三UIKit最终开屏短验未改新增收缩键，也未用旧数据冒称新设备已保存；四App在A3的当前值均不由旧证据推断。 A3首次启动的Swift及两OC都在系统通知授权框选择了“不允许”（Runner记录Swift8.45秒、新OC6.62秒、旧OC3.71秒）；该测试选择仅属于新设备的通知许可，不能称所有偏好未变。未为恢复未询问状态而卸载或重置App。两OC短验后已恢复现装最终Flutter首页并截图确认，设备明确交还Root。

本工程bundle为`com.JobsOCBaseConfigDemo`，新增键`com.BSports.JobsOCDemoListCollapseOnDemoReturn`。首页完整链38.813秒／1test／0失败；开屏8.485秒／1test／0失败；最终3普通arm64构建通过。

失败历史保留：外部Runner首轮误选离屏侧栏同名“设置”，改已有稳定菜单panel／cellID后真实补轮通过；早期Swift开屏夹具查询不存在控件的isHittable会自动等待，恰好跨过5秒开屏结束，已改为skip存在同帧检查clock.exists。末轮五用例批次共5项／0失败（105.043秒）。最后SUI颜色新增短case首Runner编译错误导致一次0tests，明确排除；修正坐标类型、确认非零后11.001秒通过。生产未因夹具修改而放宽门禁或修改开屏时长。

## 六、<span id="mixed-script-source-20261117">中英混排核心与源码状态</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

当前[随仓源码](<../JobsOCBaseConfigDemo/业务逻辑/功能模块/Demo@RustOCR/SDK/JobsRustOCR/Source/JobsOCR>)已同步本机验收通过的中英混排路由，包含 `pipeline.rs`、`runtime.rs`、`lib.rs`、`routing.rs`、独立 E2E 测试和 `MixedScript` 夹具。核心常规测试 30 项、显式 E2E 1 项覆盖 8 张真实夹具（其中 4 张精确逐行控制）通过；范围与证据见[共享核心回归记录](<../../../JobsProds/JobsOCR/.项目相关报告/混排回归/README.md>)。

本状态确认核心本机回归及随仓源码一致；本宿主尚未使用此次新核心重编、运行，原有 35 行样本／界面／Workflow 记录仍限原批次。使用新核心前先运行[SDK 本地构建入口](<../JobsOCBaseConfigDemo/业务逻辑/功能模块/Demo@RustOCR/SDK/JobsRustOCR/Scripts/BuildRustOCR.command>)，源码输入哈希变化会使旧库缓存失效；保留本地构建方式，不分发自建 `.a`。显式 E2E 需指定本机 ORT 与随 SDK 的模型目录。



## <span id="app-jump-20261123">应用间跳转与功能实验室图标</span>

核对日期 2026-11-23。

| 资产 | 入口与默认行为 | 生命周期与验证 |
| --- | --- | --- |
| 应用间跳转 | 功能实验室 → 应用间跳转，列出 Swift、SwiftUI 和 Flutter。点击时交给 iOS 打开，失败后提示安装目标。 [Demo 源码](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@系统能力与多媒体/Demo@应用间跳转/JobsOCAppSwitchDemoVC/JobsOCAppSwitchDemoVC.m>) | 页面默认显示全部三个目标。跳转不新增持久化设置，回到原 App 后可继续操作。主工程现有同步目录纳入编译，模拟器构建通过，已实测唤起 Swift、SwiftUI、Flutter 并返回。 |
| 被其它 App 唤起 | OC 新旧共用 `jobsocdemo://launch`，由系统唤起对应已安装版本。 [Info.plist](../JobsOCBaseConfigDemo/Info.plist) | 同一设备若装有两个版本，由 iOS 选择处理 App。 |
| 首页 App 图标 | 功能实验室标题前显示本工程当前启用的 App 图标。 [首页布局](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) | 随首页导航标题显示，无独立持久化。已查看模拟器首页并确认图标正确显示。 |

## <span id="native-demo-fixes-20261124">2026-11-24 原生 Demo 修复与数据库目录</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 入口 | 源码行为与状态 | 源码 |
| --- | --- | --- |
| 公共导航 | Demo 右上菜单按本地化标题测宽，贴齐触发按钮右下方，超出安全区高度时可滚动。白天／黑夜／跟随系统沿用全局持久化和即时刷新。设置页从正文切换。 | [UIViewController+BaseNavigationBar.m](<../Libs/JobsOCBaseCustomizeUIKitCore/UIViewController/UIViewController+Category/UIViewController+3rd/UIViewController+BaseNavigationBar/UIViewController+BaseNavigationBar.m>) |
| 首页搜索与抽屉 | 搜索空态有图标。抽屉打开后顶部显示 App 图标和 Documents 创建时间，按设备时区格式化为 `yyyy.MM.dd HH:mm:ss`，菜单图标统一使用系统蓝。Documents 创建时间可随恢复和迁移变化。抽屉原手势及持久设置继续生效。 | [JobsOCSearcherView.m](<../Libs/OCBaseConfig/JobsMixFunc/JobsOCSearcher/JobsOCSearcherView/JobsOCSearcherView.m>) · [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) |
| 功能实验室首页 | 标题前显示蓝色锥形瓶。右上紧凑菜单的搜索、展开／收缩、设置均为左图标、右侧单行文字，展开／收缩图标跟随当前状态。侧滑顶部继续显示 App 图标。 | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) |
| Excel 演示 | 冻结区域和滚动区域始终相邻，启用冻结后关闭非冻结区的边界回弹。首张示例可同时冻结表头、首条数据行和首列，在限定高度内纵向查看后续行。未指定冻结行的调用继续沿用已有布局。iPhone 13 已实测纵拖时下一行发生位移，表头及冻结行固定并保持相邻。OC 甘特表按日历的日计算列位置与本地化星期，表头复用已接入的按钮。Excel 目录的三个旧示例沿用各自数据，适配旧数据源并关闭边缘回弹。iPhone 13 已实测逐项进入及深色模式的文字对比。[ZMJGanttListVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@Excel/Excel-SpreadsheetView/ViewController/ZMJGanttListVC/ZMJGanttListVC.m>) | [JobsOCExcelView.m](<../Libs/OCBaseConfig/JobsMixFunc/JobsOCExcel/Core/JobsOCExcelView/JobsOCExcelView.m>) |
| JobsOCExcel 示例 | 页面与导航、单元格、横纵表头、冻结区、网格线和滚动指示器读取 App 有效主题并即时刷新。切换外观保留表格滚动位置，样例数据由页面持有。 | [JobsOCExcelDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据、网络与文本/Demo@JobsOCExcel/JobsOCExcelDemoVC/JobsOCExcelDemoVC.m>) |
| 雪花算法示例 | 点「生成 ID」后，结果使用 Jobs Tips 显示 1.5 秒。成功的 ID 保留在本页预览区，离页后释放。 | [JobsSwiftParitySnowflakeDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@双端功能对齐/JobsSwiftParitySnowflakeDemoVC/JobsSwiftParitySnowflakeDemoVC.m>) |
| 用户与设备信息 | 点侧滑菜单「用户信息」进入。主题刷新和表格页脚配置会先检查可选控件是否就绪。分隔线跟随 App 生效主题，复制后显示 1.5 秒提示。账户记录、设备信息与联网采集沿用已有生命周期。 导航栏下增加 12 pt 顶部间距。「本次采集设备」结果行清空披露附件，受限字段不显示行选中效果。iPhone 13 模拟器已从实际侧栏入口核对首组间距和采集结果的空态行。 | [JobsUserInfoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@补充资料与示例/Demo@JobsDeviceDescription/JobsUserInfoVC/JobsUserInfoVC.m>) |
| 图片与字符串 | 页面导航主标题为「图片 <==> 字符串」，副标题为「加盐」。系统导航标题使用同一主标题。iOS 27.2 模拟器从首页搜索并进入后已核对两行。六项编码列表行高至少 72 点。详情两按钮均使用功能副标题，选图走系统照片选择器，显示有限长度的预览并保留完整编码供解码。本页状态随页面生命周期释放。 | [PicToStrStoreVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据、网络与文本/Demo@图片字符串化（加盐）存取/ViewController/PicToStrStoreVC/PicToStrStoreVC.m>) · [PicToStrStoreSubVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据、网络与文本/Demo@图片字符串化（加盐）存取/ViewController/PicToStrStoreSubC/PicToStrStoreSubVC/PicToStrStoreSubVC.m>) |
| 数据库目录 | 功能实验室 → 数据库分组展开后，FMDB示例、Realm示例、Core Data示例各自直达。搜索、置顶及最近使用沿用各 Demo 的类标识。Core Data 操作区使用明确的左右安全区锚点，继续读写原模型、SQLite 文件和既有记录。 SQLite、MySQL、WCDB 的存储说明移入同页只读、可选择和滚动的 UITextView。iPhone 13 模拟器已核对说明内容与新增弹窗入口。 首页 Core Data 行沿用原图标，按 22 pt 渲染以适配数据库分组的行图标。 iPhone 13 模拟器已比对展开后三个图标的截图尺寸。 | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) · [CoreDataVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/Core Data/ViewController/CoreDataVC/CoreDataVC.m>) |
| 手势解锁 | 从功能实验室进入，设置／重置与验证保留原分段控件。滑块和文字随生效主题即时刷新，浅色与深色都清楚区分选中态。手势与验证数据沿用原存储。 iPhone 13 模拟器已验两个分段和亮暗往返切换的色彩对比及选中状态。 | [JobsSettingGestureVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@设置手势密码/JobsSettingGestureVC/JobsSettingGestureVC.m>) |
| Realm 示例 | 两个输入框的底色、文字、占位及边界跟随 App 主题，查询与年龄框右边缘对齐，四个操作按钮等宽。Realm 存储、查询和离页行为沿用原实现。 | [Realm_VC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/Realm/ViewController/Realm_VC/Realm_VC.m>) |
| 首页区组编号 | 蓝色圆环内显示蓝色阿拉伯数字，按当前可见区组计算。置顶组存在时排在首位，搜索独立从 1 开始。拖动完成后刷新，持久排序继续使用原组标识。 数量保持单行并紧跟组标题。标题和状态副标题可随卡片可用宽度及系统字号换行，由卡片内的约束计算完整行高，并保留副标题与组头底边的间距。 iPhone 13 模拟器已验实际卡片边界、第 1、4、6、11 组的常规与最大辅助字号、明暗主题及第 4 组展开收起。已验拖动后的实时编号。 | [JobsOCRootFoldTableCell.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRootFoldTableCell/JobsOCRootFoldTableCell.m>) · [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) |
| 字符串压缩与解压 | 两个可横滑标签分别承载可纵向滚动的操作页，每页包含输入、输出和开始按钮。使用带 `JobsZlib1:` 标记的 DEFLATE 与 Base64，仍可读取旧归档。页面离开后释放临时输入输出。跨语言互解、旧格式和无效输入验证通过。 | [CompressStrVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@字符串解压缩/ViewController/CompressStrVC.m>) |
| YTKNetwork | 九种 HTTP 方法各有独立页面和请求构造方法。接力把实际回显或状态传给下一步，并发启动两项独立请求，显示分段结果。请求期间复用 Jobs 等待指示器，离页取消。 CONNECT 使用本次请求专属的回环监听端口，实际建立到 httpbin.org:443 的隧道。隧道内用系统 TLS 校验并访问公共回显，分别展示 CONNECT 和 HTTPS 响应状态。请求完成、超时或离页时关闭监听和连接。 | [JobsYTKDemoService.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@探究猿题库网络框架（YTKNetwork）/Api/JobsYTKDemoService/JobsYTKDemoService.m>) · [YTKNetworkStudyVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@探究猿题库网络框架（YTKNetwork）/YTKNetworkDemo/YTKNetworkStudyVC/YTKNetworkStudyVC.m>) |
| 设备安全入口 | 首页入口盾牌沿用原资源，按 22 pt 渲染。设备检测、证据及访问策略沿用原 Demo。 | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) |
| 仪表盘 | 进入显示读数，刷新后由同一进度逐帧驱动指针、弧线和百分比。连续刷新接续当前显示值，减弱动态效果时直接显示目标。页面底部无持久状态栏。 | [JobsSwiftParityDashboardDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@双端功能对齐/JobsSwiftParityDashboardDemoVC/JobsSwiftParityDashboardDemoVC.m>) |
| 轻量提示与系统确认 | 轻量提示仍按原时长消失。确认页保留确定、取消和系统关闭，两页移除底部状态栏。 | [JobsSwiftParityToastDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@双端功能对齐/JobsSwiftParityToastDemoVC/JobsSwiftParityToastDemoVC.m>) · [JobsSwiftParityAlertDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@双端功能对齐/JobsSwiftParityAlertDemoVC/JobsSwiftParityAlertDemoVC.m>) |
| 键盘遮挡与手写板 | 密码、代码输入框的占位随 App 主题变化。手写板画纸、边框和已有笔迹随主题更新，笔迹保存位置、归一化坐标和离页确认沿用原实现。 | [JobsOCKeyboardMgrDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@JobsOCKeyboardMgr/JobsOCKeyboardMgrDemoVC/JobsOCKeyboardMgrDemoVC.m>) · [JobsHandwritingCanvasView.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@手写板/JobsHandwritingCanvasView/JobsHandwritingCanvasView.m>) · [JobsHandwritingDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@手写板/JobsHandwritingDemoVC/JobsHandwritingDemoVC.m>) |
| 骨架屏加载 | 进入自动加载，重载取消上一次待执行回调。页面释放时取消待执行回调，延迟回调只更新仍存在的控制器。 | [JobsOCSkeletonViewDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@JobsOCSkeletonView/JobsOCSkeletonViewDemoVC/JobsOCSkeletonViewDemoVC.m>) |
| 长按点赞冒泡 | 短按切换点赞，长按开始冒泡。松手、取消、离页及对象释放统一清理，停止允许在动画尚未启动或已停止时调用。 | [UIView+JobsFuseAnimation.m](<../Libs/OCBaseConfig/JobsMixFunc/JobsFuseAnimation/UIView+JobsFuseAnimation/UIView+JobsFuseAnimation.m>) |
| Rust OCR | 开始识别后才启用取消，闲置、完成和取消后置灰。沿用本机识别、原取消及离页清理路径。 | [JobsRustOCRDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@RustOCR/JobsRustOCRDemoVC/JobsRustOCRDemoVC.m>) |
| WebSocket 双向通信 | 功能实验室 → 数据、网络与文本 → WebSocket 双向通信。连接地址固定为只读的 `ws://192.168.1.15:8765`，消息默认 `Hello WebSocket`。按钮、正文、日志及联调说明跟随 App 的白天／黑夜／跟随系统主题。空闲、已断开或失败时可连接，连接中、已连接或自动重连时可断开。SocketRocket 握手成功后，客户端通过 `webSocketDidOpen:` 进入已连接状态，输入非空白文字即可发送。消息正文和日志仅保留在当前页面，离页时取消连接及重连。页面「联调说明」提供 Mac 启动、授权、双向收发和排查步骤。局域网授权由 iOS 管理，Mac 启动方式见 [本仓 README](../README.md#oc-websocket-lan-chat)。 | [JobsWebSocketDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据、网络与文本/Demo@WebSocket/JobsWebSocketDemoVC/JobsWebSocketDemoVC.m>) · [JobsOCWebSocketClient.m](../Libs/OCBaseConfig/JobsMixFunc/JobsOCWebSocket/JobsOCWebSocketClient/JobsOCWebSocketClient.m) · [Info.plist](../JobsOCBaseConfigDemo/Info.plist) |
| WebSocket 终端工具 | 本工程可独立启动。启动器体检 Dart，缺失时经确认安装官方独立 SDK。前台监听，默认使用 `8765`。macOS 上，新实例接管同一端口上归属可核实的本工具旧实例，其他占用会报告冲突。关闭运行终端或按 `Ctrl+C` 结束服务。消息只用于当前会话。 | [本工程联调工具](../Scripts/tools/【MacOS】websocket_chat.command/README.md) |

首页与 Demo 回归已在 iOS 27.2 arm64 模拟器实点。最终包核对首页「搜索 Demo」单行、三个图标、锥形瓶和蓝色圈号，展开数据库后三行直达，第三行能打开 Core Data 并从紧凑菜单切换主题。侧滑用户信息在本轮构建可打开，所报原崩溃未复现。Realm 实测白天和黑夜输入框、四键等宽及查询右边对齐。JobsOCExcel 实测切换明暗前后单元格外观更新。雪花按钮实点生成 ID 并留在页内预览，提示消失时长沿用 Jobs Tips 实现。Core Data 存储的实际 SQLite 集成断言 27 项通过。

WebSocket 前一版通过 arm64 iOS Clang 类型检查与宿主 Info.plist 格式检查，Mac 启动器已与独立 WebSocket 客户端验证双向收发、断开和退出。控制器与 WebSocket 客户端均集成于主工程。2026-11-25 已在本工程的模拟器构建产物中核对固定地址和实际连接成功回调。独立模拟器安装时未能创建 App 容器，实屏主题切换和 iPhone 与 Mac 双向收发待复验。

同源终端工具的 macOS 验证覆盖复制改名后启动、复用现有 Dart 和 Wi‑Fi IPv4 中文双向收发。本轮实测已核实旧实例接管原端口、并发启动只保留一个监听、体检与取消保留旧实例、同名无关监听保留，以及关闭伪终端、信号和父进程异常退出时向活跃客户端发送关闭帧并释放端口。

数据库说明区分 SQLite 单写事务与 WAL 下读写并行、InnoDB 按索引记录加锁、WCDB 连接池中的复用和读写并行。[SQLite 隔离](https://sqlite.org/isolation.html) · [InnoDB 锁](https://dev.mysql.com/doc/refman/8.4/en/innodb-locking.html) · [WCDB](https://github.com/Tencent/wcdb)

旧 OC 在 iOS 27.2 模拟器实测甘特表日期和任务显示、冻结列横拖及数据库列表三项入口。Core Data 生产存储断言 27 项通过。首次实点图片详情定位了安全区连接错误，本轮已修复该约束。 iPhone 13／iOS 27.2 模拟器从猿题库列表进入 CONNECT，接力的两步和并发的两项都实际取得 CONNECT 200、HTTPS 200 和期望回显。[httpbin](https://httpbin.org/)

重启后旧 OC 最终 arm64 模拟器构建通过。冷启动复测确认 YTK 配置方法恢复后可正常启动。真实页面已验证 GET 两步接力和并发、系统照片选择后编码并解码还原，以及拖动落定后可见分组的序号与当前顺序逐项一致。 字符串 Demo 实测使用原始文本执行压缩、横滑切到解压页并还原同一文本。

## <span id="six-demo-interactions-20261124">Core Text、ARKit 与四项交互 Demo</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 首页 Demo 入口 | 当前行为、默认值与生命周期 | 源码 |
| --- | --- | --- |
| Core Text 排版实验 | 初始展示段落，窄栏和基线辅助线默认关闭。切换段落或行内图片，实时重排并切换 CTFrame、CTLine、CTRun 和 CTRunDelegate 的说明。选项随页面实例重置。 | [CoreTextLearningVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@CoreTextLearning/ViewController/CoreTextLearningVC.m>) |
| ARKit 空间实验室 | 首次为未启动状态，按会话与模型状态启用操作。按钮及状态面板在白天和黑夜下为常态、选中、禁用分别着色，主题切换即时生效。 | [JobsARKitDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@ARKit/JobsARKitDemoVC/JobsARKitDemoVC.m>) |
| 微应用 / Native-JS Bridge | App 加载内置业务包，页内自述包含运行步骤、接入文件和 `jobsMicro` 的 `id/command/payload` 与 `jobsReceive` 回包。可试读宿主信息、提交草稿、权限拒绝和错误参数，成功草稿写进宿主固定沙箱。 | [JobsMicroAppDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@MicroAppLearning/JobsMicroAppDemoVC/JobsMicroAppDemoVC.m>) |
| 多账户 / 会话隔离 | 默认 A，点读显示操作次数和当前值。+1／−1 仅修改当前账户。原生计数缺省为 0 并按账户持久化，Web Cookie 按账户临时隔离，重新打开页面时创建新会话。 | [JobsMicroSessionDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@MicroAppLearning/JobsMicroSessionDemoVC/JobsMicroSessionDemoVC.m>) |
| 朋友圈图文与预览 | 首条顶部间距减半，缩小赞与评论控件，回复继承背景，示例作者使用本地头像。评论面板从底部弹出，无导航标题和返回按钮，点遮罩关闭。互动属于当前演示数据。 | [JobsSwiftParityMomentsPreviewDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@双端功能对齐/JobsSwiftParityMomentsPreviewDemoVC/JobsSwiftParityMomentsPreviewDemoVC.m>) |
| 编辑个人资料 | 前两处间距减半。头像直接进入系统相册，确认后将方向校正的图片保存在当前安装的 Application Support。生日通过 BRPickerView 年月日滚轮确认并保存，取消保留已有值。 | [JobsSwiftParityEditProfileDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@双端功能对齐/JobsSwiftParityEditProfileDemoVC/JobsSwiftParityEditProfileDemoVC.m>) |

两套 OC 的公共右上角按钮随生效主题更新各控件状态的图标。同一模拟器已在 ARKit 和 Core Text 页面观察白天与黑夜的图标。 [公共导航源码](<../Libs/JobsOCBaseCustomizeUIKitCore/UIViewController/UIViewController+Category/UIViewController+3rd/UIViewController+BaseNavigationBar/UIViewController+BaseNavigationBar.m>)

本工程 Debug arm64 模拟器 App 构建通过。iOS 27.2 模拟器已实点 Core Text 示例、窄栏和基线，切换 ARKit 明暗并保留所选模型，验证 Bridge 自述及宿主响应、A/B 加减与连续读取、朋友圈蒙板连续两次开关，以及头像和生日修改后的重启读回。 ARKit 真机摄像头和空间追踪待验。Bridge 和多账户本次新增文案含简体中文、繁体中文和英文，其余语言沿用简体中文回退。

## <span id="native-jx-navigation-20261125">2026-11-25 下拉列表、JX 与导航 Demo</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 入口 | 行为、默认与生命周期 | 验证 | 源码 |
| --- | --- | --- | --- |
| 下拉列表 | 短列表弹层按实际行高包裹全部三项，上拉和下拉都关闭内部滚动。选择时关闭弹层，方向和选项仅属于当前实例。 | iPhone 13 已验三项都可点选、上拉和下拉等高、拖动后位置不变。 | [JobsDropDownListVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@JobsDropDownList/JobsDropDownListVC/JobsDropDownListVC.m>) |
| JX 自定义与筛选 | 自定义和筛选打开各自的弹层。通用集合视图封装用相同 kind 和复用标识注册、取用表头和表尾。面板开关和当前输入属于本页。 | iPhone 13 已验两个面板都能打开，自定义取消后可再开启筛选。 | [JXCategoryPopupVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@JXCategoryView/Demo@JXCategoryPopup/JXCategoryPopupVC/JXCategoryPopupVC.m>) |
| 站内信 | 点选消息行将该条消息的标题和正文传给详情页。详情导航栏显示消息标题。列表和详情沿用原有数据与导航生命周期。 | iPhone 13 已验详情导航标题与选中消息一致。 | [JobsMsgDetailVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@UITableViewCellEditorVC/ViewController/消息详情页/JobsMsgDetailVC/JobsMsgDetailVC.m>) |
| JX 可伸缩头部 | 沿用统一返回、标题及主题菜单。下拉拉伸头部，松手回弹，分类切换与吸顶沿用 JX。默认选中 Lv 1，选择与进度属于当前页。 | iPhone 13 已验标题、下拉后回弹、白天／黑夜主题切换及返回。 | [JXCategoryViewWithHeaderViewVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@JXCategoryView/Demo@JXCategoryView下拉headerView变大/ViewController/JXCategoryViewWithHeaderViewVC/JXCategoryViewWithHeaderViewVC.m>) |
| 自定义表格单元格 | 内容宽度跟随安全区，六行不少于 60 pt。可复制数据用独立按钮，长文本可换行，无披露箭头。复制写入系统剪贴板并显示短提示，样例数据仅属于当前页。 | iPhone 13 已验全宽、六行高度、复制按钮的紧凑宽度与触控区、避免重叠及复制提示。 | [CustomTableViewCellVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@自定义UITableViewCell内置控件距离并添加复制按钮/ViewController/CustomTableViewCellVC/CustomTableViewCellVC.m>) |
| Masonry 导航标题 | 完整的本地化标题使用共用 GK 导航扩展展示。单行宽度不足时连续滚动，标题可容纳时静止。导航视图持有动画状态，系统减弱动态效果继续生效。 | iPhone 13 已用较长的英文标题验全名、单行高度和滚动相位的截图变化。 | [MasonryVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@Masonry的应用与实践/MasonryVC/MasonryVC.m>) · [UIViewController+GKCustomNavigationBar.m](<../Libs/JobsOCBaseCustomize3rdCore/GKCustomNavigationBar/UIViewController+GKCustomNavigationBar/UIViewController+GKCustomNavigationBar.m>) |
| JX 首页目录 | 首页独立 JXCategoryView 组。三行分别打开垂直分类、分类弹框和分类伸缩头部。组编号随可见顺序更新，折叠和排序沿用首页持久化。 | iPhone 13 已从首页展开独立组，逐一点入三个真实 Demo。 | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) |

## <span id="ios-search-drawer-20261126">2026-11-26 搜索历史与首页抽屉</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

2026-12-04 首页搜索区的「取消」增加圆角底色，沿用当前语言和明暗主题。首页、置顶及搜索结果复用 Demo 行。每行固定使用一个 22 pt 方形图标列，标题开头的完整彩色 Emoji 优先显示在该列，纯文字行使用功能图标。时钟仍在图标列播放。主、副标题独立绘制，跑马灯仅作用于文字区。图标随 Cell 配置与复用，无独立持久化设置。标题和检索数据继续保存在原目录模型中。[首页 Cell](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRootFoldTableCell/JobsOCRootFoldTableCell.m>)

首页、置顶及搜索结果中的进度条、系统进度条和自定义进度条入口各使用一个固定的功能图标。主标题行在文字前预留充电动效的位置，三格依次点亮并循环，文字仍可在剩余宽度按设置滚动。沿用 0.45 秒节奏，在分组可见并展开时更新，在折叠、离屏和后台暂停，启用减弱动态效果时显示静态满格。动效随当前行初始化及复用，无独立持久化。[进度入口 Cell](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRootFoldTableCell/JobsOCRootProgressDemoItemCell/JobsOCRootProgressDemoItemCell.m>)

2026-12-04 在 iOS 27.2 模拟器通过进度入口宿主测试，覆盖三个入口的不同固定图标、三格完整布局及 1 → 2 → 3 → 1 帧序列。普通行的图标对齐和文字滚动回归通过。[宿主测试](../JobsOCBaseConfigDemoTests/JobsOCBaseConfigDemoTests.m)

2026-12-04 在 iOS 27.2 模拟器执行首页行宿主测试，核对彩色 Emoji 和语义图标的横向中心、文字起点与 22 pt 图标画布。以实际 Core Text 图层位移确认标题在滚动，并校验同一图标的图片及位置保持固定。[宿主测试](../JobsOCBaseConfigDemoTests/JobsOCBaseConfigDemoTests.m)

| 条目 | 行为、默认与持久化 | 验证 | 源码 |
| --- | --- | --- | --- |
| SEARCH-1126 搜索历史单项删除 | 历史行尾显示红色垃圾桶图标，读屏使用本地化删除名称。点垃圾桶删除一条，点关键词提交搜索。右上清空打开确认，左「清空」删除历史，右「取消」保留。空历史显示原有占位，首页沿用 `com.BSports.JobsOCDemoSearchHistoryUserDefaultsKey` 存储。 | Debug arm64 整包通过。iPhone 17e／iOS 27.2 实测删除单条、左右按钮顺序、取消保留与确认清空。 | [JobsOCSearcherRecordCell.m](<../Libs/OCBaseConfig/JobsMixFunc/JobsOCSearcher/JobsOCSearcherRecordCell/JobsOCSearcherRecordCell.m>) · [JobsOCSearcherView.m](<../Libs/OCBaseConfig/JobsMixFunc/JobsOCSearcher/JobsOCSearcherView/JobsOCSearcherView.m>) |
| DRAWER-1126 首页抽屉开启范围 | 仅在功能实验室首页可见且可交互时允许边缘滑动打开。进入子页、弹出模态页、独占搜索或切到其他 Tab 时停用抽屉的开启手势。子页沿用该页可用的导航返回手势，已打开的抽屉可通过遮罩或反向拖动关闭。 `JobsOCDemoSideDrawerFixed` 保存内容固定偏好，缺省使用内容跟随。抽屉显隐属于当前首页实例。 | 使用 iPhone 13／iOS 27.2 通过首页首启左缘开抽屉、蒙层关闭、真实 Demo 左缘返回以及返回后再开。 | [ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) · [JobsSideDrawer.m](<../Libs/OCBaseConfig/JobsMixFunc/JobsSideDrawer/JobsSideDrawer.m>) |
| 抽屉崩溃日志 | 从应用沙盒读取 NSException 和导入的致命信号，逆序显示。点一条打开独立详情并可复制。共用进阶列表的多选及左滑删除，关闭长按菜单。确认只删除选中记录，保留其他记录、生命周期与内存采样。日志尾部并发追加会保留，日志已轮换时刷新后重试。空列表仅显示「暂无数据」，可从导航刷新。 | Debug arm64 整包通过。iPhone 17e／iOS 27.2 已验证实际抽屉入口、NSException 与信号分行显示、单条详情、长按关闭，以及选中删除后重启仍保留其他条目。无记录时实测仅有一处「暂无数据」。 | [崩溃记录](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@补充资料与示例/Demo@读取真机崩溃日志/JobsOCCrashLogVC/JobsOCCrashLogVC.m>) |
| 全局空数据按钮 | 表格和集合视图的默认空态主文字使用跟随主题的语义前景色。OC 默认按钮没有副标题。由页面配置的文字和颜色沿用页面设置。 | 源码已同步两套工程。 | [表格空态](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@JobsEmptyDataView/UITableView+EmptyData/UITableView+EmptyData.m>)、[集合空态](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@JobsEmptyDataView/UICollectionView+EmptyData/UICollectionView+EmptyData.m>) |

首页联动切换子页面沿用一个入口及左侧菜单、右侧内容和三种宽度模式。已改用按有效主题匹配的选中颜色，活动卡片和回调文字支持多行，右侧内容可纵向滚动。布局与内容为页面状态。两个 iOS 模拟器构建通过，独立模拟器启动受系统通知授权提示遮挡，页面点击待验。 [联动 Demo](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@基础功能与导航容器/Demo@JobsLinkageMenuView/JobsLinkageMenuViewDemoVC/JobsLinkageMenuViewDemoVC.m>)

同批仪表盘、约束动画、环境监听、PDF、外链、长按菜单及计时 Demo 见 [四端逐项复核](<../../.项目相关报告/原生 iOS Demo 需求复核.md#native-demo-interaction-20261126>)。

## <span id="database-home-20261126">2026-11-26 首页数据库分组与 WCDB</span>

| 条目 | 当前入口、行为与状态 | 验证 | 源码 |
| --- | --- | --- | --- |
| 数据库分组 | 首页展开「数据库」直达六个示例。原生组为 [**Core Data**](https://developer.apple.com/documentation/coredata) 和 [**JobsMobileDB**](#jobs-mobile-db)，第三方组依次为 [**FMDB**](https://github.com/ccgus/fmdb)、[**Realm**](https://github.com/realm/realm-swift)、[**WCDB**](https://github.com/Tencent/wcdb)、[**ObjectBox**](https://objectbox.io/)。搜索、置顶和最近使用沿用各页面的类标识。 | 2026-12-15 按首页注册与分组代码核对。[**iOS**](https://developer.apple.com/ios/) 27.2 模拟器此前已核对原四项顺序和 [**WCDB**](https://github.com/Tencent/wcdb) 入口。另见[离线消息实测](#jobs-mobile-db)与[对象数据库实测](#objectbox-demo-20261127)。 | [首页注册](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) · [组内列表](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRootFoldTableCell/JobsOCRootFoldTableCell.m>) |
| WCDB | 导航主标题 WCDB，简体中文副标题「腾讯微信二开：SQLite+SQLCipher」。点击数据库路径复制完整路径，并显示当前语言的复制成功提示。上排左侧「插入一行」与右侧「查询最近20条数据」等宽，下排「清空数据库」左右对齐上排外边缘。按钮和无边框打印台的背景、文字跟随 App 主题，操作状态和记录文案按当前语言显示。打开先显示等待操作。首次操作建表，插入成功立即展示该行数据库 ID、时间和文本。沙盒数据库 `Documents/demo_wcdb.sqlite` 独立持久化。 | Debug arm64 构建通过。iOS 27.2 模拟器实测中英文文案、按钮对齐、插入即回显及查询读回。白天和黑夜均有运行截图。点击路径后实际出现提示，剪贴板逐字比对为当前数据库完整路径。12 个语言资源通过 `plutil`。真机待验。 | [页面](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/WCDB/ViewController/JobsWCDBDemoVC/JobsWCDBDemoVC.m>) · [WCDB 存储](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/WCDB/JobsWCDBDemoStore/JobsWCDBDemoStore.mm>) · [Podfile.deps](../Podfile.deps) |
| FMDB／Realm | 沿用各自的演示方式、查询、记录和存储。列表底色与分隔线跟随主题。FMDB 从动态框架使用系统 SQLite，WCDB 使用随附 SQLCipher。 | 数据库依赖及主题绑定已静态核对。 | [FMDB](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/FMDB/ViewController/FMDB_VC/FMDB_VC.m>) · [Realm](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/Realm/ViewController/Realm_VC/Realm_VC.m>) |

## <span id="objectbox-demo-20261127">2026-11-27 ObjectBox 数据库 Demo</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 资产 | 实现 |
| --- | --- |
| 入口 | 功能实验室 → 数据库 → 第三方数据库，在 WCDB 下方点按 ObjectBox。搜索、置顶与最近使用沿用 `JobsObjectBoxDemoVC`。见[首页注册](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)。 |
| 操作与默认值 | 新库默认为空，表单姓名与年龄初始留空。打开页面读取记录，可新增、查询、编辑和删除姓名、年龄，并即时刷新。选择记录时回填表单，重置只清空表单。界面沿用 App 当前主题和语言。见[页面](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/ObjectBox/ViewController/JobsObjectBoxDemoVC/JobsObjectBoxDemoVC.m>)。 |
| 持久化与生命周期 | 首次访问建立独立的 `Application Support/objectbox-demo`，App 进程内复用 ObjectBox Store。页面重进重新查询，SDK 写入提交后可在下次启动读回。见[Swift 存储](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/ObjectBox/Store/JobsObjectBoxDemoStore/JobsObjectBoxDemoStore.swift>)。 |
| 装配差异 | 旧工程由 App target 直接编译 Swift 桥接、实体和生成绑定，由 Xcode 解析官方 Swift Package 5.3.0。实体 ID 由[模型 JSON](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/ObjectBox/Generated/model-ObjectBoxDemo.json>)保留。 |
| 验证 | Xcode 27.2 的 arm64 Debug 模拟器构建通过。产物经 `otool` 确认链接并嵌入 ObjectBox framework。模型 JSON 不属于数据库运行资源，由现行文档打包流程随盘点链接收录。12 个语言资源通过语法检查，生成器复用原模型后两个文件均可逐字节复现。iPhone 13（iOS 27.2）模拟器 XCTest 从真实首页分组进入，验证新增、查询、选择编辑、同 ID 更新、冷启动读回、删除及再次冷启动仍无该记录。1 项通过，0 失败。真机与所有语言和主题的交互遍历待核。 |

## <span id="demo-menu-theme-20261126">2026-11-26 Demo 首页菜单</span>

首页右上角菜单继续锚定实际触发按钮。搜索、全部展开或收缩、设置分别显示前置图标。圆角裁切覆盖行背景，按压末行时反馈与卡片底边对齐。菜单缺省关闭，显隐状态随页面销毁，动作沿用原有路径。

iOS 27.2 模拟器构建通过。白天和黑夜均确认三个菜单入口可点按，并实点展开／收缩及设置。相邻行无间隙，顶部与实际按钮间隔 4 pt，截图确认行首图标。[ViewController@1.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)

## <span id="avatar-history-build-20261127">头像伸缩与历史轮播</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

新版把当前头像和历史项分开。展开区四角无圆角，支持含动画帧的图像和本地静音视频。上滑收起交回当时可见的历史条目，程序收起只复原布局。最新签名 `Debug-iphoneos` arm64 工作区已通过，实际主工程包含头像源码与无音轨 MP4。

| 入口 | 行为、默认与生命周期 | 构建及验证 | 源码 |
| --- | --- | --- | --- |
| 功能实验室搜索「头像伸缩」 | 默认展示当前头像。下拉放大，松手达到阈值后展开，支持横滑、定时轮播、长按指定头像后确认删除。示例头像只在本页保留，离页暂停计时。 | iOS 27.2 模拟器已通过手势回归。Xcode 27.2 `Debug-iphoneos` arm64 完整构建与 App／Widget 开发签名通过。仅验收编译时显式跳过 IPA 导出，原归档 SHA-256 不变。 | [JobsOCAvatarHistoryDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@头像伸缩与历史/JobsOCAvatarHistoryDemoVC/JobsOCAvatarHistoryDemoVC.m>) · [需求与验证](./头像伸缩与历史轮播需求.md#verification) |

## <span id="voice-playback-demo-20261127">语音消息与倍速播放</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

功能实验室可搜索「语音消息与倍速播放」。语音条显示合成语音的实际波形。点按打开导航下方的播放条，支持暂停、继续、关闭与 1／2／3／5 倍。长按提供回复、删除和置顶。初始速度 1 倍，示例菜单状态只在本页，离页、进后台与中断关闭播放。组件采用主工程直接集成，已验证完整签名工作区构建，以及安装后的模拟器播放、暂停、继续、倍速、关闭和长按菜单。实现入口与运行证据见[语音消息与倍速播放](./语音消息与倍速播放需求.md)。

## <span id="oc-demo-regression-20261127">2026-11-27 开屏与 Demo 回归</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

| 入口 | 当前源码行为 | 默认值、持久化和生命周期 | 源码 |
| --- | --- | --- | --- |
| 开屏与功能实验室 | 实际导航首页或 TabBar 先作为当前 Scene 的根控制器；同一 Scene 的独立窗口全屏盖住导航与底栏，手动跳过和倒计时结束均移除覆盖窗口，首页根控制器保持原实例。 | 默认开屏开启、本地图片、8 秒。沿用开屏启用、下次启动媒体类型与 TabBar 入口偏好，Scene 恢复和门禁走原分支。 | [AppDelegate+Func.m](<../JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+Func/AppDelegate+Func.m>) |
| 随机数测试、打马赛克、正计时/倒计时 | 无标题分组的独立 Demo 列表使用同一导航下缘锚点、顶部留白和底部安全区。取消系统重复 inset 与空 section 的占位高度。已扫描两套 Demo 目录；同结构命中还包含 AppDoor、ZFPlayer、按钮完全覆盖 Cell 菜单与示例、UIButton 子控件排布、蓝牙、应用间跳转和评论列表。逐页复扫还统一了 ARKit、文字旋转、抖音刷新、拍摄与相册和长按点赞的首项留白。 | 保留各列表数据、行高和点击行为。包含有效分区标题、搜索栏、覆盖面板或自定义几何的页面保留自身结构。 | [JobsOCDemoGroupedListLayout.h](<../JobsOCBaseConfigDemo/业务逻辑/Common/App工具类/JobsOCDemoGroupedListLayout.h>) · [RandomTestVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@其他/Demo@随机数测试模块/ViewController/RandomTestVC/RandomTestVC.m>) · [JobsMosaicDemoListVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@炫技特效/Demo@打马赛克/JobsMosaicDemoListVC/JobsMosaicDemoListVC.m>) |
| ARKit 空间实验室 | 保留导航标题，移除滚动内容中重复的标题；说明、状态、模型和场景控件仍在。 | 沿用相机、空间追踪与离页生命周期。 | [JobsARKitDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@ARKit/JobsARKitDemoVC/JobsARKitDemoVC.m>) |
| 正计时/倒计时 | 白天显示浅灰分组卡片，黑夜从有效主题解析深色卡片。卡片和次要文字颜色随主题中心更新。 | 使用现有主题偏好，列表本身无额外存储。 | [JobsTimerDemoListVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@Timer/Demo@JobsTimer/ViewController/JobsTimerDemoListVC/JobsTimerDemoListVC.m>) |
| 时钟／动态时钟图标 | 旋转图标与时钟标题之间留空。旋转 Demo 默认自动运行，运行可暂停和停止，暂停可继续和停止，停止后仅可开始；禁用按键使用灰色主题配对。 | 状态在控制器内存；页面离开后停止并复位。 | [JobsOCRootFoldTableCell.m](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/JobsOCRootFoldTableCell/JobsOCRootFoldTableCell.m>) · [JobsImageRotationDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@Timer/Demo@JobsTimer/ViewController/JobsImageRotationDemoVC/JobsImageRotationDemoVC.m>) |
| 幸运轮盘 | 入口两行固定、图标和主标题加大。圆盘主题跟随宿主，奖项内移并与图留空，结果横排，离页时清除转动及回调。方盘从导航下缘布局，结果关闭键位于底部。 | 圆盘静止等待拖动，方盘等待开始；转动与结果只存在当前页面。 | [LotteryVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@抽奖轮盘/ViewController/LotteryVC/LotteryVC.m>) · [LuckyWheelDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@抽奖轮盘/ViewController/LuckyWheelDemoVC/LuckyWheelDemoVC.m>) · [LuckyDiskDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@抽奖轮盘/ViewController/LuckyDiskDemoVC/LuckyDiskDemoVC.m>) |
| 镂空特效 | 黄色控制块改为深色文字，圆形和方形窗口各自响应拖动；面板、控制块和蒙层跟随主题。 | 从初始位置进入，拖动只改变本页内位置。 | [TransparentRegionVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@炫技特效/Demo@TransparentRegion/TransparentRegionVC/TransparentRegionVC.m>) |
| 手势涂抹马赛克／整图粗细马赛克 | 核对涂抹工具的文本、按钮、滑杆、画布与边框主题。整图滑杆从 0 起步，0 显示原图，未选中轨迹双主题均为灰色。 | 两种编辑操作仅在当前 Demo 内存；图片、强度及笔画按既有入口和重置流程重建。 | [JobsMosaicBrushDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@炫技特效/Demo@打马赛克/JobsMosaicBrushDemoVC/JobsMosaicBrushDemoVC.m>) · [JobsMosaicWholeImageDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@炫技特效/Demo@打马赛克/JobsMosaicWholeImageDemoVC/JobsMosaicWholeImageDemoVC.m>) |
| 不规则的按钮 | 每个按钮在布局时应用自己的多边形裁切与命中区域，窄屏下按可用宽度调整。 | 六个演示按钮，形状及点按结果无持久化。 | [TestIrregularViewTestVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@炫技特效/Demo@TestIrregularView/ViewController/TestIrregularViewTestVC/TestIrregularViewTestVC.m>) |
| Tinder 式滑动卡片堆 | 首页和导航按交互样式命名。等卡片区域完成布局再载入，让可拖动提示保留足够高度并换行。 | 保留既有滑动和循环演示；数据仅在本页。直接实现依赖 GXCardView。 | [GXCardViewDemoVC.m](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@炫技特效/Demo@GXCardViewDemo/GXCardViewDemoVC/GXCardViewDemoVC.m>) |
| UICollectionView 重叠卡包 | 两种子入口共用卡包组件。旧 OC 现有构造器已在初始化时传入布局，两条入口同时纳入运行验收。 | 两种堆叠模式通过入口传入，选中与展开状态在当前页面内。 | [JobsWalletCardView.m](<../Libs/🔨Manual_Add_ThirdParty（按需引入）/WalletLayout/JobsWalletCardView/JobsWalletCardView.m>) |

直接示例来自 [GXCardView](https://github.com/gsyhei/GXCardView)，其作者列举探探附近和 QQ 配对。Tinder 是本次用于标注左右滑卡交互的样式名。[Tinder 官方说明](https://tinder.com/faq/?lang=en)

两套 Debug arm64 模拟器 App 通过各自工作区构建。核对了安装前后的主可执行文件和 Debug dylib。iPhone 17 Pro／iOS 27.2 的验证如下。

- 开屏：两侧各实点「跳过」走无底栏首页，另以倒计时走原生 TabBar 首页；结合截图和录屏核对全屏覆盖、退出后首页可操作和底栏出现。关闭开屏进入各 Demo 的测试也通过。
- 间距与主题：通过无障碍坐标从导航栏底边测到首行顶边。旧版基线随机数 35 点、打马赛克 52 点、计时 19.3 点；更新后两套的三个页面均为 17 点。白天计时卡片和深色正文、黑夜计时卡片及已禁用的旋转按钮均通过实屏复核。旋转测试覆盖启动、暂停、继续、暂停中停止和重新开始。ARKit 页的导航标题出现一次。
- 幸运轮盘：两侧共 6 项通过，覆盖固定入口、圆盘暗色和横排结果、按停前退出与甩盘后退出、方盘顶图和底部关闭。动画退页后等待并可再次进入。
- 镂空、马赛克与轮廓按钮：两侧验证了明暗中独立拖动、轮廓内外点按、整图滑杆 0 到非零再归 0、涂抹、页内主题切换保持笔画和清除。截图像素核对清除按钮字体随白天、黑夜变化。
- 卡包与滑卡：两侧共 6 项通过，覆盖两个卡包入口以及两种展开模式，也核对滑卡入口和导航标题、「可拖动」完整显示和滑动后进度。新工程两个子入口修复前均复现 UICollectionView 初始化布局为空，旧工程两个入口运行通过。

模拟器覆盖上述交互。真机冷启动耗时、多 Scene 窗口、远程开屏媒体与 ARKit 真机追踪待实机复验。

「按钮完全覆盖在 Cell 上」的列表仍提供表格与集合两类入口。导航以主标题和两类 Cell 副标题显示，行高由 78 缩至 56，导航下留白减半。两套 Objective-C 工作区 arm64 Simulator 整包构建通过。

## <span id="crash-log-groups-20261129">崩溃日志分组和编辑</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

首页抽屉「崩溃日志」使用同一张表格，默认先显示三条内置测试数据，再显示真实日志。点按每条可进入独立详情。分组没有内容时省略标题和行，两组都为空时隐藏编辑和删除工具栏。左滑默认删除仅显示垃圾桶图标，仍有无障碍名称。日志页关闭长按菜单，进阶消息继续支持自定义左滑操作和长按菜单。测试数据的删除状态保存在本地偏好，真实日志沿用按原始字节范围删除，刷新与重新启动后保留删除结果。[主工程列表源码](../JobsOCBaseConfigDemo/业务逻辑/Common/JobsOCEditableList/Core/)

完整 iOS Simulator Debug 构建通过。iOS 27.2 模拟器从首页抽屉验证两组顺序、详情返回、取消删除、批量删除、图标左滑、空表工具栏和重启后的删除状态，另通过进阶消息的自定义选项和横向溢出回归。详情按 Push 模式接入旧工程导航，首次回归发现的返回按钮无响应已修复并通过复测。

## <span id="douyin-local-cache-startup">冷启动与短视频本地缓存</span>

短视频缓存的入口为「功能实验室 → Douyin_ZFPlayer → Douyin_ZFPlayer_2」。首次需要播放 HTTP(S) 视频时，在后台串行队列启动应用内缓存代理并取得播放地址。代理启动失败时把原始地址交给播放器。本地文件直接使用自身地址。冷启动阶段无需准备短视频代理。

播放地址就绪后回主线程更新播放器与封面。刷新、切换播放目标或离开页面时，丢弃过期的地址解析结果。请求标识和代理状态均为进程内状态，沿用现有缓存存储。

2026-12-03 在 Xcode 27.2、iPhone 17／iOS 27.2 上通过冷启动测试，零运行时警告。独立 UI 用例点入短视频页，实际遇到旧版代理端口占用并进入原地址回退分支，首条视频列表与返回操作可用。远端视频解码待实源验证。独立的队列逻辑用例覆盖代理成功、失败回退与过期结果拦截。

[宿主启动](<../JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+Func/AppDelegate+Func.m>) · [短视频入口](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@直播项目相关/Demo@Douyin_ZFPlayer/ViewController/Douyin_ZFPlayerVC@2/Douyin_ZFPlayerVC@2.m>)

## <span id="jobsasyncuikit-assets">JobsAsyncUIKit Demo</span>

| 资产 | 当前实现 |
| --- | --- |
| 资源来源面板 | 图文草稿编辑和两种九宫格的添加按钮打开同一个底部面板。拍摄、相册两项共组，取消单独分隔。拍摄支持照片和视频时显示对应副标题。全屏遮罩原地淡入淡出，底部面板带安全区独立上滑和下滑。进场 0.24 秒，退场 0.22 秒，启用「减少动态效果」时直接显示或关闭。点取消或遮罩关闭。每次打开临时创建，无持久化，控制器移除后回调宿主，随后按选择打开现有相机或相册。朋友圈只读资源走浏览器，可编辑网格的添加入口共用本面板。[共享实现](<../JobsOCBaseConfigDemo/业务逻辑/Common/JobsOCMediaSourceSheet/JobsOCMediaSourceSheetViewController/JobsOCMediaSourceSheetViewController.m>) |
| 入口 | 首页「业务模块与页面 → JobsAsyncUIKit」，支持功能实验室搜索。进入后可选「控件全配置」与「朋友圈」。两套九宫格独立归入「基础功能与导航容器 → 九宫格」。 |
| 两套九宫格 | 两页默认展示本地图片、动图和开屏模块的随包视频 `welcome_video.mp4`。打开编辑开关后可选相册或相机、长按交换及拖到红区删除。最多九项，长按资源格触发重档触感。编辑模式下资源格随长按摆动，手势结束停止。带垃圾桶图标的红区接收拖删，删除后资源格带动画向前补齐，加号位于末位。编辑时长按并在原格松手可预览。关闭编辑后轻点或长按即可进入黑底全屏分页预览，支持缩放及静音视频。编辑状态和已选资源随示例页实例存在。 [UIKit](../Libs/OCBaseConfig/JobsMixFunc/JobsMediaGrid/README.md) · [JobsAsyncUIKit](../Libs/OCBaseConfig/JobsMixFunc/JobsAsyncMediaGrid/README.md) |
| 本轮界面 | 网格列表与 JobsAsyncUIKit 页面跟随 App 主题模式，包含原生控件和异步绘制。朋友圈的省略号无底色，点击后左侧显示横排点赞与评论。正文按实际宽度与字体收起至三行，行尾以蓝色链接显示「显示」；展开后可收起。纯媒体帖子折叠正文。 |
| 控件全配置 | 54 个 UIKit 类型按类别浏览，每个类型拥有独立页面与同名源码目录。首组包括 UIViewController、UINavigationController、UIScrollView、UITableView、UICollectionView。系统版本较低时，新增控件页显示可用性说明。目录中的「异步绘制诊断」继续展示异步文本、图片、图形与任务取消。 目录和表格行按内容定高，标题及副标题允许换行，版本说明排在类型名下方。副标题沿用当前主题的文字色阶。 异步 UILabel、系统组件输出和异步绘制诊断共用主题配色绑定。 |
| 目录分组 | 进入「控件全配置」时全部展开。点按整行分组标题可收起或展开该组的 Cell，箭头和读屏状态同步更新。分组在当前目录页独立记录，进入详情再返回时保留，重新打开目录恢复全部展开。[目录源码](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@JobsAsyncUIKit/控件全配置/共享/JobsAsyncUIKitControlsDemoVC/JobsAsyncUIKitControlsDemoVC.m>) |
| 源码与配置 | 入口列表、朋友圈列表、控件目录及共享表格／集合样例以 DSL 集中设置固定无障碍标识和所需的复用注册。 |
| 朋友圈 | 九宫格内置静态图、GIF 和开屏模块的随包视频 `welcome_video.mp4`，点开同一个黑底横滑预览。网格下方左侧是时分，右侧省略号唤起点赞与评论。点空白或上下滚动会收起，切换帖子时只显示当前菜单。零赞显示「点赞」，已点赞显示「取消」及计数。评论编辑条贴系统键盘。昵称、正文和评论的异步文字随主题重绘。下拉刷新与上拉加载接入 JobsOCRefresher。头像由 JobsAvatarInitials 生成，首字母、汉字和 Emoji 与联系人组件共用。 [头像模块](../Libs/OCBaseConfig/JobsMixFunc/JobsAvatarInitials/README.md) · [异步九宫格](../Libs/OCBaseConfig/JobsMixFunc/JobsAsyncMediaGrid/README.md) |
| 默认值与持久化 | 媒体随包可离线使用，视频默认静音。点赞、评论、展开状态和草稿按帖子 ID 保存在当前页面，下拉刷新保留，重新进入恢复样例。 |
| 生命周期 | UIKit 层与 Masonry 约束在主线程，文本和图片准备在后台。复用、尺寸与外观变化使旧结果失效。 |
| 装配与测试 | Objective-C 主 App Target 源码。`JobsOCBaseConfigDemo` Scheme 的 `JobsAsyncUIKitTests` 覆盖异步绘制和原生控件封装，`JobsAvatarInitialsTests` 核对组合字符和稳定底色，UI 测试从首页进入独立示例及朋友圈。 |

在 iPhone 17 Pro／iOS 27.2 模拟器通过两项 UI 回归。首组收起后下一组仍显示，再点首组恢复，首组五个独立示例可正常进入和返回。目录页通过浅色、深色及跟随系统切换检查。

共用来源面板在 iPhone 17 Pro／iOS 27.2 模拟器通过图文草稿编辑和 UIKit 九宫格两项界面回归。图文草稿编辑检查拍摄 Emoji、照片或视频副标题、全宽、取消区分隔及遮罩关闭。UIKit 九宫格检查从加号打开面板，取消后可继续拖动删除。实机拍摄待验。

2026-12-05 在 iOS 27.2 模拟器重新验证 UIKit 九宫格和图文草稿编辑的来源面板，两个 UI 用例及转场宿主用例均通过。宿主用例核对遮罩位置与尺寸、面板独立位移及退场后回调。以每秒 60 帧录制九宫格转场，屏幕上两处不同高度的背景区域同步经过多级亮度，随遮罩淡入变暗、淡出恢复。底部面板同时独立上滑和下滑。

媒体九宫格主 Target 集成后在 iOS 27.2 模拟器构建通过。5 项宿主单元测试均通过。独立 UIKit 页面验证来源面板、交换和拖动删除后的加号位置。独立 JobsAsyncUIKit 页面验证图片横划至视频、默认静音、声音开关及上拖退出。最终结果无运行时告警。

2026-12-04 在 Xcode 27.2 和 iPhone 17／iOS 27.2 模拟器完成主 App 构建，分两轮通过 10 项宿主单元测试、两项朋友圈 UI 测试和一项控件目录 UI 测试。目录用例打开并返回首组五个独立页面，验证嵌套导航入栈和原生列表、滚动控件，截图确认导航栏显示「控件全配置」。朋友圈用例覆盖滚动、点赞和 560×560 随包照片全屏预览。 [源码](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@JobsAsyncUIKit/>) · [渲染模块](../Libs/OCBaseConfig/JobsMixFunc/JobsAsyncUIKit/README.md) · [核心测试](<../Tests/ComponentStability/JobsAsyncUIKit/JobsAsyncUIKitTests>)

同日收口列表 DSL 后重新构建，在 iPhone 17／iOS 27.2 模拟器通过控件目录和朋友圈滚动两项 UI 回归，覆盖已有列表入口、固定无障碍标识和复用注册。

2026-12-04 主 Target 的媒体网格源码和 Demo 已通过 iOS 27.2 模拟器构建，两项朋友圈界面测试通过，覆盖时分、菜单点赞、键盘评论、原图、横滑到视频和下拉退出。

九宫格入口迁移与朋友圈版式调整后，在 iPhone 17 Pro／iOS 27.2 模拟器重新构建。6 项主 Target 媒体网格单元测试和 5 项界面测试通过。界面覆盖控件目录的手动深色、手动浅色、随系统切换，两套九宫格的新入口、长按预览、换位与拖删补位，以及朋友圈三行正文、横排菜单、点赞和键盘评论。目录截图中深色行底为 #252528，浅色和随系统浅色行底均为 #FFFFFF。震动强度与相机拍摄待真机验证。

改用开屏视频后，在 iPhone 17 Pro／iOS 27.2 模拟器完成 App 与测试 Target 构建，通过朋友圈的图片横滑至视频、异步九宫格的分页与静音切换，以及 UIKit 九宫格内含视频的换位与拖删补位三项回归。应用包的 `welcome_video.mp4` 与开屏源文件字节一致。

朋友圈操作条与主题复测通过四项用例，包括浅色→深色→浅色时昵称与正文 Core Text 位图重绘、点空白与上下滑关闭操作条、切换到另一条的菜单、点赞后显示「取消 3」、键盘评论，以及网格换位和拖删补位。重档触感的实际强度待真机核验。共用主题绑定收口后，重新构建并通过朋友圈昵称与正文像素、控件目录的深色／浅色／随系统两项复验。

**2026-12-12 Demo 源码归档。** 首页 13 个分组有对应的源码目录说明。已迁移 92 项自维护示例或配套源码，导航注册、条目顺序、默认值、持久化键和页面生命周期沿用原实现。[Section 源码目录](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/README.md>)。

验证通过的检查包括 Xcode 工程文件解析、Section README 内的本地链接和文件路径。已核对 287 个归档源码 target 成员及旧工程的显式源码成员路径，新增说明文件仅出现在工程目录中。 此次验证范围为迁移后的源码与工程引用。

## 七、<span id="jobs-mobile-db">离线消息恢复与确认去重</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

2026-12-15，[**JobsMobileDB**](<../Frameworks/JobsMobileDB.xcframework/ios-arm64/Headers/jmdb_demo.h>) 0.1.0-dev，内置 [**SQLite**](https://www.sqlite.org/) 3.53.0。主应用直接编译[桥接实现](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/JobsMobileDB/JMDBDemoBridge/JMDBDemoBridge.m>)并链接 [`JobsMobileDB.xcframework`](<../Frameworks/JobsMobileDB.xcframework>)，无需另加依赖。仅限明文样例。

| 资产 | 入口与行为 | 源码或证据 |
| --- | --- | --- |
| 入口与显示 | 首页 → 数据库 → 原生数据库 → [**JobsMobileDB**](<../Frameworks/JobsMobileDB.xcframework/ios-arm64/Headers/jmdb_demo.h>)。复用分组表格，点账号行切换。沿用宿主语言、语义色和动态字号 | [注册](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) · [页面](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/JobsMobileDB/JobsMobileDBDemoVC/JobsMobileDBDemoVC.m>) · [十语资源](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/JobsMobileDB/JobsMobileDBDemoVC/JobsMobileDBDemo.json>) |
| 默认与持久化 | 进入时读取账号 A，首次为空。A、B 各自在应用私有目录 `Application Support/JobsMobileDBDemo` 持有独立文件。每页 50 条，按编号倒序。重置需确认，只清空当前账号的样例和待发队列 | [调用与释放](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@数据库/JobsMobileDB/JMDBDemoBridge/JMDBDemoBridge.m>) |
| 线程与生命周期 | 后台执行，弱引用回主线程。操作期间冻结重复触发，释放每次响应缓冲区。每次写入后关库重开核对。应用终止后再进页面仍能读到待发 1 条 | [冷启动](./JobsMobileDB/cold.png) |
| 预期与实测 | 生成 1,000 条并离线发一条。重启后总数 1,001，待发 1，已发送 0。重复确认后待发 0、已发送 1，总数不变。回滚、翻页、切 B 为 0、切回 A 为 1,001、确认重置清零均通过 | [双确认](./JobsMobileDB/ack.png) · [实测记录](./JobsMobileDB/实测记录.tsv) |
| 独立压测 | 同一设备在独立库生成 10,000 条、关库重开并核对，本轮核心返回 44.07 ms。页面仍显示账号 A 的 1,001 条。耗时包含数据库操作和核对，不含界面绘制，单次样本不代表真机性能 | [压测结果](./JobsMobileDB/bench.png) |

使用 [**Xcode**](https://developer.apple.com/xcode/) 27.2（27B52）编译调试包。在 iPhone 17 Pro 模拟器上运行 [**iOS**](https://developer.apple.com/ios/) 27.2（24B8117），arm64。主工程直接编译桥接源码，[首页测试](../JobsOCBaseConfigDemoUITests/JobsOCBaseConfigDemoUITests.m)通过 [**XCUITest**](https://developer.apple.com/documentation/xcuiautomation) 逐步核对。第 2 页只验证页码，未单独计时。候选清单核验了 1,592 个显式成员和 12 个自动成员。工作流配置通过 [**actionlint**](https://github.com/rhysd/actionlint) 1.7.12 的本地检查。远端同一提交、真机、全部主题及语言组合待验。

## <span id="jobs-remote-kits">JobsRemoteKits 离线授权练习</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 项目 | 资产与核对方式 |
| --- | --- |
| 入口 | [首页「数据、网络与文本」](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>) → JobsRemoteKits → [练习页面](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据、网络与文本/Demo@JobsRemoteKits/JobsRemoteDemoVC.m>)。复用 JobsMakes、JobsOCDSL 和 Masonry。 |
| 默认与操作 | 初始未共享。开始后只看，点击画布应被拦截。申请后可拒绝或允许 30 秒，获准点击显示坐标。收回或过期后点击重新拦截。 |
| 数据与退出 | 仅用[本地页面](<../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据、网络与文本/Demo@JobsRemoteKits/JobsRemoteKitsDemo.html>)中的 [**WebAssembly**](https://webassembly.org/) 核心。状态不落库，停止或离开页面后清除练习画面。无需账号、网络、录屏、相机或麦克风权限。 |
| 差异 | 练习桌面在 [**WebKit**](https://developer.apple.com/documentation/webkit) 内执行。没有系统输入、跨设备传输或原生采集。页面内容为简体中文，支持明暗主题。 |
| 验证 | Xcode 27.3 隔离副本编译通过。iPhone 17 Pro 模拟器 iOS 27.3 用调试路由 `JobsRemoteDemoVC` 直达页面，自动点击通过未授权拦截、拒绝、允许、坐标反馈、收回再拦截和停止。30 秒自然到期待验。首页手点和真机待验。 |

## 八、<span id="website-lab">官网双入口交互体验</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

> 2026-12-27 按 OC · main 的[首页控制器](<../JobsOCBaseConfigDemo/业务逻辑/控制器/ViewController@1/ViewController@1.m>)核对。范围限官网，不改应用目标、原生权限或系统数据。

| 项目 | 入口、实现与验证边界 |
| --- | --- |
| 入口 | [官网首屏的手机](../.官网/index.html#overview)和[交互体验](../.官网/index.html#lab)各自导航。上方原地进入、返回，下面可从目录检索和切换页面。由 [Three.js 投影与目录](../.官网/lab.js)、[屏内交互](../.官网/phone.js)和[手机样式](../.官网/phone.css)实现。 [交互布局](../.官网/lab.js)由中间手机决定桌面三栏高度。左右各自滚动，切换示例后详情回顶。首屏标题为完整工程名 `JobsOCBaseConfigDemo`，名称前不加图标。下方手机在首页时，右栏按[页面](../.官网/index.html)中 `#demo-nearby` 的 `data-examples` 顺序列出五个快捷示例，点选仅在下方手机打开。点机内手势条回首页，点边框或按 Home 复位角度。面板滚动位置不跨刷新保存。 对照 SKEL-16、17、32，两侧浮钮均为 50 × 50，距侧边 15、底边 20。左键长按 0.8 秒后显示 1.2 秒进度环。右键默认从 0 开始每秒加一，暂停与吸边位置只保留在各自的页面实例中。已在本机浏览器验证首尾切换、暂停与恢复、长按、拖动吸边、搜索显隐和十语切换。短按音效由网页合成。 |
| 目录与默认值 | [导出工具](../.官网/Tools/routes.mjs)从本工程生成[离线数据](../.官网/Phone/routes.js)。13 组、129 个首页入口，启动时展开首组。保留调试示例、置顶和搜索。编号、顺序与标题由本分支控制器生成。 |
| 机内搜索 | 右上角「更多」→「搜索 Demo」，空输入显示历史。按当前语言的标题、副标题、类名忽略大小写匹配，保留首页组号，展开命中行并高亮可见文字。回车保存搜索词，点行保存后打开，返回保留搜索，取消恢复首页位置和展开状态。两台手机各存 20 条搜索历史，单删或确认清空。JobsOCSearcher 示例单独使用八个推荐词和历史。 |
| 搜索回归 | 2026-12-28 对照本分支首页注册及十种语言资源。Chrome 离线打开 1380 像素页面，每种语言按 356 个去重标题、副标题及类名核对结果和顺序。390 像素本地 HTTP 触控模拟复验取消、历史、高亮和两机隔离。简中「数据库」命中 CoreDataVC 一项，「增删查改」命中三项。未重跑原生 App、真机或线上部署。 |
| 持久化和退出 | 默认跟随官网外观，悬浮时间可见，抽屉半屏跟随。普通 Demo 返回默认收缩，可在设置中关闭。两处浏览器演示分别保存设置、最近 30 项、搜索历史和排序，存储不可用时仅保留本页状态。普通示例编辑内容在页面内存中，返回后停止计时并释放文件预览。 |
| 运行差异 | [JobsRemoteKits](../.官网/Phone/Remote.html)复用本仓离线授权练习，离页卸载。PDF 仅本机选文件预览，OCR 回放固定样本文字。示例数据库、音频进度和设备行为采用本地模拟，原始示例文字保留原文。124 项含内容预览或交互，ARKit、Core Motion、设备安全检测、录制视频和直播推流 5 项仅提供目录及源码位置。 |
| [组件官网版本范围](../JobsOCModules/.官网/index.html) | 目录和 3 个手工接入页按各自清单显示系统范围，如 `iOS [11.0, +∞)`。[目录生成器](../JobsOCModules/.官网/生成目录.mjs)在生成或渲染时处理，精确版本保留原值，无新增设置或持久化。已核对本地导出和 320、375、1280 像素宽度下的区间显示，未发布。 |
| 实验结果 | Chrome 对全部目录 ID 开页和返回，桌面检查搜索、抽屉与外观，350 像素宽核对无整页横向溢出。另实测步进、系统倒计时、手势设置与解锁、离线授权练习启停。路由可达不代表每项业务行为均等效，未逐页对照真机，也未验证线上部署。 |

<a id="🔚" href="#前言">返回首页</a>

- 2026-11-16 浮钟颜色共同基线：原调用方为系统蓝；iOS27.2先前真实截图实采#0088FF，对白字仅3.52，低于统一4.5（007AFF／0A84FF仅系统参考调色，未当作本机dark实测）。仅两首页时钟调用方改为#1565C0配白字，静态对比5.75:1；未修改公共颜色角色或其它悬浮控件，手势／尺寸／字体逻辑不变，颜色增量新final7／旧final5已构建通过，末尾两包中文浅色snapshot已验：无系统弹框遮罩原图实际背景均#1565C0，白字对比5.746:1；未重跑无关完整手势链。

- 2026-11-16 最终new7／old5菜单截图：同一独立轻Runner实际点首页右上按钮，XCTest三行Cell稳定ID与完整标题均存在，两case分别11.326秒／10.748秒0失败。两图实看菜单表面、圆角、柔影、按钮正下方与右缘对齐，右侧安全边未裁切；402pt画布内三行frame为x274、width112、y109／157／205、height48。首轮截图用例误把实际“搜索 Demo”写成“搜索Demo”，仅外部选择器空格错误导致失败，保留日志，改用既有Cell ID复验，未改变产品或放宽存在断言。深色／长翻译／旋转真实矩阵仍待验。
