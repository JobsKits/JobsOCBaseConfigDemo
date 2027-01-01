# `JobsOCOpen`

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
  - [5.1、公开能力](#jobs-toc-heading-7)
  - [5.2、系统框架](#jobs-toc-heading-8)
  - [5.3、Pod 依赖](#jobs-toc-heading-9)
- [六、引用方式](#jobs-toc-heading-10)
- [七、资源说明](#jobs-toc-heading-11)
- [八、验证方式](#jobs-toc-heading-12)
- [九、风险说明](#jobs-toc-heading-13)
- [十、架构脉络与关键设计](#jobs-toc-heading-14)
  - [10.1、设计目的与职责划分](#jobs-toc-heading-15)
  - [10.2、运行脉络](#jobs-toc-heading-16)
  - [10.3、关键设计与边界](#jobs-toc-heading-17)
  - [10.4、阅读与重建顺序](#jobs-toc-heading-18)
- [十一、运行合同与失败边界](#jobs-toc-heading-19)
- [十二、目录计数与安装边界](#jobs-toc-heading-20)
- [十三、本轮单元验证](#jobs-toc-heading-21)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：162（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**链接打开与页面跳转**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCOpen/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

通过统一配置选择应用内网页或系统打开方式，并指定来源控制器和标题。

**适用环境**　`JobsOCOpen 1.0.0` · `iOS 12.0 及以上`　[JobsOCOpen.podspec](./JobsOCOpen.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsGetWindow](../JobsGetWindow@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsStringUtils](../JobsStringUtils@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCOpen', :path => './JobsOCModules/JobsOCOpen@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCOpen
```

**调用示例**　在当前可见的 UIViewController 中调用。接收外部链接时，宿主先校验允许的协议和域名。

```objc
#import <JobsOCOpen/JobsOCOpen.h>

JobsOCOpenConfiguration *config = JobsOCOpenConfiguration.config();
config.byURLString(@"https://developer.apple.com/")
      .byMode(JobsOCOpenModeInApp)
      .byTitle(@"开发者文档");
JobsOCOpener *opener = JobsOCOpener.shared();
[opener open:config from:self];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCOpen"]
  P --> A["JobsOCOpenConfiguration"]
  A --> B["JobsOCOpener 判断模式"]
  P -.-> D["JobsBaseUI · JobsBlock 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["目标链接"] --> B["JobsOCOpenConfiguration"] --> C["JobsOCOpener 判断模式"] --> D["展示网页或外部跳转"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCOpen.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCOpen.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCOpen@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsOCOpen` 是 `JobsSwiftOpen` 的 Objective-C 侧平移 Pod，统一管理应用内网页、系统外部打开、拨号和邮件调起能力。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsOCOpen` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Objective-C URL opening component for Jobs projects. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/JobsOCOpen@Pods/JobsOCOpen.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 需要按配置在 App 内通过 `WKWebView` 打开网页。
- 需要交给系统打开 `http`、`https` 或其它 URL scheme。
- 需要一行完成拨号、邮件调起，并拿到 `JobsOCOpenResult`。
- 需要把原 `JobsByOCPods` 里的打开 URL 能力拆成独立本地 Pod，而不是继续依赖大聚合。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCOpen@Pods/
├── JobsOCOpen.podspec
├── JobsOCOpen.h
├── JobsPodspecKit.rb
├── LICENSE
├── README.md
├── Core/  # 公开入口与核心实现，10 个文件
    ├── JobsOCOpener.h
    ├── JobsOCOpener.m
    ├── JobsOCOpenConfiguration.h
    ├── JobsOCOpenConfiguration.m
    ├── JobsOCOpenWebViewController.h
    ├── JobsOCOpenWebViewController.m
    ├── NSObject+JobsOCOpen.h
    ├── NSObject+JobsOCOpen.m
    ├── NSString+JobsOCOpen.h
    └── NSString+JobsOCOpen.m
└── Support/  # 内部支援，2 个文件
    └── UIKit/
        └── NSString/
            └── NSString+Sys/
                ├── NSString+Sys.h
                └── NSString+Sys.m
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 暴露配置对象、打开器、应用内 WebVC 和字符串便捷分类。
- `Support` 当前包含 `NSString+Sys`，只为当前 Pod 内部提供 `byTrimmingCharactersInSet` 字符串裁剪 DSL，不回引 `JobsByOCPods`。
- `JobsOCOpen.h` 是公开聚合入口，外部引用不应绕开入口头直接引内部文件。
- 应用内 WebVC 的视图附着、Frame 与自动缩放掩码统一走 `JobsOCDSL`；`WKWebView` 尚无带 `WKWebViewConfiguration` 的 Jobs 构造入口，初始化与 WebKit 专属代理属性暂保留系统写法，后续应先补底层封装再迁移。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCOpenConfiguration`：配置 URL、打开模式、标题、动画和打开动作 completion。
- `JobsOCOpener`：按 `.inApp` 或 `.externalBrowser` 打开 URL。
- `JobsOCOpenWebViewController`：应用内 `WKWebView` 承载页；返回按钮优先回退网页历史，无历史时按当前承载方式执行 `pop` 或 `dismiss`。
- `NSObject (JobsOCOpen)`：融合旧 `NSObject+OpenURL` 的对象侧邮件、拨号、系统设置和 URL 打开能力，使用 `jobs_oc` 前缀避免与旧分类 selector 冲突。
- `NSString (JobsOCOpen)`：提供 `jobs_open`、`jobs_call`、`jobs_mail` 便捷入口。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Foundation`
- `UIKit`
- `WebKit`
- `MessageUI`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBaseUI`
- `JobsBlock`
- `JobsGetWindow`
- `JobsOCDefs`
- `JobsOCDSL`
- `JobsStringUtils`

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsOCOpen/JobsOCOpen.h>)
#import <JobsOCOpen/JobsOCOpen.h>
#else
#import "JobsOCOpen.h"
#endif
```

```objc
JobsOCOpenConfiguration *config = JobsOCOpenConfiguration.config();
config
    .byURLString(@"https://www.baidu.com")
    .byMode(JobsOCOpenModeInApp)
    .byTitle(@"百度");
JobsOCOpener *opener = JobsOCOpener.shared();
[opener open:config from:self];
```

```objc
@"www.baidu.com".jobs_open();
@"13434343434".jobs_call();
@"test@qq.com".jobs_mail();
self.jobs_ocOpenURL(@"https://www.baidu.com");
```

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前 Pod 没有资源文件。
- podspec 预留 `Core` 资源 glob，后续增加图片、xib、json 等资源时可被 CocoaPods 正常收集。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsOCOpen.podspec
```

```shell
pod install --no-repo-update
```

```shell
ruby -rxcodeproj <<'RUBY'
project = Xcodeproj::Project.open("Pods/Pods.xcodeproj")
target = project.targets.find do |item|
  item.name == "JobsOCOpen"
end
puts [project.root_object.isa, target&.name].join(" | ")
RUBY
```

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UIApplication canOpenURL:` 对部分第三方 scheme 依赖 `LSApplicationQueriesSchemes`，调用方需要按业务补白名单。
- `telprompt://` 历史上存在审核风险，默认拨号入口使用 `tel://`。
- `JobsOCOpener` 的 completion 表示打开动作是否成功触发；应用内网页实际加载结果由 `WKNavigationDelegate` 生命周期决定。
- 邮件入口优先使用 `MFMailComposeViewController`，不可用时回退到 `mailto:`。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">十、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">10.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

把 URL、网页、拨号、邮件及外部应用打开请求集中到 Opener。Configuration 表达目标和模式，应用内网页控制器负责浏览，NSObject/NSString 分类提供调用便利。

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">10.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

构造 URL 与打开模式 → 判断可用路径 → 应用内展示或转交系统 → 返回打开动作结果。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">10.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- completion 表示打开动作是否触发成功，不代表网页已加载成功。
- 邮件优先系统编辑器，不可用时可走 mailto；拨号与第三方 scheme 有各自接入条件。
- 宿主负责需要的 scheme 白名单，不能只重建 opener 就认为所有外部应用都能打开。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">10.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看 Configuration 的模式/结果，再看 Opener 分流和 WebView 生命周期，最后看便捷分类。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCOpen.h](<./JobsOCOpen.h>)
- [Core/JobsOCOpenConfiguration/JobsOCOpenConfiguration.h](<./Core/JobsOCOpenConfiguration/JobsOCOpenConfiguration.h>)
- [Core/JobsOCOpenWebViewController/JobsOCOpenWebViewController.h](<./Core/JobsOCOpenWebViewController/JobsOCOpenWebViewController.h>)
- [Core/JobsOCOpener/JobsOCOpener.h](<./Core/JobsOCOpener/JobsOCOpener.h>)
- [Core/NSObject+JobsOCOpen/NSObject+JobsOCOpen.h](<./Core/NSObject+JobsOCOpen/NSObject+JobsOCOpen.h>)

依赖与编译入口：[JobsOCOpen.podspec](<./JobsOCOpen.podspec>)。其中根级依赖声明包括 `JobsBaseUI`、`JobsBlock`、`JobsGetWindow`、`JobsOCDefs`、`JobsOCDSL`、`JobsStringUtils`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-19" data-jobs-toc="v2">十一、运行合同与失败边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 所有 UIKit 入口调度到主线程；自建打开器只有宿主在窗口中且没有正在 dismiss/已 present 页面才发起展示，模态 completion 在实际展示 completion 后触发。
- 邮件代理绑定当前 MFMailComposeViewController，每次展示独立保存 completion，关闭后解除关联；不能用单例覆盖另一封邮件的回调。
- 字符串便捷入口从后台调用时返回 Opened 表示已提交主线程操作，不表示外部应用或邮件已经完成；最终打开结果请使用 completion。

## <span id="jobs-toc-heading-20" data-jobs-toc="v2">十二、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 10 | 10 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 2 | 2 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-21" data-jobs-toc="v2">十三、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 已配置独立 Stability 测试；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCOpen
```

`Stability` 测试入口为 `JobsOCOpen-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
