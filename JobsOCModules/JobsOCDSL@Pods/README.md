# `JobsOCDSL`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、适用场景](#jobs-toc-heading-2)
- [二、目录结构](#jobs-toc-heading-3)
- [三、方法型 DSL 补充](#jobs-toc-heading-4)
- [四、引用方式](#jobs-toc-heading-5)
- [五、依赖关系](#jobs-toc-heading-6)
- [六、Masonry 链式约束](#jobs-toc-heading-7)
- [七、第三方 DSL 对照](#jobs-toc-heading-8)
- [八、列表 Block 化](#jobs-toc-heading-9)
- [九、文本视图 DSL](#jobs-toc-heading-10)
- [十、背景配置 DSL](#jobs-toc-heading-11)
- [十一、按钮配置 DSL](#jobs-toc-heading-12)
- [十二、SDWebImage 链式 DSL](#jobs-toc-heading-13)
- [十三、风险说明](#jobs-toc-heading-14)
- [十四、架构脉络与关键设计](#jobs-toc-heading-15)
  - [14.1、设计目的与职责划分](#jobs-toc-heading-16)
  - [14.2、运行脉络](#jobs-toc-heading-17)
  - [14.3、关键设计与边界](#jobs-toc-heading-18)
  - [14.4、阅读与重建顺序](#jobs-toc-heading-19)
- [十五、数字文本动画的取消与输入边界](#jobs-toc-heading-20)
- [十六、目录计数与安装边界](#jobs-toc-heading-21)
- [十七、本轮单元验证](#jobs-toc-heading-22)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：274（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**UIKit 链式配置**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCDSL/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

用返回控件自身的分类方法串联文本、字体与对齐方式，集中配置视图。

**适用环境**　`JobsOCDSL 1.0.4` · `iOS 12.0 及以上`　[JobsOCDSL.podspec](./JobsOCDSL.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsModelDSL](../JobsModelDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCProtocols](../JobsOCProtocols@Pods/.官网/index.html)、[JobsOCRuntimeKits](../JobsOCRuntimeKits@Pods/.官网/index.html)、[JobsOCTimer](../JobsOCTimer@Pods/.官网/index.html)、[GKNavigationBar](https://github.com/QuintGao/GKNavigationBar)、[Masonry](https://github.com/SnapKit/Masonry)、[Texture](https://github.com/TextureGroup/Texture)、[ZFPlayer](https://github.com/renzifeng/ZFPlayer)、[MJRefresh](https://github.com/CoderMJLee/MJRefresh)、[YTKNetwork](https://github.com/kanyun-inc/YTKNetwork)、[FSCalendar](https://github.com/WenchaoD/FSCalendar)、[ReactiveObjC](https://github.com/ReactiveCocoa/ReactiveObjC)、[HXPhotoPickerObjC](https://github.com/SilenceLove/HXPhotoPickerObjC)、[SDWebImage](https://github.com/SDWebImage/SDWebImage)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCDSL', :path => './JobsOCModules/JobsOCDSL@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCDSL
```

**调用示例**　在主线程配置 UIKit 控件。这里仅设置标签内容与对齐，布局由所在视图负责。

```objc
#import <JobsOCDSL/JobsOCDSL.h>

UILabel *label = [UILabel new];
label.byText(@"订单明细")
     .byTextAlignment(NSTextAlignmentCenter);
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCDSL"]
  P --> A["UILabel+DSL"]
  A --> B["逐项配置文本与对齐"]
  P -.-> D["JobsMakes · JobsBlock 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["UILabel 实例"] --> B["UILabel+DSL"] --> C["逐项配置文本与对齐"] --> D["返回同一标签"]
```

**数据库与版本**　远程图片由 SDWebImage 管理内存和磁盘缓存，缓存范围取决于加载选项，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCDSL.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCDSL.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCDSL@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsOCDSL` 用来集中管理 Objective-C 项目里的点语法 DSL 分类，只放 `+DSL` 分类本身，不承接按钮辅助、布局工具、业务 UI 或其它非 DSL 支撑文件。本版本开始同时承接“属性 DSL”和“方法型 DSL”：凡是适合链式表达的单参数 / 无参数实例方法，也可以包装成 `byXxx(...)`。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 对系统类或少量第三方 UI 类的方法做链式封装，例如 `UIView`、`UITableView`、`UITextField`、`UITextView`、`UIBackgroundConfiguration`、`UIControl`、`ASButtonNode`。
- `CMMotionManager+DSL` 覆盖加速度计、陀螺仪、磁力计与设备姿态的更新频率、启动、停止、队列回调及参考坐标系配置；调用方可从 `CMMotionManager.byMotionManager()` 开始一链完成配置和监听。
- 系统类 DSL 以“当前类本层级”为边界，只封装当前类自己声明的属性、无参数方法和单参数方法；父类能力留在父类 DSL，子类特有能力留在子类 DSL。
- `UINavigationItem.byTitle(title)`、`byLeftBarButtonItems(items)` 与 `byRightBarButtonItems(items)` 在 `JobsSystemAPIDSLSupplement` 的导航项分类中设置标题、左右按钮组并返回原导航项，支持继续调用 `byTitleView(...)` 等导航项 DSL；不能用控制器同名方法的声明代替导航项实现。
- OC 侧 DSL 统一依赖 `JobsBlock` 提供 Block typedef，避免每个 Pod 自己散落定义。
- `JobsOCDefs` 的主题语义颜色可继续通过 `byBgColor(...)`、`byTextCor(...)`、`byTitleCor(...)` 等既有 DSL 使用；底层 setter 自动登记主题 Key，调用方无需追加页面级刷新逻辑。
- `UITableViewCell.byAccessoryType(...)` 与普通 / 编辑附件入口为系统 disclosure 箭头绑定 Cell 局部外观，跟随 App 当前主题；移除箭头或改用自定义附件后解除绑定并恢复原外观，保留调用方显式指定的外观，不修改 Window 或控制器树。
- 列表可通过 `byRegisterCellOnID`、`byRegisterHeaderFooterOnID` 和 `byRegisterSupplementaryView` 在配置链中按自定义复用 ID 注册 Cell、表格页眉／页脚和集合视图补充视图。数据源取用时传入相同的复用 ID。
- 原本散在其它本地 Pod 里的纯 DSL 分类逐步迁移到这里，调用方通过 `JobsOCDSL` 暴露。
- 对照 Swift 侧 `JobsSwiftDSL` 的 [**SnapKit**](https://github.com/SnapKit/SnapKit) 链式封装，OC 侧通过 [**Masonry**](https://github.com/SnapKit/Masonry) 补齐 `byAddTo`、`byMakeConstraints`、`byUpdateConstraints`、`byRemake`。
- 对照 Swift 侧 `BMPlayer+DSL`、`GKNavigationBarSwift+DSL`、`YTKNetwork+DSL`，OC 侧分别补齐当前工程实际使用的 `ZFPlayer`、`GKNavigationBar`、`YTKNetwork` 链式入口；其中 `GKNavigationBar` 的手势配置在 OC 版里属于 `GKGestureHandleConfigure`。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCDSL@Pods/
├── Core/  # 公开入口与核心实现，188 个文件
│   ├── CoreMotion/
│   │   └── CMMotionManager+DSL/
│   ├── Foundation/
│   │   └── NSUserActivity+DSL/
│   ├── UIKit/
│   │   ├── UILabel+DSL/
│   │   ├── UITextField+DSL/
│   │   ├── UITextView+DSL/
│   │   ├── UITableView+DSL/
│   │   ├── UITableViewCell+DSL/
│   │   ├── UICollectionView+DSL/
│   │   ├── UIScrollView+DSL/
│   │   ├── UISearchBar+DSL/
│   │   ├── UIView+DSL/
│   │   ├── UIControl+DSL/
│   │   ├── UIContextualAction+DSL/
│   │   ├── UIProgressView+DSL/
│   │   ├── UISlider+DSL/
│   │   ├── UISegmentedControl+DSL/
│   │   ├── UIStackView+DSL/
│   │   ├── UISwitch+DSL/
│   │   ├── UISwipeActionsConfiguration+DSL/
│   │   ├── UIButton+DSL/
│   │   ├── UINavigationController+DSL/
│   │   ├── UIBarAppearance+DSL/
│   │   ├── UIBarButtonItem+DSL/
│   │   ├── UINavigationBarAppearance+DSL/
│   │   ├── UINavigationBar+DSL/
│   │   ├── UITabBar+DSL/
│   │   ├── UIImpactFeedbackGenerator+DSL/
│   │   ├── UIBackgroundConfiguration+DSL/
│   │   ├── UIBezierPath+DSL/
│   │   └── NSMutableParagraphStyle+DSL/
│   ├── UserNotifications/
│   │   ├── UNUserNotificationCenter+DSL/
│   │   └── UNNotificationSound+DSL/
│   ├── QuartzCore/
│   │   └── CALayer+DSL/
│   └── 3rd/
│       ├── FSCalendar+DSL/
│       ├── GKNavigationBar/
│       │   ├── GKGestureHandleConfigure/
│       │   ├── GKNavigationBarConfigure/
│       │   └── UIViewController/
│       ├── Masonry/
│       ├── SDWebImage+DSL/
│       ├── HXPhotoPickerObjC/
│       ├── Texture/
│       ├── YTKNetwork/
│       └── ZFPlayer/
├── JobsOCDSL.h
├── JobsOCDSL.podspec
├── JobsPodspecKit.rb
├── Support/  # 内部支援，11 个文件
└── Tests/  # 独立回归，2 个文件
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、方法型 DSL 补充 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 系统类创建分为两类：无参初始化交给 `JobsMakes` 的 `jobsMakeType(config Block)`；带参初始化由真实类型提供类级 Block DSL。`NSUserActivity.initByActivityType(activityType)` 是后者的标准示例，原生 `initWithActivityType:` 只存在于分类实现内部。
- `NSUserActivity+DSL` 收口标题、`userInfo`、required keys、URL、日期、关键词、delegate、handoff / search / prediction 开关，以及 `byBecomeCurrent()`、`byResignCurrent()`、`byInvalidate()`；实例创建后不再散落系统属性赋值和 0 / 1 参数方法调用。
- `CMMotionManager+DSL` 提供 `byAccelerometerUpdateInterval(...)`、`byGyroUpdateInterval(...)`、`byMagnetometerUpdateInterval(...)`、`byDeviceMotionUpdateInterval(...)` 及对应 `byStart...` / `byStop...` 链式入口；`byStopAllUpdates()` 用于在页面退出或对象销毁前统一停止传感器。
- `UIBezierPath+DSL` 已把 `moveToPoint:`、`addLineToPoint:`、`appendPath:`、`applyTransform:`、`containsPoint:` 改成链式入口，并用 `byBezierPathWithRoundedRect`、`byBezierPathWithRoundedCorners`、`byBezierPathWithArcCenter` 收口三类常用路径工厂。
- `CALayer+DSL` 除属性包装外，补齐 `addSublayer:`、`removeAnimationForKey:`、`drawInContext:`、`renderInContext:`、`containsPoint:` 等方法型 DSL。
- `UIView+DSL` 补齐 `addSubview:`、`bringSubviewToFront:`、`sendSubviewToBack:`、`addGestureRecognizer:`、`removeGestureRecognizer:`、`addInteraction:`、`removeInteraction:`、`setNeedsDisplayInRect:`、`removeFromSuperview`、`layoutIfNeeded`、`sizeToFit` 等链式入口。类级终止动作使用 `jobsAnimate`、`jobsAnimateWithCompletion`、`jobsAnimateWithOptions`、`jobsAnimateWithSpring`、`jobsTransition`、`jobsTransitionFromViewToView`，屏蔽 UIKit 动画 overload 差异。
- 无障碍信息通过 `UIView.byAccessibilityIdentifier(...)`、`byAccessibilityElement(...)`、`byAccessibilityValue(...)` 链式设置；元素和值入口复用现有 `JobsRetViewByBOOLBlock` / `JobsRetViewByStringBlock`，保持返回当前视图。
- `UIBarButtonItem+DSL`、`UITableViewCell+DSL`、`UIImpactFeedbackGenerator+DSL` 覆盖各自当前类本层属性和 0 / 1 参数方法，不复制 `UIBarItem`、`UIView`、`UIFeedbackGenerator` 的父类能力。
- `UIButton+DSL` 覆盖按钮本层 configuration、普通状态标题 / 图片 / 富文本、titleLabel / imageView 回调，以及 `adjustsImageWhenHighlighted` 等旧式按钮属性；父类交互状态仍走 `UIControl+DSL`。Jobs 公开 DSL 不复制 UIKit deprecated 标记，`contentEdgeInsets` 的 configuration 适配及其它旧属性的兼容、回退和最小范围压警告均由实现内部处理。状态写入使用 `bySelected(...)` / `byEnabled(...)` / `byHighlighted(...)`，切换使用 `byToggleSelected()`，读取使用 `jobs_isSelected` / `jobs_isEnabled` / `jobs_isHighlighted` / `jobs_effectiveState`。
- `UINavigationController+DSL` 用 `byDelegate(...)` 收口导航控制器代理；`UNUserNotificationCenter+DSL` 用同名入口收口通知中心代理。
- `UIApplication` 的 `byApplicationIconBadgeNumber(...)` 在 iOS 16+ 使用 `UNUserNotificationCenter.setBadgeCount:withCompletionHandler:` 异步设置角标，失败写入日志；旧系统保留原生角标属性。链式返回值用于继续配置，不代表异步写入已成功。
- `UIBarAppearance+DSL` 在父类层统一提供背景、阴影与背景配置方法，`UINavigationBarAppearance` 与 `UITabBarAppearance` 共同复用，不在两个子类重复铺设父类属性。
- `UIBarAppearance+DSL` 同时承接公共背景、阴影与三种 `configureWith...Background` 方法；`UINavigationBarAppearance+DSL` 只放标题 / 按钮外观等子类属性，`UINavigationBar+DSL` 与 `UITabBar+DSL` 分别承接各自 appearance 管线和旧系统栏兼容属性，栏背景色、阴影图和背景图由封装内部在 appearance 与旧系统属性之间切换，不向调用方暴露 deprecated 标记。
- `UIAppearance` 是消息记录代理，不能执行返回 Block 的实例 DSL；全局 `UITabBar` 外观使用 `jobsApplyStandardAppearance:` / `jobsApplyScrollEdgeAppearance:`，真实 `UITabBar` 实例继续使用 `byStandardAppearance` / `byScrollEdgeAppearance`。
- `UILabel+DSL` 的 `transformLayer(...)` 会在真实 bounds 下用 CoreText 生成文字字形路径，并挂到 `shapeLayer`，原 label 文本色置透明；文本适配同时覆盖 `byLineBreakMode(...)`、`byAdjustsFontSizeToFitWidth(...)`、`byAdjustsFontForContentSizeCategory(...)`、`byMinimumScaleFactor(...)`。
- `UILabel+DSL` 补齐数字文本动效，`byAnimatedTextNumberFrom:step:duration:minimumInterval:completion:` 配合 `byStartAnimatedTextNumber(...)`、`byStopAnimatedTextNumber()` 使用，底层由 `JobsOCTimer` 按最小时间间隔驱动。
- `UISearchBar+DSL` 覆盖搜索栏本层可写属性，包括文本、占位符、代理、按钮显隐、样式、背景图片、scope 配置和输入附件视图；父类视图属性仍走 `UIView+DSL`。
- `UIImageView+DSL` 覆盖当前类本层图片与高亮状态，`byImage(...)` 设置普通图片，`byHighlightedImage(...)` 设置高亮图片，`byHighlighted(...)` 切换当前高亮状态。
- `UISegmentedControl+DSL` 用 `jobs_selectedSegmentIndex` 查询当前分段，用 `bySelectedSegmentIndex(...)`、`byMomentary(...)`、`byApportionsSegmentWidthsByContent(...)`、`bySelectedSegmentTintColor(...)` 和 `byRemoveAllSegments()` 收口本层基础属性 / 无参方法；创建统一走 `JobsMakes.jobsMakeSegmentedControl(items, block)`，调用方不再裸调 `initWithItems:`。
- `UIStackView+DSL` 收口布局轴、分布、对齐、间距、基线 / layoutMargins 相对布局及 arrangedSubview 增删；`UISwitch+DSL` 用 `jobs_isOn` 查询状态，并收口开关状态、动画切换、颜色、样式、标题与 on/off 图片。
- `UIView+DSL` 用 `byTranslatesAutoresizingMaskIntoConstraints(...)` 收口 Auto Layout 自动转换开关，上层配置不再散落裸属性赋值。
- `UIContextualAction+DSL` 收口图片、背景色（含 `byBgColor` 兼容名）和标题，`UISwipeActionsConfiguration+DSL` 收口全滑触发开关；两类对象分别由 `jobsMakeContextualAction` / `jobsMakeSwipeActionsConfiguration` 创建。
- `NSMutableParagraphStyle+DSL` 覆盖段落样式常用字段，包括 `byAlignment(...)`、`byParagraphSpacing(...)`、`byParagraphSpacingBefore(...)`、`byFirstLineHeadIndent(...)`、`byHeadIndent(...)`、`byLineSpacing(...)`、`byLineBreakMode(...)`、`byBaseWritingDirection(...)`，供 `jobsMakeParagraphStyle` 闭包内保持点语法链式配置。
- `FSCalendar+DSL` 对 `appearance`、`calendarHeaderView`、`swipeToChooseGesture` 这类子对象提供 block 配置入口，回调内部配置子对象后继续返回主 `FSCalendar`，方便调用方保持一个 `calendar` 中心链。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsOCDSL/JobsOCDSL.h>)
#import <JobsOCDSL/JobsOCDSL.h>
#else
#import "JobsOCDSL.h"
#endif
```

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、依赖关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `CoreMotion`：提供 `CMMotionManager`、传感器数据模型与更新回调类型。
- `JobsBlock`：集中提供 OC Block 类型别名。
- 第三方 DSL 的 Block typedef 统一落在 `JobsBlock`，`JobsOCDSL` 头文件只负责导入并使用，不再本地散落声明。
- `JobsOCDefs`：提供基础宏、枚举、颜色和 `Prop_*` 属性声明宏；`JobsOCDSL` 内属性声明统一使用该宏族。
- `JobsOCProtocols`：提供 DSL 协议边界。
- `JobsOCTimer`：服务 `UILabel+DSL` 数字文本动效的 tick 驱动。
- `CoreText`：服务 `UILabel+DSL` 文字字形路径生成。
- `GKNavigationBar`：服务 OC 侧导航栏全局配置与控制器级全部可写属性、无参数动作、单参数动作 DSL。
- `UIViewController+GKNavigationBarDSL` 的公开入口统一使用 `byGK...` 前缀，明确能力来自 GKNavigationBar，例如 `byGKNavBackgroundColor(...)`、`byGKNavTitleColor(...)`、`byGKHideNavLine()`。
- `byGKNavigationBarBlock(...)` 用于在同一条 `UIViewController` 主链中配置 `gk_navigationBar` 子对象，避免调用方再次散落 `self.gk_navigationBar...`；Block 结束后继续返回原控制器。
- `Masonry`：服务 OC 侧约束链式 DSL。
- `Texture`：服务当前已迁入的 Texture DSL 分类。
- `YTKNetwork`：服务请求、批量请求、链式请求 DSL。
- `ZFPlayer`：服务 OC 侧播放器 DSL，对齐 Swift 项目中的 `BMPlayer+DSL` 职责。
- `HXPhotoPickerObjC`：服务 `HXPhotoView`、`HXPhotoManager`、`HXPhotoConfiguration` 的发帖图片选择链式配置。
- `SDWebImage`：服务 `UIButton`、`UIImageView` 的网络图片链式加载 DSL。
- `JobsModelDSL`：服务 `SDWebImageModel` 等模型对象的链式配置。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、Masonry 链式约束 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UIView+MasonryDSL` 只做公共链式入口，不承接旧 Pod 私有的网格算法、约束动画和 `masonryBlock` 存储。
- `UIView.byRemove()` 只归 `UIView+DSL` 管理并表示移出父视图；Masonry 清空约束使用 `byClearConstraints()`，避免不同 Category 复用同一个 Selector。
- 推荐写法是先调用本层类型 DSL，再调用 `UIView` / `Masonry` 父层 DSL。比如 `UILabel` 先写 `byText`、`byFont`、`byTextAlignment`，最后再写 `byAddTo` 或 `byMakeConstraints`，避免父类方法返回 `UIView` 后丢失 `UILabel` 本层链式能力。

  ```objc
  UILabel *label = UILabel.alloc.init
      .byText(@"Demo")
      .byFont(UIFontSystemFontOfSize(16))
      .byTextAlignment(NSTextAlignmentCenter)
      .addOn(self.view)
      .byAdd(^(MASConstraintMaker *make) {
          make.center.equalTo(self.view);
          make.size.mas_equalTo(CGSizeMake(JobsWidth(200), JobsWidth(20)));
      });
  ```

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、第三方 DSL 对照 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| Swift DSL | OC 侧 DSL | 说明 |
| --- | --- | --- |
| `SnapKit+DSL` | `Masonry/UIView+MasonryDSL` | 约束创建、更新、重建与添加到父视图。 |
| `BMPlayer+DSL` | `ZFPlayer/ZFPlayerController+DSL`、`ZFAVPlayerManager+DSL` | OC 工程使用 `ZFPlayer`，不硬引 Swift-only 的 `BMPlayer`。 |
| `GKNavigationBarSwift+DSL` | `GKNavigationBar/GKNavigationBarConfigure+DSL`、`GKGestureHandleConfigure+DSL` | 全局导航栏背景、标题、返回按钮、间距、状态栏、手势和转场参数配置。 |
| `YTKNetwork+DSL` | `YTKBaseRequest+DSL`、`YTKBatchRequest+DSL`、`YTKChainRequest+DSL` | 请求配置、成功失败回调、启动停止、批量和链式请求，并补齐 `jobs_requests` 等语义访问。 |
| `HXPhotoPicker+DSL` | `HXPhotoPickerObjC/HXPhotoView+DSL`、`HXPhotoManager+DSL`、`HXPhotoConfiguration+DSL` | 发帖图片 / 视频选择视图和配置对象链式化，调用方不再散落写 `manager.configuration.xxx = ...`。 |

- `YTKNetwork`、`GKNavigationBar`、`ZFPlayer`、`Texture` 这些第三方 DSL 所需 Block 类型统一从 `JobsBlock` 取；新增同类 DSL 时先补 `JobsBlock`，再在 `JobsOCDSL` 分类里使用。
- Swift 可以通过参数重载复用 `byBack(...)` 这类方法名；OC 侧不能只靠 Block 返回类型重载，所以图片别名使用 `byBack`，返回样式继续使用 `byBackStyle`，组合式配置使用 `byBackPreset`。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、列表 Block 化 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UITableView+DSL` 已补齐 `byTarget`、`byNumberOfSections`、`byNumberOfRowsInSection`、`cellForRowAt`、`didSelectRowAt`。
- `UICollectionView+DSL` 已补齐 `byTarget`、`byNumberOfSections`、`byNumberOfItemsInSection`、`cellForItemAt`、`didSelectItemAt`。
- 推荐写法仍然是先列表本层属性，再 `UIView` / `UIScrollView` 父层属性，最后 `byAddTo` 进父视图。

  ```objc
  _tableView = jobsMakeTableViewByPlain(^(__kindof UITableView * _Nullable tableView) {
      tableView
          .byTarget(self)
          .byNumberOfRowsInSection(^NSInteger(id  _Nonnull target, UITableView * _Nonnull tv, NSInteger section) {
              return self.dataMutArr.count;
          })
          .cellForRowAt(^__kindof UITableViewCell * _Nonnull(id  _Nonnull target, UITableView * _Nonnull tv, NSIndexPath * _Nonnull indexPath) {
              return [tv dequeueReusableCellWithIdentifier:@"UITableViewCell"] ?: UITableViewCell.alloc.init;
          })
          .didSelectRowAt(^(id  _Nonnull target, UITableView * _Nonnull tv, NSIndexPath * _Nonnull indexPath) {
              [tv deselectRowAtIndexPath:indexPath animated:YES];
          })
          .addOn(self.view)
          .byAdd(^(MASConstraintMaker *make) {
              make.edges.equalTo(self.view);
          });
  });
  ```

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">九、文本视图 DSL <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UITextField+DSL` 继续覆盖单行输入框的文本、占位符、左右视图、键盘和输入视图配置。
- `UITextView+DSL` 覆盖多行输入框的文本、富文本、颜色、字体、对齐、选区、编辑态、数据识别、键盘特征、输入视图和文本容器配置。
- `UITextView+DSL` 不再本地声明 `JobsRetTextView...` Block，统一复用 `JobsBlock` 暴露的 `UITextView` 返回类型。
- `UITextView` 继承自 `UIScrollView`，滚动、回弹、指示器和内容偏移这类父类能力仍然走 `UIScrollView+DSL`，不在 `UITextView+DSL` 里重复定义。
- 推荐链式顺序仍然是先 `UITextView` 本层属性，再接 `UIScrollView` / `UIView` / `Masonry` 父层装配能力。

  ```objc
  _textView = jobsMakeTextView(^(__kindof UITextView * _Nullable textView) {
      textView
          .byText(@"请输入内容")
          .byFont(UIFontSystemFontOfSize(15))
          .byTextCor(UIColor.darkTextColor)
          .byTextContainerInset(UIEdgeInsetsMake(8, 10, 8, 10))
          .byEditable(YES)
          .addOn(self.view)
          .byAdd(^(MASConstraintMaker *make) {
              make.left.right.equalTo(self.view).insets(UIEdgeInsetsMake(0, 16, 0, 16));
              make.top.equalTo(self.view).offset(20);
              make.height.mas_equalTo(120);
          });
  });
  ```

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">十、背景配置 DSL <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UIBackgroundConfiguration+DSL` 覆盖 iOS 14+ 背景配置的自定义视图、背景色、颜色转换器、毛玻璃效果、圆角、边距、描边和图片配置。
- Block 类型统一复用 `JobsBlock` 里已有的 `JobsRetBackgroundConfig...`，不在 `JobsOCDSL` 本地重复声明。
- 推荐先通过系统工厂方法创建配置，再继续链式设置，最后赋给 `UIButtonConfiguration`、`UICollectionViewCell` 或其它支持背景配置的对象。

  ```objc
  UIBackgroundConfiguration *backgroundConfig = UIBackgroundConfiguration.clearConfiguration
      .byBackgroundColor(JobsWhiteColor)
      .byCornerRadius(JobsWidth(8))
      .byStrokeColor(JobsClearColor)
      .byStrokeWidth(0);
  ```

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">十一、按钮配置 DSL <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UIButtonConfiguration+DSL` 覆盖按钮配置的背景、主副标题、图片、指示器与布局属性。
- 配合 `UIButton+UIButtonConfiguration` 新增的 `jobsUpdateButtonConfigurationBy`，可以在按钮链式调用中一次性修改配置对象，外层继续返回 `UIButton`。

  ```objc
  button.jobsUpdateButtonConfigurationBy(^(UIButtonConfiguration *config) {
      config
          .byBaseForegroundColor(JobsWhiteColor)
          .bySubtitleLineBreakMode(NSLineBreakByTruncatingTail)
          .byImagePlacement(NSDirectionalRectEdgeLeading)
          .byTitleLineBreakMode(NSLineBreakByTruncatingTail)
          .bySubtitle(@"subtitle");
  });
  ```

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">十二、SDWebImage 链式 DSL <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `3rd/SDWebImage+DSL` 统一承接 `UIButton+SDWebImage` 和 `UIImageView+SDWebImage` 的链式封装。
- 原来散落在 `JobsBaseUI`、`JobsByOCPods` 里的同名文件只保留兼容 import，不再保留 category 实现，避免 duplicate category 和实现重复。
- `UIButton` 支持 `imageURL(...)`、`placeholderImage(...)`、`options(...)`、`completed(...)`、`progress(...)` 以及普通图片 / 背景图片的状态加载入口。
- `UIImageView` 支持 `imageURL(...)`、`placeholderImage(...)`、`options(...)`、`completed(...)`、`load()`，Block 类型统一由 `JobsBlock+SDWebImage` 管理。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">十三、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UIControl` 事件优先使用 `onJobsTap` / `onJobsChange` / `onJobsEvent`；需要解绑时使用 `offJobsEvent`。`byAddTarget` 仅作 Target-Action 兼容入口保留，不作为调用方新增写法。
- 不把非 DSL 辅助文件迁入本 Pod；如果某个旧 `+DSL` 文件混入了业务辅助能力，需要先拆干净再迁入。
- 修改 `Core`、podspec 或依赖后，需要重新执行 `pod install --no-repo-update` 并检查依赖报告。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">十四、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">14.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

把系统与部分第三方对象的属性配置、对象内子配置和事件绑定组织为类型化 Block 链。它负责实例侧表达，JobsMakes 负责创建，JobsModelDSL 负责模型，具体业务组件仍各自维护行为。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">14.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

创建具体对象 → 使用该类型的 byXxx 配置 → 经宿主级 Block 配置子对象并回到主链 → 绑定事件或执行终止动作。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">14.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 配置返回值应保持可继续调用的具体对象类型；查询和终止动作需要按真实语义区别处理。
- 按钮替换事件、追加事件、长按以及解绑并不等价，重建时必须保留语义。
- 同名分类在不同 Pod 重复实现会造成冲突，先核对真实类型与所属模块。
- 通用 DSL 不应吸收所有业务控件，UIBaseTextFieldDSL 等专用层已有独立依赖边界。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">14.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先选一个实际对象追踪创建、配置和事件，再扩展其他类型；从接口签名与返回类型开始重建，不按名称批量猜实现。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCDSL.h](<./JobsOCDSL.h>)
- [Core/CoreMotion/CMMotionManager+DSL/CMMotionManager+DSL.h](<./Core/CoreMotion/CMMotionManager+DSL/CMMotionManager+DSL.h>)
- [Core/MessageUI/MFMailComposeViewController+DSL/MFMailComposeViewController+DSL.h](<./Core/MessageUI/MFMailComposeViewController+DSL/MFMailComposeViewController+DSL.h>)
- [Core/MessageUI/MFMessageComposeViewController+DSL/MFMessageComposeViewController+DSL.h](<./Core/MessageUI/MFMessageComposeViewController+DSL/MFMessageComposeViewController+DSL.h>)
- [Core/PDFKit/PDFView+DSL/PDFView+DSL.h](<./Core/PDFKit/PDFView+DSL/PDFView+DSL.h>)

依赖与编译入口：[JobsOCDSL.podspec](<./JobsOCDSL.podspec>)。其中根级依赖声明包括 `JobsMakes`、`JobsBlock`、`JobsModelDSL`、`JobsOCDefs`、`JobsOCProtocols`、`JobsOCRuntimeKits`、`JobsOCTimer`、`GKNavigationBar`、`Masonry`、`Texture`、`ZFPlayer`、`MJRefresh`、`YTKNetwork`、`FSCalendar`、`ReactiveObjC`、`HXPhotoPickerObjC`、`SDWebImage`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-20" data-jobs-toc="v2">十五、数字文本动画的取消与输入边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`UILabel.byStopAnimatedTextNumber()` 支持尚未开始和重复停止。保存的 start/stop Block 在 label 释放后返回 nil，晚到的 tick 验证宿主存活及运行 generation；取消或重启后的旧任务不能修改新值。

起点、步长与目标解析要求有限数值。非有限或非正 duration 按立即完成处理；非有限或非正 minimumInterval 使用 1/60 秒。tick 数量计算避免整数溢出，整数展示不对超出 long long 范围的 double 调用 llround；小数展示最多保留 16 位。无法解析的目标文本按普通文字展示。

独立回归源码位于 `Tests/JobsOCDSLAnimatedNumberStabilityTests/`，覆盖未启动停止、Block 逃逸后释放、NaN/Infinity 和取消旧任务后立即展示新值。在 XCTest 宿主运行行为断言，Pod 编译仅验证接口与装配。

UILabel 的组合显示动作（背景图、文字追加、描边变换及字体适配）也在弱宿主释放后返回 nil，避免执行空的二级 DSL Block。此行为与单属性 setter 的 nil 接收者语义一致。

`weak_target` 使用既有 Jobs 零化弱关联容器；getter / setter 共用全局 selector key，四个 owned provider 保持相同 ABI，不依赖 category 加载顺序。设为外部目标不会延长其生命，目标释放后 getter 返回 nil；设为自身不形成自持有环，也不再通过 getter 自动关联自身。泛用手势 `byTarget` / `target` 的既有 API 保持。UIView 的 8 类懒加载手势从共享零化弱 key 取显式目标，未设置时默认绑定自身；自身与外部目标均只交给 UIKit 原生 target/action 和弱 delegate，工厂不再自动写入泛用 `target` metadata。控制器强持 view 再把控制器设为弱目标时，不应通过手势反向保活控制器；需要独立 metadata 的调用方仍可显式使用泛用 `byTarget`。既有 UIKit suite 保留默认自身释放及 weak_target 零化断言，并以真实 controller / view 的 tap、pan 各 100 次循环验证 owner、view 与手势释放、真实公共 `GestureActionBy` 安装链与已编译 OCDSL native provider 的两类保存回调、原生 handler 执行及迟到回调无额外事件。OCDSL native ActionBy 不再把手势自身写入 metadata，既有显式 `byTarget` 不被覆盖；泛用 getter / setter / addAction / removeAction 的 ABI 保持。UIView 的 `addGR` 及 8 个 `addXxxGR` 保存动作在 view 释放后返回 nil，不调用 nil DSL Block；同一真实 UIKit suite 覆盖 9 个迟到 getter、owner 释放与回调次数为零。Bits 菜单同样采用原生 target/action 消除持有环。相关真实断言在 JobsByOCPods 既有 UIKit suite；验证结果见本 README 统一验收记录。

## <span id="jobs-toc-heading-21" data-jobs-toc="v2">十六、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 188 | 188 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 11 | 11 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十七、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCDSL
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsOCDSL --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
