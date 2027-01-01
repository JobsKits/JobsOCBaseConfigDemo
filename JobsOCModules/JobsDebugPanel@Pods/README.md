# `JobsDebugPanel` 调试面板

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、功能与操作](#jobs-toc-heading-2)
- [二、目录与公开边界](#jobs-toc-heading-3)
- [三、Debug 集成](#jobs-toc-heading-4)
- [四、AppDelegate 链式配置](#jobs-toc-heading-5)
- [五、环境与窗口状态](#jobs-toc-heading-6)
- [六、Demo、离线与弱网边界](#jobs-toc-heading-7)
- [七、资源来源与许可](#jobs-toc-heading-8)
- [八、架构脉络与关键设计](#jobs-toc-heading-9)
  - [8.1、职责与运行关系](#jobs-toc-heading-10)
  - [8.2、设计边界与阅读顺序](#jobs-toc-heading-11)
- [九、验证与迁移](#jobs-toc-heading-12)
- [十、目录计数与安装边界](#jobs-toc-heading-13)
- [十一、本轮单元验证](#jobs-toc-heading-14)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：177（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**浮动调试面板**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsDebugPanel/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

把环境选择和常用调试动作集中在应用内悬浮入口，切换时通知宿主更新配置。

**适用环境**　`JobsDebugPanel 1.0.0` · `iOS 12.0 及以上`　[JobsDebugPanel.podspec](./JobsDebugPanel.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)、[JobsByOCPods](../JobsByOCPods@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[Masonry](https://github.com/SnapKit/Masonry)、[XYColorOC](https://github.com/RayJiang16/XYColor)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsDebugPanel', :path => './JobsOCModules/JobsDebugPanel@Pods', :configurations => ['Debug']
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsDebugPanel
```

**调用示例**　示例地址指设备自身。在调试启动流程中配置，宿主通过 byEnvironmentChanged 更新请求配置，进行中的请求不会自动重发。

```objc
#import <JobsDebugPanel/JobsDebugPanel.h>

#if DEBUG
JobsDebugEnvironment *local = JobsDebugEnvironment.new
    .byIdentifier(@"local")
    .byTitle(@"本地开发")
    .byBaseURL(@"http://127.0.0.1:18080");
JobsDebugPanelManager.sharedPanel.byEnvironments(@[local])
    .byDefaultEnvironmentIdentifier(@"local")
    .start();
#endif
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsDebugPanel"]
  P --> A["JobsDebugPanelManager"]
  A --> B["选择环境并通知宿主"]
  P -.-> D["JobsBaseUI · JobsByOCPods 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["调试环境列表"] --> B["JobsDebugPanelManager"] --> C["选择环境并通知宿主"] --> D["后续请求使用新地址"]
```

**数据库与版本**　NSUserDefaults 保存当前环境的标识符，调试面板恢复时再从宿主配置匹配环境，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsDebugPanel.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsDebugPanel.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsDebugPanel@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsDebugPanel` 是 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 自建本地 [**CocoaPods**](https://cocoapods.org/) 模块。它在 `Debug` 构建中提供位于应用页面上方的圆形 `UIButton`、环境切换列表和有序自定义动作。`Release` 宿主不链接这个 Pod，也不初始化调试入口。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、功能与操作 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

1、启动 App 后默认隐藏圆形按钮；摇动手机后，每个处于前台的业务 Scene 显示一个入口。重复摇动复用已有浮层，按钮只使用随 Pod 打包的背景图。

2、首次点击按钮，从当前业务导航容器 `push` 出 `UITableView` 调试页面。当前页面没有导航容器时，以带关闭入口的导航容器模态展示调试页；其内部页面继续 `push`。再次点击同一圆形按钮会关闭调试流程并返回打开前的页面，之后可以重新打开。

菜单与环境页在出现前准备好导航标题、返回或关闭入口及宿主主题按钮，表格顶部直接约束到当前导航栏底边，首屏列表位置保持稳定。

3、按钮可拖动，位置限制在业务窗口安全区内，旋转后重新钳制到可见范围。拖动不会触发点击或长按；每个 Scene 的位置只在当前浮层内保存，不持久化。

4、长按按钮 `0.8` 秒隐藏全部悬浮入口；只隐藏窗口并保留控制器与拖动位置，不弹出 deinit / dealloc 提示。再次摇动手机即可恢复，退到后台再回前台不自动解除隐藏；重新启动 App 后仍默认隐藏。

5、默认第一行是“App 环境切换”，点击后 `push` 二级环境列表，显示备注和完整 URL，当前环境用勾选标记。

6、其余行来自 `JobsDebugAction` 数组，先配置的有效动作先显示；标题必填，图片可选，点击行为由调用方提供。无标题或无行为的动作不进入列表。

7、Demo、调试页、环境页、导航、表格和弹窗读取宿主 `JobsThemeCenter` 的有效主题；已打开页面在 `JobsThemeDidChangeNotification` 到达时立即刷新。宿主当前提供白天 / 黑夜两种主题；系统与 App 自选主题不一致时仍以 App 为准。

独占输入界面可调用 `JobsDebugPanelManager.sharedPanel.byFloatingEntrySuppressionOwner(self)` 暂停浮层及调试页展示，退出时传入 `nil`。抑制期间摇动、窗口和前后台刷新均不会恢复入口，也不改写长按隐藏状态；解除后按进入前的隐藏规则恢复。该状态只在内存中保留，owner 为弱引用。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、目录与公开边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

公开调用统一从 [JobsDebugPanel.h](./JobsDebugPanel.h) 进入；中文架构见[架构脉络与关键设计](#jobs-architecture)。同一能力在 OC `byPods` 分支和 <u>[**Swift**](https://www.swift.org/)</u> 工程下沉为本地 Pod，OC `main` 分支直接放入主工程功能目录。[**SwiftUI**](https://developer.apple.com/xcode/swiftui/) 工程使用独立的 `JobsSwiftUIDebugPanel` 本地 Pod，以 `Button`、`List` 和 `NavigationStack` 实现对应界面与导航。

```text
JobsDebugPanel@Pods/
├── Core/  # 公开入口与核心实现，18 个文件
│   ├── JobsDebugEnvironment/                 # 公开：环境 Model 与 DSL
│   ├── JobsDebugAction/                      # 公开：动作 Model 与 DSL
│   ├── JobsDebugPanelManager/                # 公开：配置、状态与展示入口
│   ├── JobsDebugPanelVC/                     # 公开：调试列表页面
│   ├── JobsDebugEnvironmentsVC/              # 内部：二级环境页面
│   ├── JobsDebugPanelCell/                   # 内部：可复用列表 Cell
│   ├── JobsDebugPanelNavigationController/   # 内部：无导航容器时的展示
│   ├── JobsDebugOverlayVC/                   # 内部：透明浮层与圆形按钮
│   └── JobsDebugOverlayWindow/               # 内部：窗口层级与触摸穿透
├── Resource/  # 非代码资源，6 个文件
├── JobsDebugPanel.h                         # 根聚合头
├── JobsDebugPanel.podspec
├── JobsPodspecKit.rb
├── LICENSE
└── README.md
```

公开契约只有环境 Model、动作 Model、Manager 和调试列表 VC。其余 `Core` 类型通过 `private_header_files` 保持为实现细节，调用方不直接依赖浮层、Cell 和二级页面。当前没有单独的支援代码，因此不建立空 `Support` 目录；`Resource` 与 `Core` 平级。

Swift Package 构建优先从模块资源包读取调试悬浮按钮图片，继续保留 CocoaPods 的 `JobsDebugPanelResources.bundle` 查找入口。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、Debug 集成 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在宿主的 [Podfile.deps](../../Podfile.deps) 显式限制构建配置：

```ruby
pod 'JobsDebugPanel', :path => './JobsOCModules/JobsDebugPanel@Pods', :configurations => ['Debug']
```

在 `AppDelegate.h` 引入聚合头，导入和实现调用都保留 `#if DEBUG`：

```objc
#if DEBUG
#if __has_include(<JobsDebugPanel/JobsDebugPanel.h>)
#import <JobsDebugPanel/JobsDebugPanel.h>
#else
#import "JobsDebugPanel.h"
#endif
#endif
```

[Podfile](../../Podfile) 只为 `JobsDebugPanel` target 的 `Debug` 配置补充继承的 `DEBUG=1`，不修改 `Release` 宏。框架的声明和实现也受 `#if DEBUG` 保护。只有安装配置、宿主调用和框架条件编译同时对齐，才能保持 Debug 可用、Release 无入口。

直接依赖以 [JobsDebugPanel.podspec](./JobsDebugPanel.podspec) 为准：`JobsBaseUI`、`JobsByOCPods`、`JobsBlock`、`JobsOCDefs`、`JobsOCDSL`、`JobsMakes`、[**Masonry**](https://github.com/SnapKit/Masonry)、`XYColorOC`。`JobsByOCPods` 提供页面标题等当前实际使用的公开 DSL，不能依赖宿主偶然引入。图片进入 `JobsDebugPanelResources.bundle`，不混入源码 glob。CocoaPods 的配置筛选[不会自动限制传递依赖](https://guides.cocoapods.org/syntax/podfile.html#pod)；这里的基础依赖同时供业务模块使用，继续按宿主自身需求保留。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、AppDelegate 链式配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

环境模型把稳定标识、备注和 URL 收口；动作模型把标题、可选图片和行为收口。请在主线程完成配置，并把 `start()` 放在完整配置链的末尾。`start()` 注册摇动事件与窗口生命周期监听，启动时不显示悬浮入口。

```objc
#if DEBUG
JobsDebugPanelManager.sharedPanel
    .byEnvironments(@[
        JobsDebugEnvironment.new
            .byIdentifier(@"local")
            .byTitle(@"本地开发 · 18080")
            .byBaseURL(@"http://127.0.0.1:18080"),
        JobsDebugEnvironment.new
            .byIdentifier(@"httpbin")
            .byTitle(@"HTTPBin 回显环境")
            .byBaseURL(@"https://httpbin.org"),
        JobsDebugEnvironment.new
            .byIdentifier(@"postman")
            .byTitle(@"Postman 回显环境")
            .byBaseURL(@"https://postman-echo.com")
    ])
    .byDefaultEnvironmentIdentifier(@"local")
    .byEnvironmentChanged(^(JobsDebugEnvironment *environment) {
        // 把 environment.baseURL 同步到宿主网络配置，后续请求读取这个值。
        NSLog(@"调试环境：%@ · %@", environment.title, environment.baseURL);
    })
    .byActions(@[
        JobsDebugAction.new
            .byTitle(@"记录当前环境")
            .byImage(nil)
            .byAction(^(UIViewController *source) {
                JobsDebugEnvironment *environment =
                    JobsDebugPanelManager.sharedPanel.currentEnvironment;
                NSLog(@"当前环境：%@ · %@", environment.title, environment.baseURL);
            })
    ])
    .start();
#endif
```

`byEnvironmentChanged` 在启动恢复环境和用户选择环境时调用。框架同时发布 `JobsDebugEnvironmentDidChangeNotification`，通知的 `object` 是选中的 `JobsDebugEnvironment`。框架不改写第三方网络单例、不重放已经发出的请求；宿主通过回调或通知更新自己的网络配置，新请求再使用当前 URL。

`JobsDebugAction` 的行为收到当前调试页面 `UIViewController`，可以继续使用它的导航容器打开自定义功能页面。`byActions` 按数组顺序覆盖当前自定义动作列表，默认环境入口始终在首行。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、环境与窗口状态 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 状态 | 保存位置 | 行为 |
| --- | --- | --- |
| 环境配置 | Manager 的配置快照 | 只接受带有效 host 的 HTTP / HTTPS URL；相同 identifier 保留首次配置，无 identifier 时使用 URL。 |
| 当前环境 | 当前进程与 `NSUserDefaults` | 持久化 identifier；启动优先恢复仍在配置内的旧值，再找默认 identifier，最后取首个有效环境。 |
| 自定义动作 | Manager 的配置快照 | 标题、可选图片和行为一起复制，保持有效数组顺序。 |
| 入口显隐 | 当前进程的内存标志 | 启动隐藏，摇动显示；长按隐藏全部 Scene 的入口，再次摇动恢复，不与环境持久化混在一起。 |
| 入口位置 | 每个浮层的内存状态 | 安全区内拖动，按钮边缘与安全区留出 `8` 点距离；旋转重新钳制，浮层重建后恢复默认位置。 |
| 浮层窗口 | 按 Scene session identifier 管理 | 首次摇动后各前台 Scene 独立挂载；业务宿主 Window 更换时重建绑定，Scene 退出时清理。 |

没有有效环境时，二级列表显示完整的按钮空态与重新加载入口。旧式 App 生命周期在没有 Scene 的情况下使用当前业务 Window，不能只按系统版本推断一定存在 Scene。

浮窗为 `BaseButton` 显式创建并绑定平移手势，同时启用其拖动开关，避免合成的 `panGR` 属性覆盖系统视图分类的惰性创建。透明浮层只截获圆形按钮区域，其余触摸交回下层业务 Window。浮层不抢 `keyWindow`；导航从按钮所属业务 Window 的当前页面开始，不从任意 `connectedScenes.first` 跨 Scene 跳转。`showFrom(...)` 只负责打开，已存在调试导航流程时不会重复压入。浮动按钮使用 `toggleFrom(...)`：首次打开，再次点击关闭整个调试流程，环境页、自定义动作页及其 Alert / sheet 一并退出，返回打开前的业务页；无导航容器时关闭备用模态导航容器。返回后可再次打开，按当前 Scene 的实际导航栈查询状态。

主题使用宿主语义颜色与主题通知，导航、Demo、系统弹窗同步有效明暗样式；表格、Cell 内容、选中态、分隔线和页脚同时刷新，原生视图 trait 跟随宿主主题，系统与 App 自选明暗不一致时也保持可读。浮动按钮的无障碍文案随打开 / 关闭状态显示下一次点击动作。面板不会自行持久化另一份主题选择；宿主将系统变化归入自身有效主题时，面板通过同一通知刷新。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、Demo、离线与弱网边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

宿主 Demo 使用本地 `18080`、`https://httpbin.org` 和 `https://postman-echo.com` 三个环境；选择环境后，请求示例读取当前 `baseURL` 请求 `/get`，超时为 `3` 秒。网络失败、超时或响应不能解析时显示本地示例结果，保留重试入口；后续请求成功自动使用真实响应。环境选择与菜单本身不需要服务器，断网也可演示。

本地地址 `127.0.0.1` 指运行 App 的设备本身；需要真机访问开发机服务时，应在 `AppDelegate` 改成该设备可达的开发机地址。未启动本地服务时，Demo 的本地回退仍可用。

框架没有默认加入全 App 弱网开关。普通调试 Pod 的公开请求扩展无法覆盖全 App 的带宽、丢包和所有网络栈；[**Apple Network Link Conditioner**](https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/On_Demand_Resources_Guide/TestingPerformance.html) 在开发设备的 `Settings > Developer` 中配置真实网络 profile。`URLProtocol` 仅是参与对应 Session 的协议处理扩展，Apple [明确说明后台 Session 不支持自定义 URLProtocol](https://developer.apple.com/documentation/foundation/urlsessionconfiguration/protocolclasses)。需要局部请求延迟或故障演示时，可通过自定义动作接入宿主自己的可控请求层，并明确其覆盖范围。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、资源来源与许可 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

按钮首先按规则检索 [**iconfont**](https://www.iconfont.cn/)；无法取得可核实具体作者许可的合适结果后，使用 [**Ant Design Icons**](https://github.com/ant-design/ant-design-icons) 官方 [`filled/bug.svg`](https://github.com/ant-design/ant-design-icons/blob/master/packages/icons-svg/svg/filled/bug.svg)。原始路径嵌入自建金黄色圆底矢量图，离线渲染成 `240 × 240` PNG，圆外透明、图中没有标题文字。

运行时只读取 [Resource/JobsDebugPanelButton.png](./Resource/JobsDebugPanelButton.png)。版权为 Ant UED，适用 MIT 许可；完整许可保留在 [Resource/AntDesignIcons-LICENSE](./Resource/AntDesignIcons-LICENSE)，检索、原始来源与渲染说明见 [Resource/SOURCE.txt](./Resource/SOURCE.txt)。框架源码自身许可见 [LICENSE](./LICENSE)。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">8.1、职责与运行关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

<table>
  <thead>
    <tr><th>层级</th><th>负责什么</th><th>数据与调用流向</th></tr>
  </thead>
  <tbody>
    <tr><td>宿主 AppDelegate</td><td>声明环境、默认标识、自定义动作与环境变化回调</td><td>环境 Model / 动作 Model → Manager 配置链 → start()</td></tr>
    <tr><td>进程状态 Manager</td><td>校验快照、恢复环境、保存 identifier、管理入口显隐状态</td><td>启动恢复 / 用户选择 → 当前环境 → 回调与通知 → 宿主后续请求</td></tr>
    <tr><td>Scene 浮层</td><td>绑定当前业务 Window、创建透明高层窗口、只截获按钮触摸</td><td>摇动与 Scene 生命周期 → 每个 Scene 的 OverlayWindow → 圆形 UIButton</td></tr>
    <tr><td>调试菜单页面</td><td>首行环境入口、自定义动作、可复用 Cell</td><td>UIButton 点击 → 当前业务导航 push → UITableView → 对应动作</td></tr>
    <tr><td>二级环境页面</td><td>展示备注 / URL、标记当前值、处理空态与重新加载</td><td>选择配置项 → Manager.selectEnvironment → 持久化 → 列表更新</td></tr>
    <tr><td>宿主业务请求</td><td>消费当前 URL，处理成功响应、超时与本地演示回退</td><td>Demo 请求 /get → 真实结果或本地示例；请求策略留在宿主</td></tr>
  </tbody>
</table>

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">8.2、设计边界与阅读顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读环境 / 动作 Model，再读 Manager，最后读菜单与浮层。环境和菜单是进程级配置，窗口和导航属于各自 Scene；两种生命周期分开管理。长按隐藏只改变当前入口显隐，不删除已保存的环境；再次摇动恢复。兼容入口 `hideForCurrentLaunch()` 当前语义为“隐藏至下次摇动”，不会改变全局控制器销毁提示开关。

- [JobsDebugEnvironment.h](./Core/JobsDebugEnvironment/JobsDebugEnvironment.h)：稳定 identifier、备注和 URL。
- [JobsDebugAction.h](./Core/JobsDebugAction/JobsDebugAction.h)：标题、可选图片与点击行为。
- [JobsDebugPanelManager.h](./Core/JobsDebugPanelManager/JobsDebugPanelManager.h)：公开配置与状态入口。
- [JobsDebugPanelVC.h](./Core/JobsDebugPanelVC/JobsDebugPanelVC.h)：表格页面契约。
- [JobsDebugPanel.podspec](./JobsDebugPanel.podspec)：公开 / 私有头、依赖与资源边界。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">九、验证与迁移 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

1、静态检查 `*.podspec`、`Podfile` 和 `Podfile.deps` 的 [**Ruby**](https://www.ruby-lang.org) 语法，确认公开头和资源实际存在。

2、执行必要的 `pod install --no-repo-update` 后，重新打开 Pods 工程，核验 `PBXProject`、`JobsDebugPanel` target / scheme 与 `Development Pods` 的真实目录。

3、分别编译宿主 `Debug` 与 `Release`；Debug 核验按钮、两级页面和资源包，Release 核验链接参数、框架 / 资源复制列表没有此调试 Pod，并确认没有对应 Demo 入口。

4、运行覆盖环境恢复、无有效环境、动作顺序、业务页面触摸穿透、冷启动默认隐藏、摇动显示、重复摇动不叠加、长按隐藏且不弹 deinit / dealloc 提示、再次摇动恢复、长按后前后台切换仍隐藏、进程重启后仍隐藏、无导航容器展示和多 Scene 宿主 Window 更换。首次进入菜单及环境页时核验导航标题、返回或关闭入口和主题按钮已就绪，列表顶部在转场及滚动后位置一致。另需覆盖入口拖到四边、旋转后可见、拖动不打开菜单且不隐藏，以及菜单 / 环境页 / 自定义动作页 / 弹窗再次点圆按钮退出并重开，手动返回后按钮状态复原，Demo / 菜单 / 环境页 / 弹窗即时切换主题；分别验证系统黑夜 + App 白天、系统白天 + App 黑夜。仅编译通过不能代替这些运行时证据。

向 OC `main` 分支迁移时，只复制源码、资源、公开入口与说明到主工程功能目录，并添加 target 引用；不增加 `JobsDebugPanel` Pod。两侧 Model、配置 API、交互和资源内容保持一致，只有集成形态不同。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">十、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 18 | 18 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/` | 6 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级私有头模式：`Core/JobsDebugOverlay*/*.h`、`Core/JobsDebugEnvironmentsVC/*.h`、`Core/JobsDebugPanelCell/*.h`、`Core/JobsDebugPanelNavigationController/*.h`；相应实现照常编译，头文件不从公共聚合入口消费。

根级命名资源 bundle：`JobsDebugPanelResources.bundle`、`JobsDebugPanelPrivacy.bundle`；已有运行资源保持各自 bundle 查找合同。

隐私声明入口：[Resource/PrivacyInfo.xcprivacy](<./Resource/PrivacyInfo.xcprivacy>)，通过 `JobsDebugPanelPrivacy.bundle` 安装。声明类别与理由按该文件记录：

| API 类别 | 理由标识 | 当前代码用途 |
| --- | --- | --- | --- |
| `NSPrivacyAccessedAPICategoryUserDefaults` | `CA92.1` | 本应用本地偏好或状态的读取与保存 |

理由使用合同：`CA92.1`：仅供本 App 访问自身偏好。范围依据 [Apple 理由定义](https://developer.apple.com/documentation/bundleresources/app-privacy-configuration/nsprivacyaccessedapitypes/nsprivacyaccessedapitypereasons)。

该文件记录当前 Pod 使用的 API 类别；宿主仍需按自身实际调用和数据行为维护自己的声明。最终产物是否包含该命名 bundle，随独立 Pod 与主工程资源验收一起核对。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">十一、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

已有 Debug / Release 单 Pod 编译记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)；本 Pod 已配置独立 Stability 测试。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录；首屏导航与列表位置仍需按第九章完成宿主运行验收，既有编译记录不代表当前改动已通过验证。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsDebugPanel
```

`Stability` 测试入口为 `JobsDebugPanel-Unit-Stability`。在工作区选择该 scheme 后运行 Test。 该 Pod 的公开能力仅在 Debug 配置启用。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
