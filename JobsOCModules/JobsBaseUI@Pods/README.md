# `JobsBaseUI`

![Platform iOS](https://img.shields.io/badge/platform-iOS-2563eb) ![Type UI Library](https://img.shields.io/badge/type-UI%20Library-475569)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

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
- [十二、Keychain 身份、失败和迁移](#jobs-toc-heading-22)
- [十三、目录计数与安装边界](#jobs-toc-heading-23)
- [十四、本轮单元验证](#jobs-toc-heading-24)

</details>
<!-- jobs-toc:end -->

Demo 主题入口通过 `JobsThemeCenter` 选择白天、黑夜或跟随系统；`JobsOCDefs` 根据主工程 JSON 数据包重放已登记的背景色、文字色和显式主题图片，并发布 `JobsThemeDidChangeNotification`，不遍历 Scene、Window 或控制器树。

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：207（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**基础视图与按钮**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsBaseUI/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

为业务页面提供可复用的按钮、单元格和视图基类。JobsMonitorVC 在 iPad 上默认支持四个方向，JobsNavSettingVC 随当前窗口的顶部安全区调整导航栏。

**适用环境**　`JobsBaseUI 1.0.0` · `iOS 12.0 及以上`　[JobsBaseUI.podspec](./JobsBaseUI.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[Masonry](https://github.com/SnapKit/Masonry)、[MJRefresh](https://github.com/CoderMJLee/MJRefresh)、[lottie-ios](https://github.com/airbnb/lottie-ios)、[XYColorOC](https://github.com/RayJiang16/XYColor)、[SZTextViewExtra](../SZTextViewExtra@Pods/.官网/index.html)、[XZMRefresh](https://github.com/xiezhongmin/XZMRefresh)、[MJExtension](https://github.com/CoderMJLee/MJExtension)、[TABAnimated](https://github.com/tigerAndBull/TABAnimated)、[ReactiveObjC](https://github.com/ReactiveCocoa/ReactiveObjC)、[GKNavigationBar](https://github.com/QuintGao/GKNavigationBar)、[MJRefreshExtra](../MJRefreshExtra@Pods/.官网/index.html)、[WHToastExtra](../WHToastExtra@Pods/.官网/index.html)、[JobsModelDSL](../JobsModelDSL@Pods/.官网/index.html)、[JobsClass](../JobsClass@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsNavBar](../JobsNavBar@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsAppTools](../JobsAppTools@Pods/.官网/index.html)、[JobsTimeUtils](../JobsTimeUtils@Pods/.官网/index.html)、[JobsDeviceInfo](../JobsDeviceInfo@Pods/.官网/index.html)、[JobsStringUtils](../JobsStringUtils@Pods/.官网/index.html)、[JobsRandomUtils](../JobsRandomUtils@Pods/.官网/index.html)、[JobsOCProtocols](../JobsOCProtocols@Pods/.官网/index.html)、[JobsLoadingImage](../JobsLoadingImage@Pods/.官网/index.html)、[JobsBasePopupView](../JobsBasePopupView@Pods/.官网/index.html)、[JobsRichTextUtils](../JobsRichTextUtils@Pods/.官网/index.html)、[JobsOCRuntimeKits](../JobsOCRuntimeKits@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)、[This](../This@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsBaseUI', :path => './JobsOCModules/JobsBaseUI@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsBaseUI
```

**调用示例**　示例放在控制器中。退出编辑态时调用 button.byShaking(NO) 停止抖动。iPad 多窗口时，布局方向按当前视图所在窗口判断，离窗后取视图宽高。

```objc
#import <JobsBaseUI/JobsBaseUI.h>

JobsShakeBtn *button = [[JobsShakeBtn alloc] initWithFrame:CGRectMake(24, 90, 60, 60)];
[button setTitle:@"编辑" forState:UIControlStateNormal];
[self.view addSubview:button];
button.byShaking(YES);
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsBaseUI"]
  P --> A["JobsShakeBtn"]
  A --> B["byShaking"]
  P -.-> D["Masonry · MJRefresh 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["编辑状态"] --> B["JobsShakeBtn"] --> C["byShaking"] --> D["图标抖动反馈"]
```

**数据库与版本**　UserDefaults 记录调试提示开关，辅助接口可访问钥匙串与 WebKit 网站数据，图片由 SDWebImage 缓存，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsBaseUI.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsBaseUI.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsBaseUI@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-31 · iPad Air 13 英寸（M4）模拟器 · iOS 27.3 · Xcode 27.3 · Debug。XCTest 通过 3 项，失败 0，跳过 0。验证账户数据隔离、定向删除、归档失败保留旧值和迁移防覆盖。 2026-12-31 · macOS 27.3.1 · Xcode 27.3。Ruby 回归 通过 1 项，失败 0，跳过 0。独立运行 Tests/run_regression.rb，按通过组统计。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「byShaking → 图标抖动反馈」。** |
<!-- /component-guide -->

> 这份自述用于记录 `JobsBaseUI` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

补充描述：JobsBaseUI is a local Objective-C UI component library used in Jobs projects. It contains base views, view controllers, table and collection view cells, text fields, buttons, labels, navigation components, layouts, helper objects, UIKit categories, model helpers, and related resource files.

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsBaseUI` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Base UI component library for Jobs projects. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/JobsBaseUI@Pods/JobsBaseUI.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 作为 Jobs 项目内的独立能力 Pod，向 App 或其它 Pod 提供 `JobsBaseUI` 相关能力。
- 当 `JobsBaseUI` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsBaseUI@Pods/
├── JobsBaseUI.podspec  # Pod 描述文件
├── README.md  # 当前自述
├── JobsBaseUI.h  # 根入口头文件
├── JobsPodspecKit.rb  # 本地 podspec 基座
├── Core/  # 公开入口与核心实现，139 个文件
├── Support/  # 内部支援，146 个文件
├── LICENSE  # 许可证文件
├── Resource/  # 非代码资源，18 个文件
└── Tests/  # 独立回归，3 个文件
```

- `JobsBaseUI.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 当前包含 139 个文件，其中源码 / 头文件 133 个；按 Jobs 规范，它是 `JobsBaseUI` 对外公开 API 和核心实现的边界。
- `Support` 当前包含 146 个文件，其中源码 / 头文件 141 个；它只服务当前 Pod 内部实现，不建议被 App 层或其它 Pod 直接引用。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。
- `Support/UIKit/UIButton/UIButton+SDWebImage` 只保留历史兼容入口，真实链式实现已下沉到 `JobsOCDSL/3rd/SDWebImage+DSL`。
- `IrregularBtn` 在布局时为每个实例按 `pointMutArr` 重建多边形遮罩，并按相同路径判断点击命中。调用方重新计算顶点后可请求重新布局。
- [JobsNavSettingVC](<./Core/UIBaseVC/JobsNavSettingVC/JobsNavSettingVC.m>) 在页面即将布局时核对全屏 GK 导航栏。若 iPhone 两侧安全区不对称，且导航栏误将侧边安全区计入顶部高度，则保留 GK 的按钮区域高度，顶部改用当前视图的实际安全区。iPad 全屏导航以当前视图顶部安全区加上导航内容高度定位。非全屏及未创建 GK 导航的页面沿用原布局。子控制器仍可单独限制方向。
- `BaseViewController` 会在 Demo 子页面进入前及转场完成后兜底 Jobs/GK 导航栏、Jobs 返回按钮和标题；只处理真实导航栈成员或直接模态页面，导航 / Tab / Split 容器、`UIAlertController` 及其私有子控制器不会创建导航栏。已有系统富文本标题及右侧业务按钮会迁移到 GK 导航栏，不再沿用系统导航容器。根页面不处理，专门演示系统导航栏的 `JobsNavigationDemoVC` 继续使用系统导航栏但参与同一主题绑定；全屏业务页可覆写 `jobs_requiresDefaultNavigationBar` 并返回 `NO`，明确关闭整套默认导航 UI。
- `UIViewController+BaseNavigationBar` 会识别 `ViewController_1` Demo 根列表的导航 / 模态子页面及类名包含 `Demo` 的独立演示页，优先从 `UIButtonConfiguration.image` 取得返回按钮实际图片，兼容普通状态图片，并按当前有效前景色重新着色；同步刷新主文字色和透明背景，并把 GK / 系统导航的普通标题、富文本 titleView、双行主副标题收口到主题主 / 次文字色。左右导航按钮在 iOS 26+ 隐藏系统共享底板，切换主题后继续保持透明。普通 Demo 通过右上角唯一的 `ellipsis.circle` 展开主题与页面动作，展开后切换为填充图标与「收起」语义。独立设置页覆盖 `jobs_hidesDemoNavigationMenu` 令右上留空，导航栏继续随主题刷新。切换结果由 `JobsThemeCenter` 持久化并按资源绑定更新。
- `JobsBaseDataSettingVC` 允许控制器先加载、后进入导航 / Tab 容器；返回手势代理在 `viewWillAppear:` 且确认 gesture 非空后配置，不在 `viewDidLoad` 对可能为空的导航对象直接调用 Block DSL。
- `JobsDebugVC` 通过 `JobsControllerDeallocTipsEnabled()` / `JobsSetControllerDeallocTipsEnabled(...)` 持久化控制销毁 Toast，默认开启；关闭只隐藏提示，不影响通知清理与调试日志。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBaseUI.h`
- `Core/**/*.h`

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBaseUI.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。
- `TMSCollectionViewLayout` 提供 UICollectionView 卡包式重叠布局，公开 `itemHeight`、`overlapRatio` 和 `expandedItemSpacing`，默认收起时相邻 Cell 盖住 50%，调用 `didClickWithIndexPath:isExpand:` 可展开或收起被点击的 Cell。
- `ZYTextField` 继承系统 `UITextField.text` 的读写实现，不重复合成同名属性，保证 UIKit 实际输入、`text` 取值和 `rac_textSignal` 始终来自同一份文本状态。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `AudioToolbox`
- `Foundation`
- `UIKit`
- `WebKit`

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Masonry`
- `MJRefresh`
- `lottie-ios`
- `XYColorOC`
- `SZTextViewExtra`
- `XZMRefresh`
- `MJExtension`
- `TABAnimated`
- `ReactiveObjC`
- `GKNavigationBar`
- `MJRefreshExtra`
- `WHToastExtra`
- `JobsModelDSL`
- `JobsClass`
- `JobsBlock`
- `JobsOCDSL`
- `JobsMakes`
- `JobsNavBar`
- `JobsOCDefs`
- `JobsAppTools`
- `JobsTimeUtils`
- `JobsDeviceInfo`
- `JobsStringUtils`
- `JobsRandomUtils`
- `JobsOCProtocols`
- `JobsLoadingImage`
- `JobsBasePopupView`
- `JobsRichTextUtils`
- `JobsOCRuntimeKits`
- `JobsLanMgr`
- `This`

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<JobsBaseUI/JobsBaseUI.h>)
#import <JobsBaseUI/JobsBaseUI.h>
#else
#import "JobsBaseUI.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- 如果 `JobsBaseUI.h` 不是最终公开入口，请先修正 `JobsBaseUI.podspec` 的 `public_header_files` 和入口头设计，再修改调用方。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Swift Package 构建从模块资源包读取删除按钮图标和点击音效。CocoaPods 构建继续沿用宿主资源查找。

- 当前目录扫描到资源类文件 18 个，`Resource` 目录文件 18 个。
- podspec 资源声明如下：

- `Core/**/*.{png,jpg,jpeg,webp,gif,wav,mp3,caf,json,plist,xib,storyboard,bundle}`

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `JobsBaseUI` 后，优先按风险从低到高验证：

```shell
ruby -c JobsBaseUI.podspec
```

```shell
pod lib lint JobsBaseUI.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 功能 Block 先提升弱引用并判空，再用 `self->_xxx` 访问既有视图与模型；直接成员读取不改成懒加载 getter，避免改变初始化与复用时序。

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- `BaseLabel` 是 `UIView` 子类，可见性状态使用 `jobsVisible` / `byVisible`；`isVisible` 只属于 model 协议标记，不能直接发给视图对象。
- `BaseLabel` / `BaseTextView` 的系统编辑菜单必须先交给 `super` 判断真实可执行动作；自定义菜单只放 Jobs 动态 selector，缺少对应实现的 `delete:` 这类动作落到 toast 兜底，不能用空字符串匹配或默认 `YES` 放出系统未知 action。
- `JobsTextView` 内部承接 `SZTextView` 时，`textModel`、`text` 和 `placeholder` 必须兜底为空对象 / 空字符串，避免第三方 `SZTextView` 用 nil placeholder 创建 `NSAttributedString` 导致发帖页进入即崩溃。
- `JobsHeaderFooterView` 的数据驱动入口要同时兼容单个 `UIViewModel` 和 `NSArray<UIViewModel *>`；`JobsHotLabelByMultiLine` 这类 supplementary view 会直接传 `JobsHeaderFooterViewModel`，不能无条件当数组调用 `count`。
- `UITableViewHeaderFooterView` 的数据驱动入口允许上层传空模型占位，类型判断必须使用 `[model isKindOfClass:...]` 这类系统消息写法；不要写 `model.isKindOfClass(...)`，避免空模型返回 nil block 后被调用导致 `EXC_BAD_ACCESS`。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十、明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsSystemBackgroundColor` / `JobsSecondarySystemBackgroundColor`，正文、说明和占位文字使用 `JobsLabelColor` / `JobsSecondaryLabelColor` / `JobsPlaceholderTextColor`，确保白天浅底深字、黑夜深底浅字。
- BaseVC 的页面根背景不展示固定底色或底图；业务图片必须下沉到内容子视图，避免覆盖全局明暗主题。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer`、CoreText 或自绘上下文时，需要显式绑定主题 Key，或监听 `JobsThemeDidChangeNotification` 后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">十一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">11.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

这是按控件类型组织的 UI 基础组件集合，包含基础 View、Button、Cell、列表布局和多种输入框。公共模型/协议提供统一表达，各具体控件实现自己的布局、渲染和交互；Support 承接局部支撑。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">11.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择具体基础控件 → 注入模型和配置 → 组装子视图/约束 → 接收交互并回传 → 在复用或状态变化时更新。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">11.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 同一库包含多种控件，不存在一条适用于全部组件的统一业务状态机。
- Cell 复用、输入框占位动画和按钮点击具有不同生命周期，应按类型阅读。
- 自维护代码与历史引入组件要保留来源边界，不能把目录内所有实现都视为需要重新生成的自研内核。

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">11.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先选业务需要的 BaseView/BaseButton/BaseCell 或输入框分支，再沿模型、协议、实现追踪；不要从所有文件列表开始整体重写。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsBaseUI.h](<./JobsBaseUI.h>)
- [Core/UIBaseView/BaseView/BaseView.h](<./Core/UIBaseView/BaseView/BaseView.h>)
- [Core/UIBaseButton/BaseButton/BaseButton.h](<./Core/UIBaseButton/BaseButton/BaseButton.h>)
- [Core/UIBaseCollectionReusableView/BaseCollectionReusableView/BaseCollectionReusableView.h](<./Core/UIBaseCollectionReusableView/BaseCollectionReusableView/BaseCollectionReusableView.h>)
- [Core/UIBaseCollectionReusableView/JobsHeaderFooterView/JobsHeaderFooterView.h](<./Core/UIBaseCollectionReusableView/JobsHeaderFooterView/JobsHeaderFooterView.h>)

依赖与编译入口：[JobsBaseUI.podspec](<./JobsBaseUI.podspec>)。其中根级依赖声明包括 `Masonry`、`MJRefresh`、`lottie-ios`、`XYColorOC`、`SZTextViewExtra`、`XZMRefresh`、`MJExtension`、`TABAnimated`、`ReactiveObjC`、`GKNavigationBar`、`MJRefreshExtra`、`WHToastExtra`、`JobsModelDSL`、`JobsClass`、`JobsBlock`、`JobsOCDSL`、`JobsMakes`、`JobsNavBar`、`JobsOCDefs`、`JobsAppTools`、`JobsTimeUtils`、`JobsDeviceInfo`、`JobsStringUtils`、`JobsRandomUtils`、`JobsOCProtocols`、`JobsLoadingImage`、`JobsBasePopupView`、`JobsRichTextUtils`、`JobsOCRuntimeKits`、`JobsLanMgr`、`This`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十二、Keychain 身份、失败和迁移 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

[JobsKeychainHelper](<./Core/UIBaseObject/JobsKeychainHelper/JobsKeychainHelper.h>) 以 `service + account` 标识密码条目。保存先完成 UTF-8/secure archive 编码，再执行 update；只有条目不存在时 add，遇到并发 duplicate 时重试 update，不会先删掉原条目。空密码是有效值，读取失败是 nil；带 `error:` 接口返回系统 OSStatus 或编解码错误。

带 `error:` 的六个入口显式标注空值：调用方可以不接收错误，也可以传入 nil 参数，由实现返回 `NO` / nil 和 `errSecParam`；空 service/account、nil password/data 或空允许类集合都不会写入或删除条目。成功时错误输出为 nil。

`save:data:error:` 要求 `NSSecureCoding`。`loadService:allowedClasses:error:` 明确限定可解码类，旧 `jobsLoad` 仅允许基础 Foundation 值和容器；自建模型应显式传入允许类，不回退到不安全解档。`deleteAccount:forService:error:` 只删指定账户；旧 `deleteAccountInfoByService` 仍是有意删除该 service 全部账户的入口。

`allowedClasses` 必须是非空 `NSSet`，每项为真正的非元类 `Class`，错误输入在访问 Keychain 前返回 `errSecParam`。Foundation 会自动放行部分基础类型，因此解档成功后仍显式检查根对象，以及数组、字典键和值、集合、有序集合中可观察的成员；每项都必须属于允许类或其子类，显式校验失败返回 nil 和 `errSecDecode`；Foundation 自身解档失败保留其解码错误，不会修改保存的数据。容器本身和成员类型都要列入，例如嵌套字典的数组需要 `NSArray`、`NSDictionary`、`NSString` 和对应数值类。自定义 `NSSecureCoding` 模型的内部字段由其 `initWithCoder:` 负责安全解码。

旧实现曾把 account 写成 service。调用方确认条目归属后，显式执行 `migrateLegacyPasswordForService:toAccount:error:`；目标账户已存在时失败并保留双方数据，不自动猜测旧条目属于哪个业务账户。

[Keychain 回归](<./Tests/JobsKeychainIdentityTests/JobsKeychainIdentityTests.m>) 验证账户隔离、空密码、定向删除、编码失败保留旧数据、允许类限制及迁移冲突。测试使用独立随机 service，结束后清理；测试环境 Keychain 不可用时明确 skip，跳过不能计为已验证。

[Mac 解档内核回归](<./Tests/run_regression.rb>) 用 `ruby Tests/run_regression.rb` 直接编译原始生产 `.m`，验证基础类型、嵌套容器白名单和非法类集合；它不访问系统 Keychain，不替代上面的真实账户 smoke。真实 smoke 跳过时必须记为跳过，不能计为通过。

本工程的 [统一验收入口](<../../Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb>) 为 JobsBaseUI Simulator 测试宿主使用 ad-hoc 签名和宿主自己的 Keychain access group；实际检查签名和展开后的 entitlement，要求所有用例通过且零跳过。直接使用无签名 XCTest 命令可能得到 `errSecMissingEntitlement`，请通过该入口执行本模块系统回归；生产 Helper 的 query 保持系统默认 access group。

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十三、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 139 | 133 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 146 | 141 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/` | 18 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 3 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级资源直接复制映射：`Resource/**/*.{png,jpg,jpeg,gif,webp,svg,pdf,json,plist,bundle,xib,nib,storyboard,xcassets,strings,stringsdict,ttf,otf,mp3,mp4,wav,caf,aiff,xcprivacy}`。

根级命名资源 bundle：`JobsBaseUIPrivacy.bundle`；已有运行资源保持各自 bundle 查找合同。

隐私声明入口：[Resource/PrivacyInfo.xcprivacy](<./Resource/PrivacyInfo.xcprivacy>)，通过 `JobsBaseUIPrivacy.bundle` 安装。声明类别与理由按该文件记录：

| API 类别 | 理由标识 | 当前代码用途 |
| --- | --- | --- | --- |
| `NSPrivacyAccessedAPICategoryUserDefaults` | `CA92.1` | 本应用本地偏好或状态的读取与保存 |

理由使用合同：`CA92.1`：仅供本 App 访问自身偏好。范围依据 [Apple 理由定义](https://developer.apple.com/documentation/bundleresources/app-privacy-configuration/nsprivacyaccessedapitypes/nsprivacyaccessedapitypereasons)。

该文件记录当前 Pod 使用的 API 类别；宿主仍需按自身实际调用和数据行为维护自己的声明。最终产物是否包含该命名 bundle，随独立 Pod 与主工程资源验收一起核对。

## <span id="jobs-toc-heading-24" data-jobs-toc="v2">十四、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归、macOS 生产实现回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsBaseUI
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsBaseUI --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。



`UITextField+Placeholder` 保留显式的 `jobsAttributedText()` 模型富文本辅助入口；分类不再覆盖系统 `attributedText` getter。普通输入框的当前文本、占位与 UIKit 原生绘制继续由系统属性承接，避免出现“AX 有值但输入文字不可见”。搜索组件对原生 `attributedText.string` 与 `text` 一致性提供回归，宿主与旧输入条另做真实可视验证。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>

在 Debug 构建通过 `--jobs-coverage-route` 启动页面巡检时，`BaseViewController` 仅在实际 `viewDidAppear` 且视图已进入窗口后，给当前页添加 `jobs.coverage.page.<类名>` 可访问性标识。它用于二级页面的到达断言，不代表页面内操作或后端业务已经通过。正常启动和 Release 构建不启用此标记。

自有父页完成导航离场后，巡检探针还会跟踪本次导航的真实目标实例；只有它仍为可见栈顶、已进入窗口并完成转场时才挂页面到达标识，兼容不继承 Jobs 基类的外援 Demo。探针有界等待，不改外援源码、不替换导航代理、不使用 swizzle；它只证明到达，页面内交互仍需独立步骤和断言。
