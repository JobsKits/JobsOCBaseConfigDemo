# [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 工程项目框架配置方案@JobsKits

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、基础原则](#jobs-toc-heading-2)
  - [1.1、0 / 1 入参功能方法 Block 化](#oc-block)
  - [1.2、调用处到底带不带括号？](#oc-call-shape)
  - [1.3、OC 代码片段速查表](#oc-snippets)
    - [1.3.1、声明、回调与数据](#jobs-toc-heading-6)
    - [1.3.2、页面、控件与事件](#jobs-toc-heading-7)
    - [1.3.3、列表、滚动与联动](#jobs-toc-heading-8)
    - [1.3.4、启动、服务与设备](#jobs-toc-heading-9)
- [二、UI 创建与装配顺序](#oc-mount)
  - [2.1、标准流程](#jobs-toc-heading-11)
  - [2.2、UILabel 示例](#jobs-toc-heading-12)
  - [2.3、frame 依赖效果](#jobs-toc-heading-13)
- [三、继承链调用顺序](#jobs-toc-heading-14)
  - [3.1、配置子模型后继续写主对象](#oc-model)
- [四、UITableView / UICollectionView 的两种写法](#oc-lists)
  - [4.1、正式协议与 Cell 复用](#jobs-toc-heading-17)
  - [4.2、Block 代理与传统协议怎样配合](#jobs-toc-heading-18)
- [五、与 Swift 侧对照](#jobs-toc-heading-19)
- [六、快速 UI DSL 全配置](#oc-ui-examples)
  - [6.1、书写约定](#jobs-toc-heading-21)
  - [6.2、UILabel、数字动画和滚动文字](#oc-label)
  - [6.3、UIButton](#jobs-toc-heading-23)
  - [6.4、UITextField](#jobs-toc-heading-24)
  - [6.5、UITextView](#jobs-toc-heading-25)
  - [6.6、UIImageView](#jobs-toc-heading-26)
  - [6.7、UITableView](#jobs-toc-heading-27)
  - [6.8、UICollectionView](#jobs-toc-heading-28)
  - [6.9、UISwitch 与 UISegmentedControl](#jobs-toc-heading-29)
  - [6.10、键盘避让](#oc-keyboard)
- [七、成熟工程总览](#jobs-toc-heading-31)
  - [7.1、工程基线](#jobs-toc-heading-32)
  - [7.2、目录职责](#jobs-toc-heading-33)
  - [7.3、分层关系](#jobs-toc-heading-34)
  - [7.4、权威源与所有权](#jobs-toc-heading-35)
- [八、启动、根容器与全局 UI](#jobs-toc-heading-36)
  - [8.1、启动链路](#oc-launch)
  - [8.2、根列表与导航](#jobs-toc-heading-38)
    - [8.2.1、统一搜索组件与宿主边界](#native-unified-searcher)
  - [8.3、全局主题、骨架屏与页面生命周期](#oc-theme)
  - [8.4、页面标准骨架](#oc-page)
  - [8.5、动态时钟入口图标](#oc-clock)
  - [8.6、Debug 调试面板与环境配置](#oc-debug)
- [九、本地 Pod、主工程集成与外部依赖治理](#jobs-toc-heading-44)
  - [9.1、新工程的本地 Pod 目录](#jobs-toc-heading-45)
  - [9.2、Podspec 职责](#jobs-toc-heading-46)
  - [9.3、依赖方向与调用边界](#jobs-toc-heading-47)
  - [9.4、老工程的直接集成与模块对应](#oc-modules)
- [十、资源、多语言、隐私与 Widget](#jobs-toc-heading-49)
  - [10.1、资源与多语言](#jobs-toc-heading-50)
  - [10.2、权限、Entitlements 与隐私](#jobs-toc-heading-51)
  - [10.3、Widget Extension 与 App Group](#jobs-toc-heading-52)
- [十一、网络、媒体、工具链与 CI](#jobs-toc-heading-53)
  - [11.1、网络、数据、日志与生命周期](#oc-services)
    - [11.1.1、请求的先后关系与取消](#jobs-toc-heading-55)
    - [11.1.2、计时器、作用域与复用](#oc-timer)
    - [11.1.3、下拉刷新、上拉加载与动画替换](#oc-refresh)
  - [11.2、依赖图、CodeGraph 与 CI](#jobs-toc-heading-58)
- [十二、新项目落地清单](#jobs-toc-heading-59)
  - [12.1、工程与启动](#jobs-toc-heading-60)
  - [12.2、Pod、组件与业务](#jobs-toc-heading-61)
  - [12.3、资源、测试与交付](#jobs-toc-heading-62)
- [十三、验证、风险与持续维护](#jobs-toc-heading-63)
  - [13.1、低副作用静态检查](#jobs-toc-heading-64)
  - [13.2、按风险升级验证](#jobs-toc-heading-65)
  - [13.3、风险与文档防漂移](#jobs-toc-heading-66)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：837（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

> 这套方案用同一组 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 示例说明两种接法。新工程 `JobsOCBaseConfigDemo@ByPods` 用本地 [**CocoaPods**](https://cocoapods.org/) 组件，老工程 `JobsBaseConfig@JobsOCBaseConfigDemo` 把对应源码编入主工程。两个宿主都从 `JobsOCBaseConfigDemo.xcworkspace` 打开。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、基础原则 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

从 [**Xcode**](https://developer.apple.com/xcode) 代码片段入手时，先看接收者和返回类型。`button.jobsResetBtnBgCor(color)` 后还能配按钮，`button.addOn(parent)` 后要按 `UIView` 继续写。`JobsTimer` 的 `timer.start()` 返回 `void`，这一行到此结束。

直接查[OC 代码片段速查表](#oc-snippets)，按使用场景定位快捷词、对应的封装和宿主示例。

以工程中实际编入目标的实现、公开头和 `JobsBlock` 签名为准。新工程在 `JobsByPods/` 对照各库 `*.podspec` 的导出范围，老工程在 `Libs/` 和应用内的模型目录核对聚合头、文件引用和目标成员。再看宿主用例、`Podfile.deps`、`Podfile` 与构建阶段。README、本文和代码片段都跟随这些入口更新。

- 扫描和修改边界：

  - 可以维护的范围包括宿主、主工程基础层和本地 Pod 中 Jobs 自建或已明确接管的源码与文档。
  - 默认排除：根目录 `Pods/`、`Libs/PodsManual/`、`Libs/🔨Manual_Add_ThirdParty（按需引入）/`、`JobsByPods/ManualByOCPods@Pods/`、供应商源码、生成物、构建缓存和所有权不明文件。
  - 生成物只由对应流程刷新，不手工修改 Pods 工程、`Podfile.lock`、依赖图谱或构建产物。

用 `jobsMakeXxx` 或 `initByXxx` 创建对象，在 `JobsOCDSL` / `JobsModelDSL` 里配置属性，由 `UIView+DSL` 负责父子关系，`UIView+MasonryDSL` 负责约束。依赖真实 `frame` 的效果留到布局之后。

- 使用 [**UIKit**](https://developer.apple.com/documentation/uikit) 的公开分类时由对应聚合头引入，不穿透到 Pod 的 `Support` 或其他模块的私有目录。
- `JobsMakes.h` 提供通用工厂。按钮和表格的便捷工厂分别在 `UIButton+SimplyMake` 和 `UITableView+Extra`，由 `JobsByOCPods.h` 统一引入。
- [**Apple**](https://www.apple.com/) 系统类的无参构造统一进入 `jobsMakeType(config Block)`；带参初始化器由真实类型的类级 Block DSL 承接，例如 `NSUserActivity.initByActivityType(activityType)`，原生 `new` / `alloc-init` 只留在工厂底层。
- Block 内部优先使用 `JobsOCDSL` / `JobsModelDSL` 点语法链式赋值。
- 实例生成后，属性、无参实例方法和单参实例方法统一使用返回当前具体类型的 `byXxx(...)`，查询与明确终止动作除外。
- 链式调用先写当前类本层能力，再写父类公共能力。
- 加到父视图必须早于 [**Masonry**](https://github.com/SnapKit/Masonry) 约束。
- 真正依赖尺寸的绘制在布局回调里按最新 `bounds` 计算。只添加一次约束，复用或旋转时不重装相同约束。
- `byRemove()` 移出父视图，`byClearConstraints()` 清空当前视图的 Masonry 约束。新工程 `JobsNavigationTransitionMgr` 的 `byRemoveFromSuperviewForNavigation()` 位于 `Support`，业务不导入这个私有分类。

### 1.1、<span id="oc-block">0 / 1 入参功能方法 Block 化</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 覆盖 OC 新工程 Jobs 自建 Pod、应用层与所有 Demo，并同步 OC 老工程集成在主工程中的 Jobs 对应功能。继续排除 `Pods/`、`ManualByOCPods@Pods/`、生成代码、第三方和所有权不明文件。
- Jobs 自定义的 0 / 1 入参普通功能方法统一改为无参 getter 返回 Block：`object.action()` 或 `object.action(value)`。原方法体完整迁入 Block，入参、返回类型、默认值、副作用顺序和异常边界不变。
- 系统生命周期、协议 / delegate / dataSource、属性访问器、Target-Action、通知 selector、KVC / KVO、Runtime / swizzle 等固定 ABI 保留原 selector 薄 trampoline，功能内核迁入不冲突的 `jobsXxx` Block 门面。`dealloc`、`+load`、`+initialize` 和 `init` / `new` / `alloc` / `copy` 方法族不搬入捕获 `self` 的 Block。
- 属性、协议和跨模块公开 getter 必须保留原 selector 与原返回类型，另设 `jobsXxx` Block 门面；协议声明与实现不得一边返回 Block、一边返回对象或标量。
- 固定 ABI trampoline 不能用 `self.jobsXxx` 虚调用取门面，必须通过 `JobsBlockInstanceMethodIMP` / `JobsBlockClassMethodIMP` 绑定定义类 IMP 后同步执行 Block；Runtime helper 同时兼容 `NSObject` 与 `NSProxy` 根类体系。这样子类 Block 中的 `[super loadView]` / `[super viewDidLoad]` 进入父类 trampoline 时，不会动态派发回子类造成递归和栈溢出。
- Block 捕获实例统一使用 `@jobs_weakify(self)` / `@jobs_strongify(self)`，并由头文件以 `__has_include` 双通道导入 `JobsDefines.h`。所有 Block typedef 统一收在 `JobsBlock`，按“返回类型 + 入参类型”去重。
- 宏头的双通道导入写在对应 `.h` 的导入区。片段若包含属性、声明和实现，先按注释拆到各自位置，`.m` / `.mm` 只导入同名头。
- 上层功能代码不直接写 `receiver.property = value`。缺少入口时先在属性真实宿主补返回当前具体类型的 `byXxx` / `jobsSetXxx` Block，再回到调用方使用点语法；属性 setter / DSL 内核、结构体字段和固定 ABI 是明确边界，不做表面替换。
- 懒加载、工厂与 Model 装配遵守“一镜到底”：主接收者只在链首出现一次，子模型通过 `byTextModelBlock(...)` / `bySubTextModelBlock(...)` 等真实宿主入口进入后再回到主链。DSL 参数内嵌 `jobsMakeXxx(...)` 时只有“工厂 + DSL”两层右括号，续链使用 `})).byNext(...)`，终止使用 `}));`。
- `dealloc` 不调用会注册弱引用的 Block 门面；可能为 `nil` 的接收者必须先守卫再执行 Block，保持迁移前 Objective-C 向 `nil` 发消息的安全语义。
- 验收必须同时完成：功能 API 审计无遗漏、Block typedef 覆盖 `unmatched=0`、显式 `weakSelf` / `strongSelf` 反扫只剩 `JobsBlock` 底层例外，以及 OC 新、老 App workspace 的 Debug 模拟器构建均通过。构建后还必须安装并冷启动两个 App 到根页面，确认生命周期无重入、无 `EXC_BAD_ACCESS` / 栈溢出；不能只以 `BUILD SUCCEEDED` 作为运行时改造的最终依据。

### 1.2、<span id="oc-call-shape">调用处到底带不带括号？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 声明或场景 | 调用 | 结果 |
| --- | --- | --- |
| 只读属性 | `toggle.jobs_isOn` | `BOOL`。直接取开关值 |
| 返回 Block 的方法 | `segments.jobs_selectedSegmentIndex()` | 执行后得到 `NSInteger`。省去 `()` 取得的是 Block |
| 类级 Block | `JobsTimerMgr.shared()` | 得到管理器实例。调试面板的 `JobsDebugPanelManager.sharedPanel` 则是类属性 |
| 写入并继续配置 | `segments.bySelectedSegmentIndex(0)` | 返回分段控件，可接 `bySelectedSegmentTintColor(...)` |
| 有业务返回值 | `JobsTimerMgr.shared().pause(identifier)` | `BOOL`。需要继续配管理器时用 `byPause(identifier)` |
| 多参数固定方法 | `[manager stopAndRemove:identifier expectedTimer:timer]` | 返回是否真的移除了该实例 |

消息发给 `nil` 和调用空 Block 是两回事。可选接收者先保存到局部变量并判空，再取 Block 调用。`@jobs_weakify(self)` 仅解除持有关系，`@jobs_strongify(self)` 之后仍需按返回类型处理宿主已释放的分支。

### 1.3、<span id="oc-snippets">OC 代码片段速查表</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

下表按 [**Xcode**](https://developer.apple.com/xcode) 的 `Completion Shortcut` 原样列出 62 个快捷词，保留大小写。每个快捷词单独输入。展开后先看注释，拆分头文件、属性、实现和调用，按页面替换占位符。表中只标主要入口。Jobs 自建模块在新工程看本地 Pod，在老工程看主目标中的聚合头，位置见[模块对应](#oc-modules)。

#### <span id="jobs-toc-heading-6" data-jobs-toc="v2">1.3.1、声明、回调与数据 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 快捷词 | 用在什么地方 | 对应入口 |
| --- | --- | --- |
| `im`、`iif` | 分别插入头文件引用和条件判断 | `#import`、`if` |
| `Jobs@available`、`JobsOCDevice` | 前者按 API 的最低可用版本填写占位符，后者在编译时区分模拟器和设备 | `@available`、`TargetConditionals.h` |
| `Jobs@FunctionalBlock`、`Jobs@FixedABIBlock` | 普通功能返回 Block。系统、协议等固定选择子保留原签名 | [Block 调用规则](#oc-block)、`JobsBlock`、`JobsDefines.h` |
| `Jobs@CategoryProperties`、`Jobs@Runtime` | 分类分别存储值、对象和 Block。需要直接调用父类布局实现时再用后一项 | `JobsKey`、关联对象、`objc/runtime.h` |
| `Jobs@NSNotification`、`JobsMainQuene` | 注册和发布通知，或把一段回调异步发到主队列 | `NSObject+Notification`、`dispatch_async` |
| `JobsOCModelDSL`、`Jobs@DataAnalysis` | 组装主副标题模型，或从字典、数组映射模型 | [模型链](#oc-model)、`MJExtension` |

#### <span id="jobs-toc-heading-7" data-jobs-toc="v2">1.3.2、页面、控件与事件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 快捷词 | 用在什么地方 | 对应入口 |
| --- | --- | --- |
| `Jobs@UIVC`、`Jobs@GKNavTitle.MainSubtitle` | 搭建控制器，按需加双行导航标题 | [页面骨架](#oc-page)、`GKCustomNavigationBarExtra` |
| `Jobs@UIView`、`JobsOCDSLUI` | 自定义视图的模型绑定和尺寸计算，或配置常用控件 | [工厂与约束](#oc-mount)、[控件配置](#oc-ui-examples) |
| `Jobs@Btn` | 普通按钮、状态图文、点按和倒计时按钮 | `JobsByOCPods`、`UIButton+UIControlState` |
| `Jobs@UITextField`<br>`Jobs@UITextFieldDelegate`<br>`Jobs@UITextView` | 单行输入、单行编辑代理、多行富文本和链接。代理片段将单范围回调和 iOS 26 的多范围回调交给同一处校验，结束编辑时统一回填 | `UITextField`、`UITextView` 及其代理 |
| `Jobs@TextField`、`Jobs@ZYTextField` | 生日选择确认后回填，或给搜索框装配左右视图 | `JobsBaseUI` 的 `JobsTextField` 与 `ZYTextField`。前者还用 `BRPickerViewExtra` |
| `Jobs@Keyboard`、`jobsOCSearcher` | 设置输入避让和退出清理，或接入搜索推荐、历史与结果 | [键盘管理器](#oc-keyboard)、[搜索组件](#native-unified-searcher) |
| `jobsOCNumberStepper` | 配置整数输入、加减按钮与上下限 | 新 `JobsOCNumberStepperHeader.h`，老 `JobsOCNumberStepper.h` |
| `JobsOCGraphicCaptchaFiveGroups` | 五类字符池的两两、三三、四四与全部混合 | `JobsOCGraphicCaptchaHeader.h` |
| `Jobs@Gesture`、`Jobs@ViewGesture` | 在手势对象上传入点按回调，或从视图配置点按、长按 | `UIGestureRecognizer+Extra`、`UIView+Gesture` |
| `Jobs@ViewPop` | 在当前页面的窗口展示手动关闭或定时关闭的弹层 | `TFPopupExtra` |
| `JobsOCTheme`、`JobsOCSkeleton` | 绑定语义色和图层刷新，或处理加载期间的占位与复用 | [主题与骨架屏](#oc-theme)、`JobsDefines.h`、`JobsOCSkeletonView.h` |
| `Jobs@RichText`、`JobsOCUILabelScrolling` | 按文本段配置富文本，或在内容溢出时滚动 | `JobsRichTextUtils`、[滚动文字](#oc-label) |
| `Jobs@Iconfont`、`JobsImageRotation` | 图标字体、远程图占位和缓存，或旋转图片与时钟图标 | 新 `JobsIconfontHeader.h`，老 `JobsIconfont.h`。[旋转与时钟](#oc-clock)用 `JobsImageRotation.h` |

#### <span id="jobs-toc-heading-8" data-jobs-toc="v2">1.3.3、列表、滚动与联动 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 快捷词 | 用在什么地方 | 对应入口 |
| --- | --- | --- |
| `Jobs@UITableView`、`Jobs@UITableViewCell` | 生成表格和对应行，注册、复用、计算行高 | [列表协议](#oc-lists)、`DemoRowCell` |
| `Jobs@ViewForHeaderAndFooterInSection`<br>`Jobs@ViewForHeaderInSection` | 先建分组头尾视图，再注册并实现分组头回调 | 两者共用 `DemoHeaderFooterView` |
| `Jobs@UICollectionView`<br>`Jobs@UICollectionViewCell`<br>`Jobs@UICollectionViewHeaderAndFooterView` | 生成集合、网格单元和分组补充视图 | `DemoGridCell`、`DemoSectionView` 与对应复用标识 |
| `Jobs@UIScrollViewDelegate`、`JobsOCRefresher` | 选取滚动回调，或给列表挂载刷新动作和动画 | `UIScrollViewDelegate`、[刷新组件](#oc-refresh) |
| `Jobs@JXCategoryView.Normal`、`Jobs@JXCategoryView.style` | 标题与内容页联动，或下拉放大头图 | `JXCategoryViewExtra`。后一项还引用宿主 Demo 的头视图与子页面 |
| `JobsOCCallKit` | 由宿主验证本地邀请、上报来电，按 UUID 和 `JobsOCCallEndReason` 结束通话 | `JobsOCCallCenter`、`JobsOCCallHost`、`JobsOCIncomingCall`。推送注册默认关闭，真实来电配置见[接入说明](../../.项目相关报告/App骨架功能盘点.md#oc-voip) |
| `JobsOCExcel` | 用行列模型组表并设置冻结范围 | `JobsOCExcel.h` 中的列模型、行模型和 `JobsOCExcelView` |

#### <span id="jobs-toc-heading-9" data-jobs-toc="v2">1.3.4、启动、服务与设备 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 快捷词 | 用在什么地方 | 对应入口 |
| --- | --- | --- |
| `JobsOCDeviceGuard` | 读取设备检测报告，按业务决定是否限制操作 | `JobsOCDeviceGuard.h` |
| `JobsOCDeviceLaunchGate`、`JobsOCDeviceLaunchScene` | 分别放进进程启动与窗口连接回调，先判定，再选择根页面 | [启动链路](#oc-launch)、宿主 `JobsOCDeviceGuardLaunchGate.h` |
| `JobsOCSplash`、`JobsDebugPanel` | 恢复开屏预加载并展示，或配置调试环境与动作 | `JobsOCSplash.h`、[调试面板](#oc-debug) |
| `Jobs@API`、`Jobs@YTKNetwork` | 定义请求子类，或发起单个、并行和接力请求 | `JobsAPIs.h` 的 `JobsBaseApi`、`YTKNetworkExtra` 与[宿主请求示例](#oc-services) |
| `jobsOCWebSocket` | 连接、接收消息、处理状态和断开 | `JobsOCWebSocket.h` |
| `JobsTimer`、`JobsTimerMgr` | 单个计时器的启停，或按页面管理多个任务 | [计时与作用域](#oc-timer)、`JobsOCTimer.h`、`JobsOCTimerMgr.h` |
| `Jobs@CP` | 从相册或相机取图，先检查宿主用途说明 | `NSObject+HXPhotoPicker.h`。新 `JobsOCMediaSourceSheet.h`，老 `JobsOCMediaSourceSheetViewController.h` |
| `Jobs@CoreMotionOC`、`JobsScreenCapture` | 设备传感器更新和停止，或观察、保存截屏与保护敏感区域 | `JobsOCDSL` 的 `CMMotionManager+DSL`、`JobsScreenCapture.h` |
| `Jobs@PDF` | 从应用资源读取文档，配置缩放和显示模式 | `PDFKit`、`jobsMakePDFView`、`PDFView+DSL` |

`DemoRowCell`、`DemoGridCell`、`DemoSectionView`、`DemoHeaderFooterView` 是配套片段定义的类。复制到已有业务时，类名、注册标识、出队标识要一起改。网络示例的 `GetCustomerContactApi`、`GetImageApi`、`GetUserInfoApi` 和 `JobsYTKDemoService` 则来自两套宿主各自的 `Demo@探究猿题库网络框架（YTKNetwork）/Api/`。

## 二、<span id="oc-mount">UI 创建与装配顺序</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">2.1、标准流程 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 先按创建参数选工厂。`jobsMakeLabel`、`jobsMakeButton`、`jobsMakeTextView`、`jobsMakeTextField` 和 `jobsMakeTableViewByPlain` 提供配置 Block。集合视图优先使用 `UICollectionView.initByLayout(layout)`，让非空布局直接进入初始化器。
- 再写当前类型的配置。例如 `UILabel` 先写 `byText`、`byFont`、`byTextAlignment`、`byNumberOfLines`，然后接 `UIView` 的 `byBgColor`、`byAlpha`、`byCornerRadius`。
- 用 `addOn(parent)` 加入父视图后再部署约束。`byAdd` 会把 Block 复制到视图的 `masonryBlock` 并立即执行。Block 里如果要长期引用宿主，务必弱捕获。仅需执行一次且无须保存时可改用 `byOn`。
- 需要读取真实尺寸时，在所属窗口完成布局后再处理渐变、阴影路径、局部切角或动画初始位置。

| `UIView+MasonryDSL` 入口 | 行为与适用时机 |
| --- | --- |
| `addOn(parent).byAdd(block)` | 挂到父视图，保存首次约束并调用 `on()`。每次调用都会添加约束 |
| `addOn(parent).byOn(block)` | 直接调用 `mas_makeConstraints`，不保存该 Block |
| `byAddTo(parent, block)` | 兼容的组合入口。必要时加入父视图，有 Block 时创建约束并刷新，不保存该 Block |
| `byUpdate(block)` / `byRemake(block)` | 前者更新已有约束的常量，后者重建关系。两者都不重写已保存的 `masonryBlock` |
| `byClearConstraints()` / `setMasonryBy(nil)` | 前者以空 Block 重建约束，后者清除保存的 Block。`byClearConstraints()` 返回 `id`，要清除两者时在原视图上分两次调用 |

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">2.2、`UILabel` 示例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在 Cell 的 `titleLab` 懒加载 getter 中使用。`titleLab` 由 `Prop_strong() UILabel *titleLab;` 持有。

```objc
@jobs_weakify(self)
_titleLab = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
    @jobs_strongify(self)
    if (!self) {
        return;
    }
    @jobs_weakify(self)
    label
        .byText(@"标题".jobsTr())
        .byFont(UIFontWeightBoldSize(16))
        .byTextCor(JobsLabelColor)
        .byTextAlignment(NSTextAlignmentCenter)
        .byNumberOfLines(1)
        .byBgColor(JobsClearColor)
        .addOn(self.contentView)
        .byAdd(^(MASConstraintMaker *make) {
            @jobs_strongify(self)
            if (!self) {
                return;
            }
            make.edges.equalTo(self.contentView).insets(UIEdgeInsetsMake(8, 12, 8, 12));
        });
});
```

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">2.3、frame 依赖效果 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先在懒加载中布置角标，再在 Cell 的布局回调中校准半径。初始尺寸已知时先给出对应圆角。

```objc
_badgeView = jobsMakeView(^(__kindof UIView * _Nullable view) {
    view
        .byBgColor(JobsSystemRedColor)
        .byCornerRadius(9)
        .addOn(self.contentView)
        .byOn(^(MASConstraintMaker *make) {
            make.right.top.equalTo(self.contentView);
            make.size.mas_equalTo(CGSizeMake(18, 18));
        });
});
```

```objc
-(void)layoutSubviews {
    [super layoutSubviews];
    UIView *badge = _badgeView;
    if (!badge) {
        return;
    }
    CGSize size = badge.bounds.size;
    badge.byCornerRadius(MIN(size.width, size.height) * 0.5);
}
```

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">三、继承链调用顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 子类 DSL 必须优先调用，父类 DSL 靠后调用。
- 如果先调用父类 DSL，返回值可能收口为 `UIView`，后面就无法继续调用 `UILabel`、`UIButton`、`UITextField` 等本层方法。
- 公共属性只放在父类 DSL，子类特有属性只放在子类 DSL，不通过重复定义解决链式顺序问题。

```objc
label
    .byText(@"先 UILabel".jobsTr())
    .byFont(UIFontWeightRegularSize(15))
    .byTextAlignment(NSTextAlignmentCenter)
    .byBgColor(JobsClearColor)
    .addOn(self.view)
    .byOn(^(MASConstraintMaker *make) {
        make.center.equalTo(self.view);
    });
```

### 3.1、<span id="oc-model">配置子模型后继续写主对象</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

以首页 `ViewController@1.m` 的导航标题为例。`byTextModelBlock` 和 `bySubTextModelBlock` 进入两个独立的 `UITextModel`，回到 `UIViewModel` 后继续设置导航背景。两个工程都使用 `JobsModelDSL.h`，老工程对应头在 `JobsOCBaseConfigDemo/业务逻辑/Common/JobsModel/`。

```objc
UIViewModel *model = jobsMakeViewModel(^(__kindof UIViewModel *item) {
    item
        .byTextModelBlock(^(__kindof UITextModel *title) {
            title.byText(@"功能实验室".jobsTr())
                .byTextCor(JobsLabelColor)
                .byFont(UIFontWeightBoldSize(16));
        })
        .bySubTextModelBlock(^(__kindof UITextModel *subtitle) {
            subtitle.byText(@"搜索".jobsTr())
                .byTextCor(JobsSecondaryLabelColor)
                .byFont(UIFontWeightRegularSize(12));
        })
        .byNavBgCor(JobsSystemBackgroundColor);
});
```

页面已有 `self.viewModel` 时，在它上面继续这条链即可。接收者是 `UITableViewCell` 时，按同一个思路用 `byTextLabel`、`byDetailTextLabel`、`byCellImageView`、`byContentView`。子控件是否存在取决于 Cell 的样式。

## 四、<span id="oc-lists">`UITableView` / `UICollectionView` 的两种写法</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">4.1、正式协议与 Cell 复用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsOCMediaGridMenuVC.m` 使用 `byRegisterCellOnID`，`JobsButtonCoverCollectionCellDemoVC.m` 使用 `initByLayout`。以下节选假设宿主已遵循对应的数据源和代理协议，`self.dataMutArr` 为字符串数组，`self.flowLayout` 是已配置的布局对象。先注册，再用同一标识和回调交来的列表取 Cell，避免在数据源回调里重入懒加载 getter。

```objc
_tableView = jobsMakeTableViewByPlain(^(__kindof UITableView * _Nullable tableView) {
    tableView
        .byRowHeight(56)
        .bySeparatorStyle(UITableViewCellSeparatorStyleSingleLine)
        .byRegisterCellOnID(UITableViewCell.class, @"TitleCell")
        .byDelegate(self)
        .byDataSource(self)
        .addOn(self.view)
        .byOn(^(MASConstraintMaker *make) {
            make.edges.equalTo(self.view);
        });
});
```

```objc
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataMutArr.count;
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TitleCell"
                                                            forIndexPath:indexPath];
    NSString *title = self.dataMutArr[indexPath.row];
    return cell
        .byTextLabel(^(__kindof UILabel *label) {
            label.byText(title)
                .byTextCor(JobsLabelColor);
        })
        .byAccessoryType(UITableViewCellAccessoryDisclosureIndicator);
}
```

集合视图的 `registerCollectionViewCellClass_(cls, reuseID)` 直接使用传入的标识。没有末尾下划线的 `registerCollectionViewCellClass(cls, salt)` 会把类名和盐值拼到一起，不能与前者混用标识。

```objc
_collectionView = UICollectionView.initByLayout(self.flowLayout)
    .registerCollectionViewCellClass_(UICollectionViewCell.class, @"TileCell")
    .byBackgroundView(nil)
    .byDelegate(self)
    .byDataSource(self)
    .addOn(self.view)
    .byOn(^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    });
```

```objc
-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataMutArr.count;
}

-(UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TileCell"
                                                                          forIndexPath:indexPath];
    return cell.byAccessibilityElement(YES)
        .byAccessibilityValue(self.dataMutArr[indexPath.item])
        .byBgColor(indexPath.item % 2 ? JobsSecondarySystemBackgroundColor : JobsTertiarySystemBackgroundColor);
}
```

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">4.2、Block 代理与传统协议怎样配合 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`UITableView+DSL.m` 和 `UICollectionView+DSL.m` 分别用代理对象保存回调。两端的列表都支持 `byTarget`、`byNumberOfSections`。表格另有 `byNumberOfRowsInSection`、`cellForRowAt`、`didSelectRowAt`，集合另有 `byNumberOfItemsInSection`、`cellForItemAt`、`didSelectItemAt`。

- `byTarget(self)` 对目标是弱引用，回调本身会被复制。在回调内直接引用 `self` 仍会形成持有环。第六节用回调参数取数据，目标失效时代理可能把自身作为 `target` 传入，取值前先验证类型。
- 代理已实现的选择子先交给代理处理。没提供分组数时返回 1，没提供行数或项目数时返回 0。不要只配 `byTarget` 就期待协议里的数量方法接管。
- 需要同时使用两套能力时，将 `byDelegate` 和 `byDataSource` 放在最后一个列表 Block 之后。当前安装函数会把转发对象本身传回这两个入口，可能使备用转发目标指向自身。页面只用正式协议时，按 4.1 省略整组 Block 配置。
- 表格或集合的专属配置放在 `byAlwaysBounceVertical`、`byKeyboardDismissMode` 等 `UIScrollView` 配置之前。滚动配置返回的是 `UIScrollView`，后面不能再调用 `byTarget`。

## <span id="jobs-toc-heading-19" data-jobs-toc="v2">五、与 <u>[**Swift**](https://www.swift.org/)</u> 侧对照 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| Swift 侧 | OC 侧 | 说明 |
| --- | --- | --- |
| `UILabel()` / `UIButton.sys()` | `jobsMakeLabel` / `jobsMakeButton` | OC 侧由 `jobsMakeXxx` 创建对象，在配置 Block 里完成装配。 |
| `JobsSwiftDSL` / `JobsByUIKit` | `JobsOCDSL` / `JobsByOCPods` | 系统属性、控件分类与事件按真实类型选择入口。 |
| [**SnapKit**](https://github.com/SnapKit/SnapKit) / `byAddTo` | Masonry / `addOn` + `byAdd` | 先加入父视图，再设约束。OC 的 `byAdd` 保存布局 Block。 |
| Swift Model DSL | `JobsModelDSL` | 配置 `JobsLocationModel`、`UIButtonModel`、`UITextModel` 等模型。 |
| 列表闭包 | `byTarget` 与列表 Block | 分组、数量、复用和选择回调见[列表代理](#oc-lists)。两侧按各自的参数顺序调用。 |

## 六、<span id="oc-ui-examples">快速 UI DSL 全配置</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">6.1、书写约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 所有 UI 配置优先使用 `jobsMakeXxx` + `JobsOCDSL` / `JobsModelDSL` 点语法链式写法。
- 点语法以行为最小单位提行书写，方便复制后按行删除或注释。
- 跟在某一行 DSL 后面的说明统一用两根双斜杠 `//`；单独成行的说明统一用三根双斜杠 `///`。
- 颗粒度要细：标题、颜色、字体、图片、状态、事件、装配、约束分别独立成行，不合并表达。
- 同一 DSL 同时存在单参数和二参数写法时，默认首选单参数写法；二参数写法只用于 `UIControlStateSelected`、`UIControlStateDisabled`、`UIControlStateHighlighted` 等非默认状态差异。
- 以下均为懒加载 getter 中的片段，先声明对应的 `Prop_strong()` 属性。`self.contentView` 指 Cell 的内容区，`self.view` 指控制器的根视图。表单标题在控制器自身的视图层级中，列表和表单是不同页面的独立示例。

### 6.2、<span id="oc-label">`UILabel`、数字动画和滚动文字</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```objc
_titleLab = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
    label
        .byText(@"标题".jobsTr()) // 设置文本
        .byFont(UIFontWeightBoldSize(16)) // 设置字体
        .byTextCor(JobsLabelColor) // 设置文字颜色
        .byTextAlignment(NSTextAlignmentCenter) // 设置对齐方式
        .byNumberOfLines(1) // 设置行数
        .byLineBreakMode(NSLineBreakByTruncatingTail) // 尾部截断
        .byBgColor(JobsClearColor) // 设置背景色
        .byCornerRadius(JobsWidth(8)) // 设置圆角
        .byClipsToBounds(YES) // 裁剪圆角
        .addOn(self.contentView) // 加入父视图
        .byOn(^(MASConstraintMaker *make) { // 部署约束
            make.edges.equalTo(self.contentView).insets(UIEdgeInsetsMake(8, 12, 8, 12));
        });
});
```

`makeLabelByShowingType(UILabelShowingType_02)` 依赖已有宽高。首次布局前要明确单行省略，直接设置 `byNumberOfLines(1)` 和 `byLineBreakMode(...)`。要展示数字变化，先配置起点和时长，再把最终文本交给 `byStartAnimatedTextNumber`。

```objc
[self.titleLab byAnimatedTextNumberFrom:@0
                                   step:nil
                               duration:0.8
                        minimumInterval:1.0 / 60.0
                             completion:nil]
    .byStartAnimatedTextNumber(@"128");
```

- 目标文本不是数字时直接显示原文。复用前执行 `self.titleLab.byStopAnimatedTextNumber()`，避免旧任务继续更新。
- 通过 `JobsOCUILabelScrolling.h` 引入 `UILabel+Scrolling` 分类。`label.byTextScroll(JobsLabelScrollConfiguration.continuousConfiguration())` 选择连续滚动，`pingPongConfiguration()` 选择往返。布局完成后调用 `label.byStartTextScroll()`，临时暂停和恢复分别用 `byPauseTextScroll()`、`byResumeTextScroll()`，离屏复用用 `byStopTextScroll()`。`jobs_isTextScrolling()` 才是实际滚动状态。

### <span id="jobs-toc-heading-23" data-jobs-toc="v2">6.3、`UIButton` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
_submitBtn = jobsMakeButton(^(__kindof UIButton * _Nullable button) {
    button
        .jobsResetBtnTitle(@"收藏".jobsTr())
        .jobsResetBtnTitleCor(JobsWhiteColor) // 设置标题颜色
        .jobsResetBtnTitleFont(UIFontWeightBoldSize(16)) // 设置标题字体
        .jobsResetBtnImage(@"按钮未选中".img)
        .jobsResetBtnBgCor(HEXCOLOR(0x195E83)) // 可见背景
        .jobsResetBtnCornerRadiusValue(JobsWidth(10)) // 设置配置背景圆角
        .selectedStateTitleBy(@"已收藏".jobsTr())
        .selectedStateImageBy(@"按钮已选中".img)
        .onClickBy(^(UIButton *sender) { // 绑定点按事件
            sender.byToggleSelected();
        })
        .addOn(self.view) // 加入父视图
        .byOn(^(MASConstraintMaker *make) { // 部署约束
            make.left.right.equalTo(self.view).inset(JobsWidth(16));
            make.height.mas_equalTo(JobsWidth(48));
            make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-JobsWidth(16));
        });
});
```

`jobsResetBtnBgCor` 和 `jobsResetBtnCornerRadiusValue` 在 iOS 16 及以上写入按钮配置，旧系统走原有背景和圆角实现。通用 `UIView` 的背景与圆角不会替你同步按钮配置。`UIButton+DSL` 的 `byContentEdgeInsets`、`byImageEdgeInsets`、`byTitleEdgeInsets` 另有 iOS 15 起的兼容处理。克隆按钮可用 `target.byCopyCompatibilityFromButton(source)` 复制兼容配置，标题、事件和布局仍按新按钮的职责设置。

`UIButton+UIControlState` 的普通状态优先用 `selectedStateImageBy` 等单状态入口。选中且按下时，可在原有链的按钮配置区插入下面的组合态。`activeImage` 和 `activeBackgroundImage` 由宿主提供。

```objc
button
    .imageForStateBy(activeImage, UIControlStateSelected | UIControlStateHighlighted)
    .backgroundImageForStateBy(activeBackgroundImage, UIControlStateSelected | UIControlStateHighlighted);
```

`titleColorForStateBy(color, state)` 两端都有。`titleForStateBy(text, state)` 目前只在新工程的公开头声明。共用代码设置标题时选 `normalStateTitleBy`、`selectedStateTitleBy` 等已有入口。

### <span id="jobs-toc-heading-24" data-jobs-toc="v2">6.4、`UITextField` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

示例宿主遵循 `UITextFieldDelegate`、`UITextViewDelegate`，并已持有表单标题。键盘遮挡的处理见[键盘避让](#oc-keyboard)。

```objc
_nameTextField = jobsMakeTextField(^(__kindof UITextField * _Nullable textField) {
    textField
        .byText(@"") // 设置文本
        .byFont(UIFontWeightRegularSize(15)) // 设置字体
        .byTextCor(JobsLabelColor) // 设置文字颜色
        .byTextAlignment(NSTextAlignmentLeft) // 设置对齐方式
        .byPlaceholder(@"请输入名称".jobsTr()) // 设置占位文字
        .byPlaceholderColor(JobsSecondaryLabelColor) // 设置占位颜色
        .byPlaceholderFont(UIFontWeightRegularSize(15)) // 设置占位字体
        .byKeyboardType(UIKeyboardTypeDefault) // 设置键盘类型
        .byReturnKeyType(UIReturnKeyDone) // 设置返回键
        .byClearButtonMode(UITextFieldViewModeWhileEditing) // 设置清除按钮
        .byDelegate(self) // 设置代理
        .byBgColor(JobsSecondarySystemBackgroundColor) // 设置背景色
        .byCornerRadius(JobsWidth(8)) // 设置圆角
        .byClipsToBounds(YES) // 裁剪圆角
        .addOn(self.view) // 加入父视图
        .byOn(^(MASConstraintMaker *make) { // 部署约束
            make.top.equalTo(self.titleLab.mas_bottom).offset(JobsWidth(12));
            make.left.right.equalTo(self.view).inset(JobsWidth(16));
            make.height.mas_equalTo(JobsWidth(44));
        });
});
```

### <span id="jobs-toc-heading-25" data-jobs-toc="v2">6.5、`UITextView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
_remarkTextView = jobsMakeTextView(^(__kindof UITextView * _Nullable textView) {
    textView
        .byText(@"备注".jobsTr()) // 设置文本
        .byFont(UIFontWeightRegularSize(15)) // 设置字体
        .byTextCor(JobsLabelColor) // 设置文字颜色
        .byTextAlignment(NSTextAlignmentLeft) // 设置对齐方式
        .byEditable(YES) // 允许编辑
        .bySelectable(YES) // 允许选择
        .byDataDetectorTypes(UIDataDetectorTypeNone) // 设置数据识别
        .byKeyboardType(UIKeyboardTypeDefault) // 设置键盘类型
        .byDelegate(self) // 设置代理
        .byBgColor(JobsSecondarySystemBackgroundColor) // 设置背景色
        .byCornerRadius(JobsWidth(8)) // 设置圆角
        .byClipsToBounds(YES) // 裁剪圆角
        .addOn(self.view) // 加入父视图
        .byOn(^(MASConstraintMaker *make) { // 部署约束
            make.top.equalTo(self.nameTextField.mas_bottom).offset(JobsWidth(12));
            make.left.right.equalTo(self.view).inset(JobsWidth(16));
            make.height.mas_equalTo(JobsWidth(120));
        });
});
```

### <span id="jobs-toc-heading-26" data-jobs-toc="v2">6.6、`UIImageView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
_avatarImgView = jobsMakeImageView(^(__kindof UIImageView * _Nullable imageView) {
    imageView
        .byImage(@"默认头像".img)
        .byHighlightedImage(@"首页_头像".img)
        .byContentMode(UIViewContentModeScaleAspectFill) // 设置填充模式
        .byUserInteractionEnabled(YES) // 开启交互
        .byBgColor(JobsTertiarySystemBackgroundColor) // 设置背景色
        .byCornerRadius(JobsWidth(32)) // 设置圆角
        .byClipsToBounds(YES) // 裁剪圆角
        .addOn(self.view) // 加入父视图
        .byOn(^(MASConstraintMaker *make) { // 部署约束
            make.top.equalTo(self.remarkTextView.mas_bottom).offset(JobsWidth(12));
            make.left.equalTo(self.view).offset(JobsWidth(16));
            make.size.mas_equalTo(CGSizeMake(JobsWidth(64), JobsWidth(64)));
        });
});
```

### <span id="jobs-toc-heading-27" data-jobs-toc="v2">6.7、`UITableView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

这两个列表示例演示 4.2 的代理转发。宿主已遵循对应的代理与数据源协议。`items` 由只读展示数据提供，示例直接把该数组作为弱引用目标，控制器需在列表使用期间持有同一数组。重新赋值为另一个数组时需同步更新目标。

```objc
NSArray<NSString *> *items = self.dataMutArr;
_tableView = jobsMakeTableViewByPlain(^(__kindof UITableView * _Nullable tableView) {
    tableView
        .byRowHeight(JobsWidth(56)) // 设置行高
        .byEstimatedRowHeight(JobsWidth(56)) // 设置预估行高
        .bySeparatorStyle(UITableViewCellSeparatorStyleSingleLine) // 设置分割线
        .byRegisterCellOnID(UITableViewCell.class, @"TitleCell")
        .byTarget(items)
        .byNumberOfRowsInSection(^NSInteger(id target, UITableView *tv, NSInteger section) {
            return [target isKindOfClass:NSArray.class] ? [(NSArray *)target count] : 0;
        })
        .cellForRowAt(^UITableViewCell *(id target, UITableView *tv, NSIndexPath *indexPath) {
            UITableViewCell *cell = [tv dequeueReusableCellWithIdentifier:@"TitleCell"
                                                            forIndexPath:indexPath];
            NSArray<NSString *> *rows = [target isKindOfClass:NSArray.class] ? target : nil;
            NSString *title = indexPath.row < rows.count ? rows[indexPath.row] : nil;
            return cell.byTextLabel(^(__kindof UILabel *label) {
                label.byText(title);
            });
        })
        .didSelectRowAt(^(id _Nonnull target, UITableView * _Nonnull tv, NSIndexPath * _Nonnull indexPath) { // 设置选中事件
            [tv deselectRowAtIndexPath:indexPath animated:YES];
        })
        .byDelegate(self) // 设置代理
        .byDataSource(self) // 设置数据源
        .byKeyboardDismissMode(UIScrollViewKeyboardDismissModeOnDrag)
        .byShowsVerticalScrollIndicator(YES)
        .byAlwaysBounceVertical(YES)
        .byBgColor(JobsSystemBackgroundColor) // 设置背景色
        .addOn(self.view) // 加入父视图
        .byOn(^(MASConstraintMaker *make) { // 部署约束
            make.edges.equalTo(self.view);
        });
});
```

### <span id="jobs-toc-heading-28" data-jobs-toc="v2">6.8、`UICollectionView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
NSArray<NSString *> *items = self.dataMutArr;
_collectionView = UICollectionView.initByLayout(self.flowLayout)
    .registerCollectionViewCellClass_(UICollectionViewCell.class, @"TileCell")
    .byTarget(items)
    .byNumberOfItemsInSection(^NSInteger(id target, UICollectionView *cv, NSInteger section) {
        return [target isKindOfClass:NSArray.class] ? [(NSArray *)target count] : 0;
    })
    .cellForItemAt(^UICollectionViewCell *(id target, UICollectionView *cv, NSIndexPath *indexPath) {
        UICollectionViewCell *cell = [cv dequeueReusableCellWithReuseIdentifier:@"TileCell"
                                                                    forIndexPath:indexPath];
        NSArray<NSString *> *rows = [target isKindOfClass:NSArray.class] ? target : nil;
        NSString *name = indexPath.item < rows.count ? rows[indexPath.item] : nil;
        return cell.byAccessibilityElement(YES)
            .byAccessibilityValue(name)
            .byBgColor(indexPath.item % 2 ? JobsSecondarySystemBackgroundColor : JobsTertiarySystemBackgroundColor);
    })
    .didSelectItemAt(^(id target, UICollectionView *cv, NSIndexPath *indexPath) {
        [cv deselectItemAtIndexPath:indexPath animated:YES];
    })
    .byDelegate(self)
    .byDataSource(self)
    .byShowsVerticalScrollIndicator(NO)
    .byAlwaysBounceVertical(YES)
    .byKeyboardDismissMode(UIScrollViewKeyboardDismissModeOnDrag)
    .byBgColor(JobsSystemBackgroundColor)
    .addOn(self.view)
    .byOn(^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    });
```

### <span id="jobs-toc-heading-29" data-jobs-toc="v2">6.9、`UISwitch` 与 `UISegmentedControl` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
_noticeSwitch = jobsMakeSwitch(^(__kindof UISwitch *toggle) {
    toggle.byOn(YES)
        .byOnTintColor(JobsSystemGreenColor);
});
_directionControl = jobsMakeSegmentedControl(@[@"左".jobsTr(), @"右".jobsTr()], ^(__kindof UISegmentedControl *control) {
    control.bySelectedSegmentIndex(0)
        .bySelectedSegmentTintColor(JobsSecondarySystemBackgroundColor);
});
```

更新已有开关并需要动画时用 `self.noticeSwitch.byOnAnimated(NO, YES)`。`self.noticeSwitch.jobs_isOn` 是布尔属性，`self.directionControl.jobs_selectedSegmentIndex()` 是取值 Block。`UISwitch.byOn(YES)` 和 `UIView.byOn(makeBlock)` 虽然同名，参数完全不同。开关进入父视图时用 `addOn(parent).byAdd(...)`，避免混淆两者。

### 6.10、<span id="oc-keyboard">键盘避让</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

用 `JobsOCKeyboardMgrDemoVC` 的做法，在页面即将显示时给已启动的 `JobsOCKeyboardMgr` 指定被移动的容器和触发输入框。`self.cardView` 是表单卡片，`self.nameTextField` 在卡片内。

```objc
JobsOCKeyboardMgr *manager = JobsOCKeyboardMgr.shared();
manager.byConfig(jobsMakeOCKeyboardConfig(^(__kindof JobsOCKeyboardConfig *config) {
    config.byOwner(self)
        .byTargetView(self.cardView)
        .byContainerView(self.view)
        .byInputFields(@[self.nameTextField])
        .byExtraSpacing(JobsWidth(18))
        .byAccessoryPolicy(JobsOCKeyboardAccessoryPolicyAuto);
}));
```

`JobsOCKeyboardMgr.shared()` 的返回类型是 `id`，先用上面的具体类型接住再访问配置方法。页面离开时重新取得管理器并调用 `manager.clearConfigByOwner(self)`。只移除本页拥有的配置，避免退出旧页面时误清新页面的配置。`manager.stop()` 是管理器级的停止操作。

## <span id="jobs-toc-heading-31" data-jobs-toc="v2">七、成熟工程总览 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前工程基线：

  - App、Unit Tests、UI Tests、Widget Extension 共同组成工程 target。
  - App 与 Widget 当前部署目标均为 [**iOS**](https://developer.apple.com/ios/) 16.6。两边的 `Podfile` 都使用静态 framework。
  - 新工程把共用能力拆到本地 Pod。老工程把公共实现和聚合头放在主工程的基础目录。两边宿主都负责启动编排、业务装配、Demo 入口和宿主资源。

[Demo 源码](../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/) 按 `Section@分组/Demo@功能名` 或直接按 `Demo@功能名` 组织；自维护 `.h` / `.m` / `.mm` 按完整基名成组放入同名目录，引用与 target 编译归属随真实路径维护。公开 API 和对应实现的核验范围、已修差异与保留候选见[代码平行性审计](../OC新旧代码平行性审计.md/OC新旧代码平行性审计.md)。

- **JobsAsyncUIKit** 在新工程由本地 Pod 提供，在老工程由 `Libs/OCBaseConfig/JobsMixFunc/JobsAsyncUIKit/` 编入主目标。Masonry 管理原生宿主约束，后台处理文本、图片和图形，主线程校验任务后提交。模块与两个 Demo 的位置及测试入口见 [JobsAsyncUIKit 资产盘点](../../.项目相关报告/App骨架功能盘点.md#jobsasyncuikit-assets)。

`Demo@ARKit` 用 [**ARKit**](https://developer.apple.com/documentation/arkit) 的世界追踪、平面检测、射线查询与锚点配合 [**SceneKit**](https://developer.apple.com/documentation/scenekit) 展示模型；无相机的三维预览明确标注为渲染演示。页面复用十语言教学文本和宿主主题中心，语言只由 App 设置中的全局选择控制，`UIView+DSL` 的 `byAccessibilityElement(...)`、`byAccessibilityValue(...)` 用于暴露真实模型数量、旋转角度和缩放状态，不合成检测结果。

### <span id="jobs-toc-heading-32" data-jobs-toc="v2">7.1、工程基线 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 维度 | 当前方案 | 维护边界 |
| --- | --- | --- |
| 宿主 | `JobsOCBaseConfigDemo` | 启动编排、业务装配、Demo 入口与宿主资源。 |
| 工程入口 | `JobsOCBaseConfigDemo.xcworkspace` | 集成 Pods 后从 workspace 打开和构建。 |
| 工程格式 | Xcode `objectVersion 77` | 不为兼容旧工具随意降级或重写工程结构。 |
| 部署目标 | App / Widget iOS 16.6 | Pod 的真实最低版本由各自能力和 podspec 决定。 |
| 链接方式 | CocoaPods 静态 framework | `use_frameworks! :linkage => :static`，由 Podfile 统一管理。 |
| Targets | App、Unit Tests、UI Tests、Widget Extension | 新 target 必须同步 Info、Entitlements、Bundle ID、资源和依赖。 |
| 自建能力 | 新工程 `JobsByPods/*@Pods`，老工程以 `Libs/` 为主 | 分别核对公开头、真实编译目标和资源归属。手工第三方和根 `Pods/` 排除在自维护范围外。 |
| 自动化 | Simulator Build、协议图生成 | 以 workspace、真实 Scheme 和无个人凭据环境为门禁。 |

### <span id="jobs-toc-heading-33" data-jobs-toc="v2">7.2、目录职责 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以下路径均以仓库根目录为基准：

```text
.
├── JobsOCBaseConfigDemo/
│   ├── 启动入口/                      # main.m、AppDelegate、SceneDelegate
│   ├── 启动配置/                      # 应用启动配置
│   ├── 业务逻辑/
│   │   ├── 控制器/ViewController@1/    # 默认入口和设置
│   │   └── Demo@功能列表/             # 分组、功能页面与示例
│   └── 其他/Resources/                # 图片、语言包、JSON、Core Data 等
├── JobsByPods/
│   ├── FeatureName@Pods/             # 新工程的自建 Pod
│   └── ManualByOCPods@Pods/          # 两工程的手工第三方隔离区
├── Libs/                             # 老工程的公共源码、适配与手工第三方
├── JobsOCWidgetExtension/            # WidgetKit Extension
├── JobsOCWidgetShared/               # App 与扩展共用的 Objective-C 存储
├── Scripts/ScriptsByPods/            # Podfile 调用的工程脚本
├── Podfile                           # 安装策略、Build Settings 与安装钩子
├── Podfile.deps                      # 按能力分组声明依赖
├── .官网/Dependencies/graph.json      # 自动同步的依赖数据
├── OCDoc.md/OC工程项目框架配置方案@Jobs.md/
└── .github/workflows/                # CI
```

- 上图合并展示两种集成方式。新工程在 `业务逻辑/Commons/` 管理应用公共代码，老工程对应目录为 `业务逻辑/Common/`。复用能力按第九节的归属放回各工程。
- 一个类型或一组成套文件用同名目录收口；控制器不夹带独立 Model、Cell、View 和工具类。
- `Scripts/ScriptsByPods/` 中脚本是工程辅助，不应成为业务运行时的隐式依赖。

### <span id="jobs-toc-heading-34" data-jobs-toc="v2">7.3、分层关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

箭头从使用方指向被使用的能力。此图只列核心关系，老工程对应的类型直接由主目标编译。

```mermaid
flowchart TD
    App["宿主 App / Demo"] --> Feature["功能模块与服务"]
    App --> UIKit["JobsByOCPods"]
    App --> BaseUI["JobsBaseUI"]
    UIKit --> BaseUI
    UIKit --> DSL["JobsOCDSL"]
    Feature --> Resource["模块资源或宿主资源"]
    Feature --> Defines["JobsOCDefs / JobsBlock"]
    BaseUI --> DSL
    DSL --> Model["JobsModelDSL"]
    DSL --> Makes["JobsMakes"]
    Model --> Defines
    Makes --> Defines
    DSL --> Apple["Apple SDK"]
```

- `JobsOCDefs` / `JobsBlock`：基础宏、类型和 Block 语义。
- `JobsMakes`：对象工厂，只负责创建对象和暴露配置 Block。`JobsMakes.h` 的 `jobsMakeVolumeView(jobsByViewBlock _Nullable block)` 返回 `__kindof MPVolumeView *`，复用 UIView 配置入口创建原生媒体音量控件，默认隐藏路由按钮，不访问系统私有滑条。
- `JobsOCDSL` / `JobsModelDSL`：系统对象与 Jobs Model 的链式配置。
- `JobsByOCPods` 的 `NSObject+Data.byRequestParams` 使用 `JobsBlock` 的 `JobsRetNSObjectByIDBlock`，为视图、输入框等对象绑定请求参数并返回 `__kindof NSObject *` 原对象；`JobsOCDSL` 的 `UINavigationItem.byTitle` 使用 `JobsRetUINavigationItemByNSStringBlock` 设置可空标题，左右按钮组复用 `JobsRetNavigationItemByBarButtonItemsBlock`，均返回原导航项。公开声明与运行时实现按真实类型共同对账。
- `JobsByOCPods`：UIKit 工厂、按钮配置管线、事件、装配和通用扩展。
- `JobsBaseUI`：BaseVC、导航容器、全局导航和主题等页面基座。
- 功能 Pod 只声明真实直接依赖，不能依靠宿主碰巧已经装入某个模块。
- 老工程在 `Libs/JobsOCBaseCustomizeUIKitCore` 聚合 UIKit 工厂和页面基座，`Libs/OCBaseConfig/JobsMixFunc` 组织计时、媒体等独立能力。第三方依赖另按 `Podfile.deps` 和手工引入目录核对。

### <span id="jobs-toc-heading-35" data-jobs-toc="v2">7.4、权威源与所有权 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 自建 API 以当前实现和公开头为准；README、本文和 CodeSnippets 是消费说明，不是第二份实现。
- 文件位于 `JobsByPods/` 不代表一定属于 Jobs；版权、文件头、上游路径或历史显示为第三方时仍然排除。
- 依赖关系以 `*.podspec` 和 `.官网/Dependencies/graph.json` 为证据；本文不复制一份容易漂移的全量 Pod 清单。老工程的集成关系还需对照聚合头、实际文件、Xcode 目标成员与资源拷贝阶段。
- 没有执行依赖生成流程时，不手工伪造 `Podfile.lock`、Pods 工程或依赖图谱的一致性。

## <span id="jobs-toc-heading-36" data-jobs-toc="v2">八、启动、根容器与全局 UI <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### 8.1、<span id="oc-launch">启动链路</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

对照 [进程启动](../../JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+UIApplicationDelegate/AppDelegate+UIApplicationDelegate.m)、[窗口连接](../../JobsOCBaseConfigDemo/启动入口/SceneDelegate/SceneDelegate+UISceneDelegate/SceneDelegate+UISceneDelegate.m)、[开屏装配](../../JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+Func/AppDelegate+Func.m) 和 [根控制器工厂](../../JobsOCBaseConfigDemo/启动入口/AppDelegate/AppDelegate+TabBarCtr/AppDelegate+TabBarCtr.m)。

```mermaid
sequenceDiagram
    participant System as UIKit
    participant App as AppDelegate
    participant Scene as SceneDelegate
    participant Root as JobsOCMakeAppRootViewController
    participant Window as UIWindow
    participant Splash as JobsOCSplash

    App->>App: JobsOCDeviceGuardLaunchGate.prepare()
    opt 放行启动
        App->>App: launchFunc2()、launchFunc1() 与 Widget 语言同步
        Note over App,Splash: launchFunc2() 内恢复开屏视频预加载
    end
    System->>App: 新会话请求场景配置
    App-->>System: 返回 UISceneConfiguration
    System->>Scene: willConnect 交付 UIWindowScene
    Scene->>Window: UIWindow 绑定当前 Scene
    alt 启动已拦截
        Scene->>Window: 安装独立拦截页并显示
    else 恢复 Scene Demo
        Scene->>Window: 安装活动对应的导航控制器并显示
    else 普通业务
        Scene->>App: makeJobsLaunchAdConfig(window)
        App->>Root: 创建业务根
        Root-->>App: 独立导航或五个导航组成的 TabBar
        App->>Window: 安装业务根
        opt 开屏已启用且窗口有 Scene
            App->>Splash: 创建同一 Scene 的覆盖窗口并显示
        end
        App->>Window: byMakeKeyAndVisible()
    end
```

- `AppDelegate` 负责进程级能力：日志、网络、键盘、导航、语言、比例尺、调试工具、播放器缓存和开屏预加载等统一初始化。
- `SceneDelegate` 负责窗口级能力：创建 `UIWindow`、调用根控制器工厂、恢复 Scene 前后台状态和展示开屏覆盖层。
- `JobsOCMakeAppRootViewController()` 是根页面权威入口；需要切换根结构时仍经这一入口编排。
- `JobsOCDemoListUsesTabBarEntry()` 读取持久偏好，未设置时为 `NO`。工厂先创建 `ViewController_1.new.navCtrl()`。选择 TabBar 时，再为 `ViewController_2` 至 `ViewController_5` 分别创建导航控制器，配置各自的 `UITabBarItem`，交给 `JobsOCAppTabBarController`。每个 Scene 独立持有这组控制器，不复用 `AppDelegate.tabBarVC`。子页首次加载时可能尚无导航容器，`JobsBaseDataSettingVC` 在 `viewWillAppear:` 确认手势存在后再配置代理。
- 设置页通过 `JobsOCSetDemoListUsesTabBarEntry(...)` 保存选择。`JobsOCApplyAppRootViewController()` 仅遍历各 `UIWindowScene.delegate.window`，对普通列表 / TabBar 业务根分别调用根工厂，保留 Scene Demo 与其它浮层。根视图由当前窗口确定尺寸，不使用 `UIScreen.mainScreen.bounds`。
- 普通窗口由 `makeJobsLaunchAdConfig(self.window)` 安装业务根。开屏开关未设置时默认启用，覆盖窗口与业务窗口属于同一 Scene，`windowLevel` 高一级。当前倒计时 8 秒，允许跳过，点击与摇动动作均为 `JobsOCSplashAction.none()`。跳过后隐藏对应覆盖窗口并解除关联。恢复 Scene Demo 时跳过开屏，断开 Scene 时释放窗口引用。
- 宿主采用 `UIScene` 生命周期，保留 `UIApplicationSceneManifest`、`Default Configuration` 和 `SceneDelegate`，业务根用代码装配。Scene 生命周期与多窗口开关独立，参见[Apple 迁移说明](https://developer.apple.com/documentation/uikit/transitioning-to-the-uikit-scene-based-life-cycle)。
- `self.launchFunc2()` 和 `AppDelegate.launchFunc1()` 仅由 App 启动执行；当前最低部署版本为 iOS 16.6，AppDelegate 不再创建兼容窗口，`MyAppTools` 在 iOS 13+ 也不会误建无 Scene 窗口。
- 每个 `SceneDelegate` 从自身 `willConnect` 参数获取 `UIWindowScene`，通过 `UIWindow.initByScene(windowScene)` 建独立窗口；禁止用全局 Scene 连接通知覆盖归属。当前窗口从 `view.window.windowScene` 获取，不从 `connectedScenes.firstObject` 猜测。`jobsGetMainWindow()` 和 `jobsGetMainScreen()` 在非主线程会返回 `nil`。`jobsScreenBoundsForView(view)` 优先使用该视图所属 Scene 的屏幕，未挂窗时回退到视图的 `bounds`。
- Scene Demo 同时处理冷启动活动和 `scene:continueUserActivity:` 热活动恢复。`Info.plist` 已为应用间跳转注册 `jobsocdemo`。注册 Scheme 只解决唤起，当前 Scene 回调没有按 URL 或快捷方式分派业务；新增时必须分别接入连接选项与 Scene 热回调，不能继续只放 AppDelegate。
- 窗口退后台保存已创建的 Core Data Context；`saveContext` 读取 `_persistentContainer`，不会为了后台回调初始化数据库。模型名使用包内 `JobsOCBaseConfigDemo.momd` 的名称，加载或保存失败只记录错误。只有全部 Scene 离开前台才发送进程级停止播放通知。验证须覆盖冷启动、前后台、旋转、第二窗口与会话恢复，并检查构建产物中的 Scene Manifest。
- 新初始化不要继续无边界堆进一个大方法；可复用能力放对应 Pod 或主工程的基础目录，入口层只负责时序和开关。

### <span id="jobs-toc-heading-38" data-jobs-toc="v2">8.2、根列表与导航 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 默认业务入口是 `ViewController_1` 及其导航容器；配置允许时可切换为 `JobsOCAppTabBarController`。
- 根列表统一承接搜索、设置、排序 / 折叠、Demo 路由、图标映射和悬浮入口；新增 Demo 要同步对账这些消费者。
- 根切换仍按 Scene 生命周期处理；主题不参与 Window 遍历，只重放已登记的背景、文字与显式图片资源。
- Jobs 自维护页面优先继承 `BaseViewController` 等当前页面基座；导航统一走基座默认导航流程、`byGKNav*` DSL 与 `jobs_ensureDemoThemeButton()` 所在公共层。
- Demo 公共导航层统一刷新返回按钮的 template 图标、主文字色和透明背景；左右导航按钮在 iOS 26+ 隐藏系统共享底板，切换主题后继续保持透明，并把 GK / 系统导航的普通标题、富文本 titleView、双行主副标题分别收口到主题主 / 次文字色。
- 演示页面右上角公共菜单用图标和本地化短标题列出白天、黑夜、跟随系统，已有业务动作仍从同一菜单进入。默认返回标题使用应用语言的「返回」翻译。
- 公共层注入的主题入口按钮始终使用透明背景，不显示额外色块。
- 页面原有业务右按钮先建立，再由公共导航层补主题入口；不能用主题按钮覆盖业务动作。
- `UIAlertController` 是系统弹框，不参与 Demo 导航栏和主题按钮注入；直接 `presentViewController:animated:completion:` 即可。
- `JobsAppDoor` 两套样式的国旗与区号以 `U+00A0` 连接并单行展示；登录 / 注册切换侧栏、提交按钮以 `18pt`、标题以 `22pt` 为基准，Style1 沿用 `JobsWidth` 缩放。音量面板点外部收起且不取消原控件触摸；真机用 [**MPVolumeView**](https://developer.apple.com/documentation/mediaplayer/mpvolumeview) 调系统媒体音量并观察 `AVAudioSession.outputVolume` 刷新百分比，模拟器仅用播放器局部滑条。模拟器不支持通过该系统控件调系统音量，侧边键行为及听感需在当前环境实测，不能替代真机硬件键验收。
- `JobsOCGraphicCaptchaCharacterUnitSimplifiedChinese` 与 `JobsOCGraphicCaptchaCharacterUnitTraditionalChinese` 分别表示简体、繁体汉字，兼容值 `JobsOCGraphicCaptchaCharacterUnitChinese` 表示两者合集。
- 图形验证码把英文大写、英文小写、阿拉伯数字、简体汉字、繁体汉字作为五类独立字符池；可用 `twoMixedConfig()`、`threeMixedConfig()`、`fourMixedConfig()`、`fullMixedConfig()`，对应 Demo 展示两两、三三、四四和全部组合。例如 `JobsOCGraphicCaptchaConfig.fourMixedConfig().byLength(6)` 从四类混合的预设继续改长度。按需使用 `JobsOCGraphicCaptchaFiveGroups` 片段。

#### 8.2.1、<span id="native-unified-searcher">统一搜索组件与宿主边界</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

首页搜索与组件 Demo 都实际创建 `JobsOCSearcherView`，共享输入、文字取消、推荐词、历史去重／容量／删除／清空、历史与结果切换及完整空态。首页保留原历史存储键，空关键词只展示历史，清空关键词回历史；组件 Demo 保留八个推荐词并用本地技术词表展示真实匹配结果与释义，选择结果会记录当前关键词。搜索结果的标题、副标题或释义中，关键词的每处匹配均显示为白天深金色底白字、黑夜灰底白字。[**Markdown**](https://markdown.cn) 文档目录同样高亮文档标题和工程相对路径中的匹配片段。

`JobsOCSearcherConfig` 注入全局设置对应的文案和语义配色，组件不保存独立语言或主题偏好；`reloadWithConfig(config)` 保留当前关键词、输入焦点和历史。`historyScope` 用于账号隔离，`persistsHistory=NO` 用于当前组件的内存历史，容量限制为 1–1000（默认 20）。推荐／历史选择只填入并回调，确认搜索才自动记录；宿主点结果可主动 `saveHistoryByText(query)`。

宿主通过 `byResultContentView(view)` 注入结果区域，监听一次有效关键词变更后过滤数据，再以 `byResultCount(匹配项总数)` 更新空态；组件不依赖首页分组、Demo 路由、抽屉或调试浮层。首页继续保存并恢复原滚动／展开／浮控显隐／抽屉手势，搜索期间收键盘、主题或语言刷新及前后台切换不退出搜索。旧 `JobsOCSearcherBar` 作为 input-only 兼容门面复用同一输入管线，并保留真实 `ZYTextField` 协议类型。

[搜索示例](<../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@JobsOCSearcherCore/JobsOCSearcherDemoVC/JobsOCSearcherDemoVC.m>) 里，宿主负责查找和更新数据。下面只展示配置、装入结果视图和查询。`self.resultsTableView` 已由宿主持有，`self.filterResults(query)` 是该 Demo 的过滤方法，更新行数据后调用 `byResultCount`。

```objc
@jobs_weakify(self)
JobsOCSearcherConfig *config = JobsOCSearcherConfig.defaultConfig()
    .byHistoryStorageKey(@"Demo.SearchHistory")
    .byHistoryScope(accountID)
    .byMaxHistoryCount(20)
    .byPersistsHistory(YES)
    .bySearchTextDidChangeBlock(^(NSString *query) {
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        self.filterResults(query);
    });
_searchView = [JobsOCSearcherView.alloc initWithConfig:config]
    .byRecommendSearches(@[@"Masonry", @"UIKit"])
    .byResultContentView(self.resultsTableView);
```

`accountID` 是宿主传入的账号标识，不分账号时可传 `nil`。用户尚未确认的文本用 `self.searchView.byQuery(query, NO)`，明确要记入历史时传 `YES`。`saveHistoryByText(query)`、`deleteHistoryByText(query)`、`clearHistory()` 和 `reloadWithConfig(config)` 返回 `void`，不要在它们后面继续接链。

### 8.3、<span id="oc-theme">全局主题、骨架屏与页面生命周期</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- `JobsThemeCenter` 位于 `JobsOCDefs`，读取主工程 `JobsThemeResources.json`、持久化状态、维护弱引用绑定并发布 `JobsThemeDidChangeNotification`。
- `JobsLabelColor`、`JobsSecondaryLabelColor`、`JobsSystemBackgroundColor` 等背景 / 文字语义宏携带主题 Key；UIKit setter 自动登记，切换时不修改全局外观，不遍历 Scene、Window 或控制器树。
- `UITableViewCell.byAccessoryType(...)` 与普通 / 编辑附件入口为系统 disclosure 箭头绑定 Cell 局部外观，跟随 App 当前主题；移除箭头或改用自定义附件后解除绑定并恢复原外观，保留调用方显式指定的外观，不修改 Window 或控制器树。
- 绑定刷新先强持有当前弱键快照再执行回调；回调可同步解绑或释放对象，不直接修改正在遍历的 `NSMapTable`。
- 数据包留在 App 资源目录；OC 老工程使用同一实现但集成于主工程，不新增 Pod。图片只有显式使用 `JobsThemeImage(...)` 时参与主题。例如 `JobsThemeCenter.shared.setStyle(JobsThemeStyleDark)` 切到黑夜，恢复跟随系统用 `[JobsThemeCenter.shared followSystem]`。已解析的图层色和富文本需在刷新时重新生成。
- 自定义绘制、`CGColor`、`CALayer`、CoreText 和第三方容器使用 `bindObject:slot:apply:` 显式登记背景 / 文字资源。
- 数据返回前，针对已布局的占位视图用 `view.bySkeletonable(YES).bySkeletonCornerRadius(8).byShowGradientSkeleton()`。纯色占位改用 `byShowSolidSkeleton()`。布局变化时用 `view.jobs_updateSkeletonLayout()` 校准，加载完成用 `view.byHideSkeleton()`。
- [骨架屏 Demo](<../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@UI 控件与动效/Demo@JobsOCSkeletonView/JobsOCSkeletonViewDemoVC/JobsOCSkeletonViewDemoVC.m>) 在列表加载期间先展示占位行，拿到真实数据后更新数据源，再执行 `self.tableView.byHideSkeletonAndReload()`。集合视图也有这个入口。以上分类见 `UIView+JobsOCSkeletonView.h`。
- UI 验证覆盖初始、布局、点按 / 刷新、结束 / 停止、前后台、明暗主题、键盘、弹层和自定义绘制；“按钮能点”不等于全局主题完成。

### 8.4、<span id="oc-page">页面标准骨架</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

聚合头按使用的类型放进 `FeatureDemoVC.h`，模块化头优先，本地头兜底。下面的页面只创建一个内容区。若继续使用 `jobsMakeButton`、`jobsMakeTableViewByPlain` 或 `.jobsTr()`，还要按同一格式分别引入 `JobsByOCPods.h`、`JobsLanMgr.h` 等对应入口。

老工程的 `JobsOCBaseConfigDemoPrefixHeader.pch` 先引入 `JobsBaseCustomizeUIKitCoreHeader.h`。如果示例所在的目标未使用这份预编译头，仍要保留下面的本地聚合头顺序，避免 `JobsDropDownListView` 声明时只能看到 `BaseView` 的前向声明。

```objc
//
//  FeatureDemoVC.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月24日，星期四.
//

#import <UIKit/UIKit.h>

#if __has_include(<Masonry/Masonry.h>)
#import <Masonry/Masonry.h>
#else
#import "Masonry.h"
#endif

#if __has_include(<XYColorOC/XYColorOC.h>)
#import <XYColorOC/XYColorOC.h>
#else
#import "XYColorOC.h"
#endif

#if __has_include(<JobsBaseUI/JobsBaseUI.h>)
#import <JobsBaseUI/JobsBaseUI.h>
#else
#if __has_include("JobsBaseCustomizeUIKitCoreHeader.h")
#import "JobsBaseCustomizeUIKitCoreHeader.h"
#endif
#import "JobsBaseUI.h"
#endif

#if __has_include(<JobsMakes/JobsMakes.h>)
#import <JobsMakes/JobsMakes.h>
#else
#import "JobsMakes.h"
#endif

#if __has_include(<JobsOCDSL/JobsOCDSL.h>)
#import <JobsOCDSL/JobsOCDSL.h>
#else
#import "JobsOCDSL.h"
#endif

#if __has_include(<JobsBlock/JobsBlock.h>)
#import <JobsBlock/JobsBlock.h>
#else
#import "JobsBlock.h"
#endif

#if __has_include(<JobsOCDefs/JobsDefines.h>)
#import <JobsOCDefs/JobsDefines.h>
#else
#import "JobsDefines.h"
#endif

@interface FeatureDemoVC : BaseViewController

@end
```

```objc
//
//  FeatureDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月24日，星期四.
//

#import "FeatureDemoVC.h"

@interface FeatureDemoVC ()

Prop_strong() UIView *contentView;

@end

@implementation FeatureDemoVC

-(void)viewDidLoad{
    [super viewDidLoad];
    self.view.byBgColor(JobsSystemBackgroundColor);
    self.contentView.byHidden(NO);
}

-(UIView *)contentView{
    if (!_contentView) {
        _contentView = jobsMakeView(^(__kindof UIView *view) {
            view
                .byBgColor(JobsSecondarySystemBackgroundColor)
                .addOn(self.view)
                .byOn(^(MASConstraintMaker *make) {
                    make.edges.equalTo(self.view);
                });
        });
    };return _contentView;
}

@end
```

- 进入视图层级、绑定事件 / 约束 / delegate、会刷新或参与换肤的对象，必须是属性并由懒加载 getter 收口。
- 页面布局统一使用 [**Masonry**](https://github.com/SnapKit/Masonry)；首次 `mas_makeConstraints`，常量变化 `mas_updateConstraints`，结构变化才 `mas_remakeConstraints`。
- `viewDidLoad` 只编排导航、唤醒 UI、绑定数据和首屏请求，不承载大段对象创建与业务状态机。

### 8.5、<span id="oc-clock">动态时钟入口图标</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`JobsClockIconView` 只输出表盘外圈、固定时针、旋转分针和中心点，不绘制数字或时间刻度，也不附带标题、按钮和状态文案。组件内部复用 `JobsImageRotator` 与 `JobsOCTimer`；默认顺时针，`JobsClockIconViewDefaultInterval` 为 0.1 秒，调用方可传入逆时针方向和 Timer 间隔。

```objc
_clockIcon = [[JobsClockIconView alloc] initWithDirection:JobsImageRotationDirectionCounterclockwise
                                                interval:JobsClockIconViewDefaultInterval];
```

`clockIcon` 为宿主强持有的 `JobsClockIconView` 属性。可见且允许动效时调用 `self.clockIcon.start()`，临时暂停和继续用 `pause()`、`resume()`。页面消失、Cell 离屏或关闭分组时，在确认实例仍存在后调用 `jobsStop()` 或 `stopAndReset(YES)`。开启“减弱动态效果”时不主动播放。

### 8.6、<span id="oc-debug">Debug 调试面板与环境配置</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

独占输入界面通过 `JobsDebugPanelManager.sharedPanel.byFloatingEntrySuppressionOwner(self)` 临时抑制悬浮入口和调试页，退出传入 `nil`；摇动、前后台及窗口刷新不会解除抑制，解除后按原长按隐藏状态恢复，不写入持久偏好。

`JobsDebugPanel` 在 OC 新工程通过本地 Pod 交付，OC 老工程直接集成主工程功能目录。公开 API 为 `JobsDebugEnvironment`、`JobsDebugAction`、`JobsDebugPanelManager` 和 `JobsDebugPanelVC`；二级页面、Cell、模态导航与 Overlay Window 是内部实现。两端均可从 [调试面板 Demo](../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@JobsDebugPanel/JobsDebugPanelDemoVC/JobsDebugPanelDemoVC.m) 跟到请求入口。对应文档在新工程 `JobsByPods/JobsDebugPanel@Pods/README.md` 和老工程 `Libs/OCBaseConfig/JobsMixFunc/JobsDebugPanel/README.md`。[**SwiftUI**](https://developer.apple.com/xcode/swiftui/) 工程单独使用 `JobsSwiftUIDebugPanel` 本地 Pod，配置思想与行为一致，界面及导航使用 SwiftUI。

新工程 `Podfile.deps` 给 `JobsDebugPanel` 指定 `:configurations => ['Debug']`，`Podfile` 仅给该 Pod 的 Debug 配置补 `DEBUG=1`。老工程的实现随主工程管理。两端均在 `#if DEBUG` 内配置并启动，Release 不创建调试入口。下面节选宿主网络环境和自定义动作。在其他页面使用时，`YTKNetworkConfig` 的 `byBaseUrl` 来自 `AppDelegate+Func.m` 内部分类，不能直接当作所有模块都可见的入口。

```objc
#if DEBUG
JobsDebugPanelManager.sharedPanel
    .byEnvironments(@[
        JobsDebugEnvironment.new
            .byIdentifier(@"local")
            .byTitle(@"本地 Mock")
            .byBaseURL(@"http://127.0.0.1:18080"),
        JobsDebugEnvironment.new
            .byIdentifier(@"httpbin")
            .byTitle(@"公共测试")
            .byBaseURL(@"https://httpbin.org"),
        JobsDebugEnvironment.new
            .byIdentifier(@"postman")
            .byTitle(@"联调测试")
            .byBaseURL(@"https://postman-echo.com")
    ])
    .byDefaultEnvironmentIdentifier(@"local")
    .byEnvironmentChanged(^(JobsDebugEnvironment *environment) {
        JobsSetDebugBaseURL(environment.baseURL);
        YTKNetworkConfig.sharedConfig.byBaseUrl(environment.baseURL);
    })
    .byActions(@[
        JobsDebugAction.new
            .byTitle(@"记录当前环境")
            .byImage(nil)
            .byAction(^(UIViewController *source) {
                JobsLog(@"%@", JobsDebugPanelManager.sharedPanel.currentEnvironment.baseURL);
            })
    ])
    .start();
#endif
```

- 配置链在主线程调用，`start()` 放在末尾；启动时注册摇动与生命周期监听，悬浮入口默认隐藏，摇动手机后显示；默认首行是环境切换，自定义有效动作按数组先后显示，图片可选。
- 环境备注、URL 与稳定 identifier 一起配置。只接受有 host 的 HTTP / HTTPS URL，相同 identifier 保留首项；当前选择的 identifier 存在 `NSUserDefaults`，启动按“有效旧值 → 默认值 → 首个有效值”恢复。
- 恢复与选择都通过 `byEnvironmentChanged` 和 `JobsDebugEnvironmentDidChangeNotification` 通知宿主；网络单例、鉴权与请求重放由宿主自行处理。示例在环境变化时同步更新 `JobsSetDebugBaseURL` 与 `YTKNetworkConfig`，不重放已发出的请求。
- 浮层按 Scene session identifier 管理前台业务 Window，旧式无 Scene 生命周期保留 Window 回退；业务根窗口变化时重新绑定。浮层不抢 keyWindow，只有按钮区域拦截触摸。
- 点按从所属业务 Window 的当前页面 push；没有导航容器时，用带关闭入口的导航容器模态展示。长按隐藏全部 Scene 的悬浮入口，不弹出 deinit / dealloc 提示，再次摇动恢复；退后台再回来不自动解除隐藏，重启仍等待摇动。重复摇动复用浮层，环境选择继续保留。
- `JobsDebugPanelDemoVC` 请求当前 `baseURL + /get`，超时 `3` 秒；失败、超时或无法解析时继续展示本地结果并可重试，后续成功响应自动覆盖。真机的 `127.0.0.1` 指设备本身，访问开发机须配置设备可达地址。
- 默认未加入全 App 弱网开关。开发设备可使用 [**Apple Network Link Conditioner**](https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/On_Demand_Resources_Guide/TestingPerformance.html) 的 `Settings > Developer` profile；应用内局部延迟模拟无法代替全网络带宽与丢包控制，[后台 Session 也不支持自定义 URLProtocol](https://developer.apple.com/documentation/foundation/urlsessionconfiguration/protocolclasses)。可参照 [Apple 演示](https://developer.apple.com/videos/play/tech-talks/111378/) 配置测试环境。

## <span id="jobs-toc-heading-44" data-jobs-toc="v2">九、本地 Pod、主工程集成与外部依赖治理 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-45" data-jobs-toc="v2">9.1、新工程的本地 Pod 目录 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsByPods/FeatureName@Pods/
├── Core/                       # 对外核心源码
├── Support/                    # 私有适配与桥接实现
├── Resource/                   # 图片、字体、音视频、strings、xcprivacy
├── FeatureName.h               # 根聚合头
├── FeatureName.podspec
├── README.md
└── LICENSE
```

- `Core`、`Support`、`Resource` 使用真实目录；不要靠 Xcode 虚拟 Group 掩盖磁盘结构。
- `Support` 默认不进入公开头；仅由 `Core` 或 Pod 内实现消费。
- 没有资源时不强制创建 `Resource`；存在资源时与 `Core` 平级，并通过独立 Bundle 交付。
- 新 Pod 优先使用 `JobsPodspecKit.rb` 统一默认值，但最终必须核对生成后的 podspec 是否符合真实目录和依赖。

### <span id="jobs-toc-heading-46" data-jobs-toc="v2">9.2、Podspec 职责 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 配置 | 规则 |
| --- | --- |
| `source_files` | 只覆盖真实源码，排除 README、脚本、Demo 和生成物。 |
| `public_header_files` | 只公开业务调用所需的最小头文件集合。 |
| `resource_bundles` | 功能资源使用独立 Bundle，调用方不假设 `NSBundle.mainBundle`。 |
| `dependency` | 写完整直接依赖，不依赖宿主的传递依赖。 |
| `platform` | 取该 Pod 真实最低系统版本，不机械复制宿主版本。 |
| `subspec` | 只为真实可选能力拆分，不用 subspec 隐藏循环依赖。 |

- [`Podfile.deps`](../../Podfile.deps) 的 `appCommon`、`gk`、`jx`、`ui`、`videoFunc` 等函数按能力管理依赖。新工程 `byJobsDo` 引入自建 Pod，老工程 `byJobs` 只列 `Texture`、`BRPickerView` 和 `DeviceKitByObjc` 三个手工托管依赖。
- `Podfile.deps` 只声明依赖，不放下载、改源码、生成工程或其它副作用逻辑。
- [`Podfile`](../../Podfile) 统一管理安装策略、Build Settings 和受控的安装钩子；安装期兼容补丁必须可定位、可失败提示、可随上游升级删除。

### <span id="jobs-toc-heading-47" data-jobs-toc="v2">9.3、依赖方向与调用边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 基础定义层不能依赖 UI 或业务功能层；功能 Pod 可以组合基础层，基础层不能反向依赖功能 Pod。
- Jobs DSL 链式方法除终止动作外都要返回可继续链下去的当前对象；子类专属 DSL 先于父类 DSL。
- 已有 Jobs 系统 API / Model 封装时，业务不再散落一套原生写法；缺失时先补封装，再回到调用方。
- 跨模块使用公开聚合头。实现细节和私有兼容头放在 `.m` 或模块内部，页面不要借用其他组件的 `Support`。
- 修改本地 Pod 后同步扫描宿主 import / 调用、其它 podspec、`Podfile.deps`、Demo、README、本文和 CodeSnippets。

### 9.4、<span id="oc-modules">老工程的直接集成与模块对应</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 能力 | 新工程，以下相对 `JobsByPods/` | 老工程，以下相对仓库根 |
| --- | --- | --- |
| 属性宏与 Block 签名 | `JobsOCDefs@Pods/JobsDefines.h`、`JobsBlock@Pods/JobsBlock.h` | `Libs/OCBaseConfig/JobsOCDefs/JobsDefines.h`、`Libs/OCBaseConfig/JobsBlock/Core/JobsBlock.h` |
| 工厂、控件和页面基座 | `JobsMakes@Pods/`、`JobsByOCPods@Pods/`、`JobsBaseUI@Pods/` | `Libs/JobsOCBaseCustomizeUIKitCore/` 下同名聚合头 |
| 系统 DSL | `JobsOCDSL@Pods/JobsOCDSL.h` | `Libs/JobsOCDSL/JobsOCDSL.h` 与 `Libs/JobsOCBaseCustomizeUIKitCore/` 下控件分类 |
| 模型 DSL | `JobsModelDSL@Pods/JobsModelDSL.h` | `JobsOCBaseConfigDemo/业务逻辑/Common/JobsModel/JobsModelDSL.h` |
| 调试、搜索、键盘、网络长连接、计时 | `JobsDebugPanel@Pods/`、`JobsOCSearcher@Pods/`、`JobsOCKeyboardMgr@Pods/`、`JobsOCWebSocket@Pods/`、`JobsOCTimerMgr@Pods/` | `Libs/OCBaseConfig/JobsMixFunc/` 下同名功能目录 |
| 刷新 | `JobsOCRefresher@Pods/` | `Libs/JobsOCBaseCustomizeUIKitCore/UIScrollView/UIScrollView+Category/UIScrollView+JobsOCRefresher/` |

- 在老工程添加能力时，把源文件、资源、聚合头和 Demo 放回对应目录，确认 Xcode 文件引用、Target Membership、Compile Sources 与 Copy Bundle Resources。重命名或删除时同步清理菜单和调用点，不为这些能力新增本地 Pod。
- 外部依赖继续由 CocoaPods 管理。`Libs/JobsOCBaseCustomize3rdCore/` 是适配层，手工第三方仍留在隔离目录，不因能被主目标访问就作为自有源码维护。

## <span id="jobs-toc-heading-49" data-jobs-toc="v2">十、资源、多语言、隐私与 Widget <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-50" data-jobs-toc="v2">10.1、资源与多语言 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 宿主资源在 [`其他/Resources/`](../../JobsOCBaseConfigDemo/其他/Resources/)，按图片、字体、音视频、JSON、Lottie 和语言包等分类。新工程功能专属资源按 Pod 的 Bundle 规则交付，老工程核对主目标的资源拷贝阶段。
- `@"标题".jobsTr()` 执行翻译 Block，`@"标题".tr` 是兼容的取值入口。两者都取应用当前语言的文案。Display Name 和权限用途等系统文案来自 `InfoPlist.strings`。
- [语言包](../../JobsOCBaseConfigDemo/其他/Resources/语言包/) 的 `zh-Hans`、`zh-Hant`、`bo`、`en`、`ja`、`fr`、`es`、`de`、`ru`、`ko` 之外，还保留 `fil`、`fil-PH`。资源目录数量不能直接当作设置页的语言选项数。新增语言时同时核对 `Localizable.strings`、`InfoPlist.strings`、target membership 和缺失 key。
- 本地图、网络图、SVG、Icon Font 和 Unicode 图标优先经 Jobs 资源门面；新增入口图标优先从 [**iconfont**](https://www.iconfont.cn/) 选择并落入真实资源目录。例如 `@"默认头像".img` 读取两套工程都提供的图集。重命名资源时同步 Helper、菜单、Demo 和测试，图片缺失时要有兜底。
- Bundle 名是公开契约；资源 Pod 重命名时同步 podspec、访问 Helper、README、Demo 和测试。
- Markdown 文档浏览功能在新工程由 `JobsOCMarkdown` 本地 Pod 提供，老工程对应 `Libs/OCBaseConfig/JobsMixFunc/JobsOCMarkdown/`。宿主 Build Phase 扫描仓库内 Jobs 自有 `*.md`，保留相对目录并复制本地引用资源到 `JobsMarkdownDocuments.bundle`。设备端只读取该构建产物，不依赖开发机文件路径。

### <span id="jobs-toc-heading-51" data-jobs-toc="v2">10.2、权限、Entitlements 与隐私 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 权限 key 只在真实功能需要时启用，文案说明用途和用户收益；不保留空字符串或“以后可能用”的生产权限。
- `Info.plist`、`InfoPlist.strings`、Capabilities、Entitlements 和实际调用必须成套存在。
- 相机、麦克风、相册、蓝牙、后台音频和 App Group 等能力分别核对系统版本、拒绝态、后台行为和审核边界。
- 使用 Required Reason API 的自建组件，按实际归属提供 `PrivacyInfo.xcprivacy`。本地 Pod 在资源和 podspec 中声明，主工程集成时核对目标的资源阶段。第三方清单由上游维护。

### <span id="jobs-toc-heading-52" data-jobs-toc="v2">10.3、Widget Extension 与 App Group <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCWidgetShared/JobsOCWidgetSharedStore/` 提供 Objective-C 共享存储，源码同时加入 App 与 Widget Extension target，由扩展的桥接头供 Swift 时间线和视图读取。
- App 与 Widget 的 Entitlements 当前统一使用 `group.com.JobsOCBaseConfigDemo`。
- 宿主通过 `JobsOCWidgetSharedStore` 写入计数、更新时间和全局语言快照，再通过 `JobsWidgetCenterBridge` 请求 WidgetKit 刷新时间线。扩展通过同一存储生成条目和视图。语言切换时 `JobsSyncWidgetLanguage()` 保存翻译快照并调用 `JobsWidgetCenterBridge.jobsReloadTimelines()`。
- Widget target 保持 `APPLICATION_EXTENSION_API_ONLY = YES`，不能引用仅 App 可用的 API，也不能把宿主全部依赖拖进扩展。
- 完整验证需要在模拟器 / 真机桌面添加 Widget；宿主页中的预览不等于系统扩展已经运行。

## <span id="jobs-toc-heading-53" data-jobs-toc="v2">十一、网络、媒体、工具链与 CI <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### 11.1、<span id="oc-services">网络、数据、日志与生命周期</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 网络经 `JobsNetWorkTools`、[**YTKNetwork**](https://github.com/yuantiku/YTKNetwork) / [**AFNetworking**](https://github.com/AFNetworking/AFNetworking) 适配层等稳定门面接入；页面至少区分加载、成功、空、可重试失败、不可恢复失败和取消。
- `YTKNetworkExtra` 提供 `YTKBatchRequest.initByRequestArray(requests)` 和 `jobsMakeYTKChainRequest(...)` 等入口，普通请求、上传、批量和链式调用要按实际数据依赖选择。
- `JobsPostVC` 作为图文草稿编辑 Demo，只提供文字、相册选择与本地草稿保存 / 恢复，不承诺上传或服务端发布；`JobsOCTools` 公开入口不包含 VPN 配置样例。
- 数据按业务选择 Realm、FMDB、文件、UserDefaults 或 Keychain；明确线程、迁移、加密、过期和清理策略。
- CocoaLumberjack 等日志要结构化并脱敏；Debug 打印不能成为 Release 唯一观测手段。
- 定时器、录音录像、WebSocket、视频帧队列、WebView、通知与观察者必须有停止、清理和前后台策略。
- 列表多 Timer 用 `JobsTimerMgr` 的 `scopeIdentifier` 归组。Cell 解绑时按创建时保存的实例清理，倒计时依赖 Model 的绝对 `endAt`，详见[计时器](#oc-timer)。
- 开屏支持本地图 / GIF / 远程图、本地视频和远程视频时，失败路径要可降级，不能阻塞根页面可用性。

#### <span id="jobs-toc-heading-55" data-jobs-toc="v2">11.1.1、请求的先后关系与取消 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`YTKNetworkStudyVC.m` 调用的是宿主 Demo 的 `JobsYTKDemoService`。`runRelayForVerb:completion:` 让第二个请求使用第一个响应，`runParallelForVerb:completion:` 并发执行两个独立请求，按请求顺序交回结果。两者都在主线程启动，返回 `JobsYTKDemoRun`。这两个入口属于 Demo，并未由 `YTKNetworkExtra` 导出。

```objc
JobsYTKDemoRun *previous = self.activeRun;
if (previous) {
    previous.cancel();
}
_activeRun = [JobsYTKDemoService runParallelForVerb:JobsYTKDemoVerbGET
                                        completion:completion];
```

`completion` 的类型是 `JobsYTKDemoCompletion`，接收结果字典数组和可空错误。取消后不再执行完成回调，页面要在取消路径单独结束加载状态。重试前先清理上一轮任务，避免旧结果覆盖当前页面。

[WebSocket 示例](../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据、网络与文本/Demo@WebSocket/JobsWebSocketDemoVC/JobsWebSocketDemoVC.m) 由页面强持有 `JobsOCWebSocketClient`，代理为弱引用。`URL` 使用宿主提供的有效服务地址。连接动作和收包分别放在按钮回调和 `JobsOCWebSocketClientDelegate` 中。

```objc
_client = [[JobsOCWebSocketClient alloc] initWithURL:URL]
    .byDelegate(self);
self.client.connect();
```

`connect()`、`connectWithURL(URL)` 和 `disconnect()` 都是终止动作。等状态回调确认连接成功后再用 `[client sendText:text error:&error]`，检查布尔结果和错误。页面离开时先检查实例，再执行 `disconnect()`。

#### 11.1.2、<span id="oc-timer">计时器、作用域与复用</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`JobsOCTimer.h` 提供 `jobsMakeTimer(...)` 和 `JobsTimer`。`JobsOCTimerMgr.h` 另外导出 `JobsTimerMgr` 及其 DSL，便于同一页面管理多个任务。选择内核时看调度需求。

| `JobsTimerType` | 对应机制 | 典型用法 |
| --- | --- | --- |
| `JobsTimerTypeNSTimer` | `NSTimer` | 随 RunLoop 调度的周期工作 |
| `JobsTimerTypeGCD` | `dispatch_source_t` | 按指定队列轮询或倒计时 |
| `JobsTimerTypeDisplayLink` | `CADisplayLink` | 跟随屏幕刷新节奏 |
| `JobsTimerTypeRunLoop` | `CFRunLoopTimer` | 由 RunLoop 模式管理的计时 |

[列表倒计时](../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@Timer/Demo@JobsTimer/ViewController/JobsMultiTimerTableDemoVC/JobsMultiTimerTableDemoVC.m) 把页面实例标识作为 `scope`，每行使用独立的 `identifier`。`remaining` 由截止时间减去当前时间得到，只为剩余时间大于零的行建任务。

```objc
JobsTimerMgr *manager = JobsTimerMgr.shared();
manager.byUpsertScopedTimer(identifier,
                            scope,
                            JobsTimerTypeGCD,
                            JobsTimerBackgroundPolicyPauseAndResume,
                            NO,
                            ^(JobsTimer *timer) {
                                timer.byTimerStyle(TimerStyle_anticlockwise)
                                    .byStartTime(remaining)
                                    .byTimeInterval(1)
                                    .byQueue(dispatch_get_main_queue());
                            },
                            nil)
    .byOnTick(identifier, ^(CGFloat seconds) {
        JobsLog(@"%.0f", seconds);
    })
    .byStart(identifier);
JobsTimer *expectedTimer = manager.timerForIdentifier(identifier);
```

- 示例把 `startImmediately` 设为 `NO`，先注册回调再启动。`byOnTick` 可以叠加，不在每次重绘时重复注册。只需一个任务时可参考 [计时管理器 Demo](../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@Timer/Demo@JobsTimer/ViewController/JobsOCTimerMgrDemoVC/JobsOCTimerMgrDemoVC.m) 的 `byUpsertTimer`。
- 保存这次取得的 `expectedTimer`。解绑时若实例仍存在，执行 `[manager stopAndRemove:identifier expectedTimer:expectedTimer]`。如果等到解绑时才重新查同名任务，可能误删复用后注册的新实例。
- 页面离开用 `manager.pauseScope(scope)`，回来用 `manager.resumeScope(scope)`，只恢复由该作用域暂停的任务。页面销毁时用 `manager.stopAndRemoveScope(scope)`。这些入口返回数量，需要继续链式调用时选择 `byPauseScope`、`byResumeScope`、`byStopAndRemoveScope`。

#### 11.1.3、<span id="oc-refresh">下拉刷新、上拉加载与动画替换</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[刷新 Demo](../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@JobsOCRefresher/JobsOCRefresherDemoVC/JobsOCRefresherDemoVC.m) 通过 `UIScrollView+JobsOCRefresher` 给已有列表加刷新能力。`reload` 是业务提供的无参 `JobsOCRefreshActionBlock`，需要访问页面时弱捕获。以下只演示挂载，状态收尾由异步请求的结果决定。

```objc
JobsOCRefreshConfig *header = JobsOCRefreshConfig.defaultHeaderConfig();
header.byShowsInfo(YES)
    .byEnablesHaptics(YES);
[scrollView jobs_byRefreshHeaderWithConfig:header
                                   action:reload];
```

- 默认配置可直接用 `scrollView.jobs_byRefreshHeaderWithAction(reload)`，底部对应 `jobs_byRefreshFooterWithAction`。横向两侧通过 `jobs_bySideRefreshAt:config:action:` 指定方向与动作。
- 程序触发用 `[scrollView jobs_switchRefreshAt:JobsOCRefreshPositionHeader toState:JobsOCRefreshStateRefreshing]`，成功回到 `JobsOCRefreshStateIdle`，失败转入 `JobsOCRefreshStateFailed`，底部无更多数据使用 `JobsOCRefreshStateNoMoreData`。
- 原位换动画用 `jobs_replaceRefreshAnimator:atPosition:`。动画对象需遵循 `JobsRefreshAnimatorProtocol`，传 `nil` 恢复 `JobsSystemRefreshView`。具体素材由 `JobsFuseAnimation` 负责。卸载用 `scrollView.jobs_removeRefreshAt(JobsOCRefreshPositionHeader)`。

### <span id="jobs-toc-heading-58" data-jobs-toc="v2">11.2、依赖图、CodeGraph 与 CI <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `.官网/Dependencies/graph.json` 在安装或更新成功后同步，声明图包含测试规格。结合锁定关系、`specs[].testOnly` 与实际使用点判定影响。老工程的直接集成关系以主工程和实际调用为准。
- 仓库存在 `.codegraph/` 时，理解符号、调用路径和改动影响优先使用 CodeGraph；索引不能替代编译器和测试。
- 从 [工程辅助脚本](../../Scripts/ScriptsByPods/README.md) 查找当前工程实际提供的依赖分析、边界审计与自动化测试入口，按各脚本 README 的适用条件执行。
- GitHub Actions 通过 workspace + App Scheme 构建 iOS Simulator，并独立生成 OC 协议关系图。
- CI 与脚本不能写死个人证书、Cookie、Token 或本机缓存；可选增强缺失时要显式降级或给出可诊断错误。

## <span id="jobs-toc-heading-59" data-jobs-toc="v2">十二、新项目落地清单 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-60" data-jobs-toc="v2">12.1、工程与启动 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [ ] 修改 App、Tests、UITests、Widget target、Scheme、Bundle ID、Display Name、Team、版本号和 AppIcon。
- [ ] 统一部署目标、静态链接、Build Settings 和 User Script Sandboxing。
- [ ] `AppDelegate` 只保留生产需要的进程级初始化，`SceneDelegate` 只处理 Window 和 Scene 生命周期。
- [ ] 根控制器统一从 `JobsOCMakeAppRootViewController()` 返回；登录态、深链、推送和开屏通过可测试入口编排。
- [ ] 多 Scene 场景下，主题、语言、根切换和全局浮层覆盖全部 Window。

### <span id="jobs-toc-heading-61" data-jobs-toc="v2">12.2、Pod、组件与业务 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [ ] 在 `Podfile.deps` 修改 target 名，删除不需要的外部依赖、功能 Pod 和 Demo 能力。
- [ ] 新工程检查 `JobsByOCPods` 对 `JobsBaseUI`、`JobsOCDSL` 等直接依赖，避免反向引入。老工程核对 `Libs/`、聚合头、文件引用和目标成员。
- [ ] 页面使用属性 + 懒加载 + `jobsMakeXxx` + JobsOCDSL / JobsModelDSL + Masonry。
- [ ] 按钮可见标题、图片、背景和圆角统一走 `jobsResetBtn*` 管线，事件使用 `onClickBy`。
- [ ] 网络、缓存、日志、计时器、权限、通知和媒体分别通过稳定门面接入。
- [ ] 独立功能有独立 Demo 页面、根入口和图标映射；不以空壳或聚合 Workbench 作为完成标准。

### <span id="jobs-toc-heading-62" data-jobs-toc="v2">12.3、资源、测试与交付 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [ ] 删除靶场无关的大资源、权限、语言、后台模式、Widget 和 App Group。
- [ ] 对账 `Info.plist`、`InfoPlist.strings`、`Localizable.strings`、Entitlements、Capabilities 和实际调用。
- [ ] 自建 Pod 资源使用独立 Bundle；Privacy Manifest 跟随真实使用 API 的 Pod。直接集成时核对主目标中的 Privacy Manifest 和资源成员。
- [ ] Unit Tests 覆盖纯逻辑、解析、缓存键和状态机；UI Tests 覆盖启动、根入口、主题、语言和关键导航。
- [ ] README、本文、Pod README、CodeSnippets 与真实 API 对齐；Pod 变化后重新生成依赖图并确认无循环依赖。

## <span id="jobs-toc-heading-63" data-jobs-toc="v2">十三、验证、风险与持续维护 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

新工程的 `JobsOCStabilitySupport` 为隔离测试宿主提供场景支持。安装 hook 为 AppHost 补静态框架链接并保留从 plist 加载的 Scene 类，普通 App 使用自身 SceneDelegate。老工程在 `Libs/OCBaseConfig/JobsMixFunc/JobsOCStabilitySupport/` 管理对应源码。刷新配置、状态和动画替换见[刷新组件](#oc-refresh)。

设备安全检测由 `JobsOCDeviceGuard` 承接，新工程由 `Podfile.deps` 引入 `JobsByPods/JobsOCDeviceGuard@Pods`，老工程由 `Libs/OCBaseConfig/JobsMixFunc/JobsOCDeviceGuard` 直接加入主目标。公开入口聚合头 `JobsOCDeviceGuard.h` 导出配置、检测器和只读报告；配置支持 `bySandboxWriteProbeEnabled`、`byMinimumDetectedCategories`，专有配置 Block 类型由 `JobsBlock` 前向声明，避免依赖倒置。检测器每次重新执行，异步完成回到主线程；Demo 单独展示证据并在敏感动作前复检，不接管安装过程或自动退出 App。特征路径通过 `access(F_OK)` 查询，镜像按当前进程已加载库文件名精确匹配，写探测默认关闭。零命中但检查失败返回 `indeterminate`；模拟器、Mac Catalyst 与 Mac 上运行的 iOS App 返回 `unsupported`。`shouldRestrict` 是仅 `noIndicators` 建议放行的保守数据值。

宿主的[启动门禁](../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@补充资料与示例/Demo@JobsDeviceGuardLaunch/JobsOCDeviceGuardLaunchGate/JobsOCDeviceGuardLaunchGate.h) 由 `JobsOCDeviceGuardLaunchGate` 执行，声明在宿主中。`AppDelegate` 的首个启动步骤调用 `prepare()`，同步只读检测一次，默认仅 `report.isJailbroken` 命中时提前返回 `YES`，跳过后续显式业务初始化；Scene 在正常根页面与开屏创建前显示其独立全屏原生拦截页。`configurePolicy:blockedViewControllerFactory:` 预留策略和页面工厂，首次判定后冻结，`decision` 保存报告和 `blocked`。现有生命周期、活动恢复及异步开屏遵守该启动判定；其它结果按当前策略继续启动，登录、支付和每次请求未逐项接拦截器。

### <span id="jobs-toc-heading-64" data-jobs-toc="v2">13.1、低副作用静态检查 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
git diff --check -- \
  'OCDoc.md/OC工程项目框架配置方案@Jobs.md/OC工程项目框架配置方案@Jobs.md'

plutil -lint \
  JobsOCBaseConfigDemo/Info.plist \
  JobsOCBaseConfigDemo/其他/JobsOCBaseConfigDemo.entitlements \
  JobsOCWidgetExtension/Info.plist \
  JobsOCWidgetExtension/JobsOCWidgetExtension.entitlements

ruby -c Podfile
ruby -c Podfile.deps
```

- Markdown 同时检查标题层级、代码围栏、相对图片、内部锚点、专有名词链接和列表缩进。
- 改动 `.m` 时可以先用 Clang 做定向语法检查，但它不能替代完整模块编译。
- 改动 podspec 时先做 Ruby 语法 / spec 解析和直接依赖扫描，再按需运行安装与依赖图谱。
- Xcode 工程引用可用 `xcodeproj` 解析并核对 target；解析成功不能代替真实 workspace 构建。

### <span id="jobs-toc-heading-65" data-jobs-toc="v2">13.2、按风险升级验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 变更类型 | 最低验证 | 完整验证 |
| --- | --- | --- |
| 纯文档 | 标题、围栏、链接、示例 API、`git diff --check` | 对照当前源码与工程配置人工通读。 |
| OC 源码 | 定向语法和调用扫描 | 对应 Pod 或主工程 Scheme 编译与相关测试。 |
| 主工程集成 | 文件、聚合头、pbxproj、Target Membership 扫描 | workspace `-list`、真实 Scheme 构建。 |
| 外部 Pod | Ruby 语法与依赖声明扫描 | `pod install`、workspace 构建和相关测试。 |
| Pod / podspec | Ruby / spec 解析、直接依赖扫描 | `pod install`、workspace `-list`、真实 Scheme 构建。 |
| 资源 / 权限 | 路径、声明、Info、Entitlements | 最终 Bundle、拒绝态、前后台与审核场景验证。 |
| UI / 主题 / 生命周期 | 调用链、约束和状态检查 | 模拟器 / 真机覆盖全状态，不能以静态检查冒充视觉证据。 |
| Widget / App Group | Entitlements、共享 key、Extension API 检查 | 系统桌面添加 Widget、写入共享状态并刷新 Timeline。 |

- `pod install`、`xcodebuild`、清缓存和下载依赖等有副作用命令，只在任务确实需要时执行并明确范围。
- 静态通过、工程解析通过、Pod 编译通过、App 编译通过、模拟器表现和真机表现是不同证据，交付时分别说明。

### <span id="jobs-toc-heading-66" data-jobs-toc="v2">13.3、风险与文档防漂移 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 不把业务 UI、历史网格算法、动画状态机直接搬进公共 DSL。
- 不在公开头中为方便调用扩大 import；私有实现留在 `.m` 或 `Support`。
- 不通过重复定义父类属性解决链式返回类型；应修正返回类型和调用顺序。
- 新增或修改底层自建 API 时，同步 OC 新老工程对应实现、公开头、相关 Pod / 根 README、宿主 Demo、两份《OC工程项目框架配置方案@Jobs.md》以及公共 Xcode 代码块目录 `~/Library/Developer/Xcode/UserData/CodeSnippets`；没有对应项也要完成检索并在交付中说明。
- Swift 底层自建 API 按相同流程同步 Swift 实现、相关 README / Demo、`SwiftDoc.md/Swift工程项目框架配置方案@Jobs.md/Swift工程项目框架配置方案@Jobs.md` 和同一个公共 Xcode CodeSnippets 目录。
- 修改启动、根容器、主题、语言或 Widget 时同步生命周期验证项。
- 文档示例应能直接复制，但调用方仍要显式保留所属模块的最小 import、依赖和系统版本边界。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
