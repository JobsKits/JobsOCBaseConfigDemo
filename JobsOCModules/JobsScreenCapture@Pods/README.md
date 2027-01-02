# <span id="前言">`JobsScreenCapture`</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、Pod 定位](#jobs-toc-heading-2)
- [二、目录结构](#jobs-toc-heading-3)
- [三、公开能力](#jobs-toc-heading-4)
- [四、依赖与引用](#jobs-toc-heading-5)
- [五、风险边界](#jobs-toc-heading-6)
- [六、验证](#jobs-toc-heading-7)
- [七、架构脉络与关键设计](#jobs-toc-heading-8)
  - [7.1、设计目的与职责划分](#jobs-toc-heading-9)
  - [7.2、运行脉络](#jobs-toc-heading-10)
  - [7.3、关键设计与边界](#jobs-toc-heading-11)
  - [7.4、阅读与重建顺序](#jobs-toc-heading-12)
- [八、运行合同与失败边界](#jobs-toc-heading-13)
- [九、目录计数与安装边界](#jobs-toc-heading-14)
- [十、本轮单元验证](#jobs-toc-heading-15)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：99（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**视图截图与截屏观察**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsScreenCapture/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

生成指定视图的快照，并提供系统截屏通知观察、图片保存和敏感视图保护入口。

**适用环境**　`JobsScreenCapture 1.0.0` · `iOS 12.0 及以上`　[JobsScreenCapture.podspec](./JobsScreenCapture.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[Masonry](https://github.com/SnapKit/Masonry)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsScreenCapture', :path => './JobsOCModules/JobsScreenCapture@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsScreenCapture
```

**调用示例**　主线程中对已布局的视图调用。示例只取得图片，写入系统相册前另行处理权限。

```objc
#import <JobsScreenCapture/JobsScreenCapture.h>

JobsScreenshotCapturer *capturer = [JobsScreenshotCapturer new];
UIImage *snapshot = [capturer captureView:self.view afterScreenUpdates:YES];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsScreenCapture"]
  P --> A["JobsScreenshotCapturer"]
  A --> B["按当前布局绘制快照"]
  P -.-> D["JobsBlock · JobsOCDefs 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["目标视图"] --> B["JobsScreenshotCapturer"] --> C["按当前布局绘制快照"] --> D["返回图片或空值"]
```

**数据库与版本**　截图先返回给调用方，选择保存且取得授权后才写入系统照片库，不独立建业务库。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsScreenCapture.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsScreenCapture.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsScreenCapture@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsScreenCapture` 是 Objective-C `byPods` 分支的自建本地 Pod，负责统一封装三类截屏能力：

- `JobsScreenshotCapturer` 主动渲染当前 `UIView` / `UIWindow` 并把截图保存到系统相册。
- `JobsScreenshotObserver` 在系统完成截屏后通知业务层。
- `JobsScreenshotProtectionView` 使用系统安全文本渲染容器承载敏感 UI，使截图不包含该区域的可读内容。

截屏通知发生在截图完成之后，因此提示和内容保护是两个独立方向。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsScreenCapture@Pods/
├── Core/  # 公开入口与核心实现，6 个文件
│   ├── JobsScreenshotCapturer/
│   ├── JobsScreenshotObserver/
│   └── JobsScreenshotProtectionView/
├── JobsPodspecKit.rb
├── JobsScreenCapture.h
├── JobsScreenCapture.podspec
└── README.md
```

`Core` 是公开能力边界；当前没有内部支援代码和资源，因此不创建空 `Support` / `Resource`。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsScreenshotCapturer`：主动截取指定视图，并按相册添加权限保存图片。
- `JobsScreenshotObserver`：链式开始、停止监听截屏完成通知。
- `JobsScreenshotProtectionView`：通过 `contentView` 承载敏感 UI，并支持运行时开关保护。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、依赖与引用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 系统框架：`Foundation`、`Photos`、`UIKit`
- Pods：`JobsBlock`、`JobsOCDefs`、`JobsOCDSL`、`JobsMakes`、`Masonry`

```objc
#if __has_include(<JobsScreenCapture/JobsScreenCapture.h>)
#import <JobsScreenCapture/JobsScreenCapture.h>
#else
#import "JobsScreenCapture.h"
#endif
```

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、风险边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- iOS 没有公开 API 可禁止用户按下系统截屏组合键。
- 程序主动截屏不会触发 `UIApplicationUserDidTakeScreenshotNotification`，调用方应把它与物理按键截屏分开反馈。
- 宿主 App 必须提供非空的 `NSPhotoLibraryAddUsageDescription`；用户拒绝相册添加权限时返回明确错误，不伪报保存成功。
- 安全内容容器依赖系统安全文本渲染层的现有行为，应覆盖目标 iOS 版本做真机截图回归。
- 无法识别安全渲染容器时，`isProtectionAvailable` 返回 `NO`，内容退回普通容器显示，不伪报已保护。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsScreenCapture.podspec
pod install --no-repo-update
xcodebuild -workspace 项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcworkspace -scheme JobsScreenCapture -sdk iphonesimulator -destination 'generic/platform=iOS Simulator' build
```

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">7.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

拆成主动截屏保存、系统截屏观察和敏感内容保护容器三部分。Capturer 生成图片并处理相册添加，Observer 接收已发生的截屏通知，ProtectionView 尝试使用系统安全文本渲染容器。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">7.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

主动路径：指定视图 → 截图 → 申请/检查相册添加权限 → 保存并回报；保护路径：检测安全容器能力 → 承载敏感内容。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">7.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 系统截屏通知是事后通知，不是阻止截图的拦截器。
- 相册添加拒绝需要返回错误，宿主必须提供用途说明。
- 无法识别安全渲染容器时 isProtectionAvailable 为 NO 并退回普通显示，不能声称已保护。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">7.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先分别理解 Capturer、Observer、ProtectionView，再组合到页面；重建时明确截图保护的系统行为依赖和降级。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsScreenCapture.h](<./JobsScreenCapture.h>)
- [Core/JobsScreenshotProtectionView/JobsScreenshotProtectionView.h](<./Core/JobsScreenshotProtectionView/JobsScreenshotProtectionView.h>)
- [Core/JobsScreenshotCapturer/JobsScreenshotCapturer.h](<./Core/JobsScreenshotCapturer/JobsScreenshotCapturer.h>)
- [Core/JobsScreenshotObserver/JobsScreenshotObserver.h](<./Core/JobsScreenshotObserver/JobsScreenshotObserver.h>)

依赖与编译入口：[JobsScreenCapture.podspec](<./JobsScreenCapture.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsOCDefs`、`JobsOCDSL`、`JobsMakes`、`Masonry`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">八、运行合同与失败边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 未找到安全 CanvasView 时明确 protectionAvailable=NO，按普通视图显示，不把任意子视图误报为保护容器。该能力依赖系统实现细节，升级系统后必须真机验证，不能当作数据访问控制。
- 截图 Observer dealloc 直接移除通知 token，不依赖弱捕获 DSL。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">九、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 6 | 6 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/`（无目录） | 0 | 0 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">十、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 无独立 Stability 回归；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsScreenCapture
```

当前没有 `Stability` test_spec；单独 Pod 的编译覆盖不能等同于行为测试通过，集成场景由宿主验收。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
