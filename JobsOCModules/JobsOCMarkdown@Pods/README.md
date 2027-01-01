# <span id="前言">JobsOCMarkdown</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、能力](#jobs-toc-heading-2)
- [二、接入](#jobs-toc-heading-3)
- [三、读取与渲染](#jobs-toc-heading-4)
- [四、第三方内核](#jobs-toc-heading-5)
- [五、架构脉络与关键设计](#jobs-toc-heading-6)
  - [5.1、设计目的与职责划分](#jobs-toc-heading-7)
  - [5.2、运行脉络](#jobs-toc-heading-8)
  - [5.3、关键设计与边界](#jobs-toc-heading-9)
  - [5.4、阅读与重建顺序](#jobs-toc-heading-10)
- [六、文档加载与生命周期](#jobs-toc-heading-11)
- [七、目录计数与安装边界](#jobs-toc-heading-12)
- [八、本轮单元验证](#jobs-toc-heading-13)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：130（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**本地 Markdown 阅读器**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCMarkdown/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

在应用内渲染 Markdown 文本或打包文档，支持锚点定位和页内查找。

**适用环境**　`JobsOCMarkdown 1.0.0` · `iOS 15.0 及以上`　[JobsOCMarkdown.podspec](./JobsOCMarkdown.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[Masonry](https://github.com/SnapKit/Masonry)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCMarkdown', :path => './JobsOCModules/JobsOCMarkdown@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCMarkdown
```

**调用示例**　示例只用内联文本。加载相对图片时提供文档基准路径，并把读取权限限定在所需资源目录。

```objc
#import <JobsOCMarkdown/JobsOCMarkdown.h>

JobsOCMarkdownView *reader = [JobsOCMarkdownView new];
[reader renderMarkdown:@"# 接入说明\n\n欢迎阅读。"
                 title:@"帮助"
               baseURL:nil
         readAccessURL:nil
         configuration:nil];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCMarkdown"]
  P --> A["JobsOCMarkdownView"]
  A --> B["本地网页渲染"]
  P -.-> D["JobsMakes · JobsOCDSL 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["Markdown 文本"] --> B["JobsOCMarkdownView"] --> C["本地网页渲染"] --> D["显示可滚动文档"]
```

**数据库与版本**　从本地文件读取文档清单，目录与正文资源由宿主提供，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCMarkdown.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCMarkdown.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCMarkdown@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-31 · iOS 27.3 · iPhone 17 模拟器 · Xcode 27.3 · Debug。XCTest 通过 2 项，失败 0，跳过 0。验证 Markdown 文档链式调用不会重入，且未启动的视图可以正常释放。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「本地网页渲染 → 显示可滚动文档」。** |
<!-- /component-guide -->

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、能力](#jobs-toc-heading-2)
- [二、接入](#jobs-toc-heading-3)
- [三、读取与渲染](#jobs-toc-heading-4)
- [四、第三方内核](#jobs-toc-heading-5)
- [五、架构脉络与关键设计](#jobs-toc-heading-6)
  - [5.1、设计目的与职责划分](#jobs-toc-heading-7)
  - [5.2、运行脉络](#jobs-toc-heading-8)
  - [5.3、关键设计与边界](#jobs-toc-heading-9)
  - [5.4、阅读与重建顺序](#jobs-toc-heading-10)
- [六、文档加载与生命周期](#jobs-toc-heading-11)
- [七、目录计数与安装边界](#jobs-toc-heading-12)
- [八、本轮单元验证](#jobs-toc-heading-13)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core/JobsOCMarkdownCatalog`、`Core/JobsOCMarkdownConfiguration`、`Core/JobsOCMarkdownDocument`、`Core/JobsOCMarkdownView`、`Support/Native/JobsOCMarkdownResourceLocator` 中的头文件与实现以完整基名目录成对管理；公开头文件名不变，`Tests` / `Example` 继续沿用原有编译与排除边界。

`JobsOCMarkdown` 是面向 Jobs Objective-C `byPods` 分支的本地 Markdown 渲染 Pod。
它使用 `WKWebView` 承载成熟的 Web 解析内核，支持：

- CommonMark / GFM、表格、删除线、任务列表；
- `[toc]`、标题锚点、文档内跳转；
- Objective-C、Swift、Shell 等代码高亮与复制；
- Mermaid、KaTeX；
- 原始 HTML、项目相对图片和其它本地资源；
- 浅色、深色、跟随系统与自定义 CSS；
- UTF-8 文本在原生层与 JavaScript 运行时之间安全传输；
- 构建期文档清单，以及 Markdown 文件之间的链接。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、接入 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```ruby
pod 'JobsOCMarkdown', :path => './JobsOCModules/JobsOCMarkdown@Pods'
```

宿主 App 还需要在构建阶段调用 `Support/JobsMarkdownPackager.rb`，把当前仓库的
Markdown 和被引用的本地资源写入 App 内的 `JobsMarkdownDocuments.bundle`。
打包器会主动把 Xcode 非交互 Shell 返回的文件系统路径规范为 UTF-8，中文目录
不会因为构建进程缺少 `LANG` / `LC_ALL` 而导致清单 JSON 生成失败。
OC `main` 分支不依赖本 Pod，而是把同一组 Objective-C 源码、资源和打包器直接集成
进主工程。

本分支的打包器在进入目录前跳过 `graphify-out`、`.graphify-out`、`Products`、`Intermediates`、`.jobs-bazel-cache`、
`JobsOCBazel.xcodeproj`、`JobsMarkdownDocuments.bundle` 和 `work/JobsPodsStability/full`。
扫描文档和收集本地附件时共用排除规则，均不进入目录软链。普通 `worknotes`、
`work/notes` 文档及构建树外的 proof JSON 仍会按原规则复制。

文档按仓库相对路径排序。除生成时间外，清单、文件列表和文件内容都相同时，
打包器保留原 Bundle 和生成时间。新旧主工程沿用三个构建参数，无须临时环境变量。

文档图片只复制主工程 `JobsOCBaseConfigDemo/其他/libs/` 或 `JobsOCModules/<Pod名>@Pods/` 内的图片，扩展名不区分大小写；既有第三方排除规则优先。主工程 libs 外和仓库根 `assets/` 的示意图不随文档进入 App，原 Markdown 正文、图片替代文字和链接不改写，JSON、音视频等非图片附件继续按原规则复制。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、读取与渲染 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objective-c
NSError *error = nil;
JobsOCMarkdownCatalog *catalog = JobsOCMarkdownCatalog.bundledCatalogWithError(&error);
JobsOCMarkdownDocument *document = catalog.documents.firstObject;
if (document) {
    markdownView.loadDocument(document);
}
```

文档列表属于宿主 Demo；Pod 只负责清单模型、文件读取与渲染。宿主 Demo 的
详情导航标题跟随当前文档标题，列表点按态使用主题语义背景色。

Swift Package 构建从模块资源包加载渲染模板、脚本与样式。`Vendor/` 连同字体目录原样复制，保留 HTML 的相对路径。宿主的文档目录仍按既有流程生成。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、第三方内核 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

资源包内原样包含 `markdown-it`、`highlight.js`、`Mermaid`、`KaTeX` 和
`DOMPurify` 的浏览器发行文件。版本与许可证见 `ThirdPartyLicenses`，Jobs 自有
代码不修改这些第三方文件。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

用 Catalog/Document 管理文档清单与文件定位，Configuration 控制渲染选项，MarkdownView 承载网页渲染。资源包提供 markdown-it、代码高亮、图表、公式和净化库，文档列表属于宿主。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择清单中的文档 → 定位并读取文件 → 载入渲染资源和配置 → 网页视图展示 → 处理链接或外部资源。

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
flowchart LR
    A["Catalog 清单"] --> B["Document 文件"]
    B --> C["读取文档与配置"]
    D["离线渲染资源包"] --> E["网页渲染容器"]
    C --> E
    E --> F["展示完成或错误"]
    E --> G["链接请求交给宿主"]
```

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- WebView 构造功能 Block 在弱引用提升并判空后，通过 `self->_webView` 检查、创建和返回缓存，避免隐式捕获原始 `self`，并保留已有构造顺序。

- 文档读取、[**Markdown**](https://markdown.cn) 转换和 WebView 展示是不同阶段，错误要能定位到对应阶段。
- 离线浏览依赖完整资源包，不能只复制原生视图类。
- 第三方浏览器发行文件及许可证原样保留，不属于自研重建范围。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看 Catalog/Document 的路径约定，再看 Configuration 与 View 的加载流程，最后核对资源包和远程访问边界。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCMarkdown.h](<./JobsOCMarkdown.h>)
- [Core/JobsOCMarkdownConfiguration/JobsOCMarkdownConfiguration.h](<./Core/JobsOCMarkdownConfiguration/JobsOCMarkdownConfiguration.h>)
- [Core/JobsOCMarkdownView/JobsOCMarkdownView.h](<./Core/JobsOCMarkdownView/JobsOCMarkdownView.h>)
- [Core/JobsOCMarkdownCatalog/JobsOCMarkdownCatalog.h](<./Core/JobsOCMarkdownCatalog/JobsOCMarkdownCatalog.h>)
- [Core/JobsOCMarkdownDocument/JobsOCMarkdownDocument.h](<./Core/JobsOCMarkdownDocument/JobsOCMarkdownDocument.h>)

依赖与编译入口：[JobsOCMarkdown.podspec](<./JobsOCMarkdown.podspec>)。其中根级依赖声明包括 `JobsMakes`、`JobsOCDSL`、`JobsOCDefs`、`JobsBlock`、`Masonry`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、文档加载与生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`byDocument(document)`、`loadDocument(document)` 和 `reloadDocument()` 进入同一加载流程。内部保存 document 后读取文件，不递归调用链式入口。销毁时只操作已创建的网页对象，移除消息 handler 并停止导航；晚到的 JavaScript 完成回调在宿主释放后直接结束。

文件缺失、UTF-8 读取失败和渲染资源缺失通过已有错误 delegate 回传。调用方在主线程创建和更新视图；资源中的第三方发行文件保持原样。

回归测试位于 `Tests/JobsOCMarkdownStabilityTests/`。在包含该 Pod 的 XCTest 宿主中运行，覆盖以上生命周期和边界合同；源码编译通过不能替代这些行为断言。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">七、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 8 | 8 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 3 | 2 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/` | 31 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级私有头模式：`Support/Native/**/*.h`；相应实现照常编译，头文件不从公共聚合入口消费。

根级命名资源 bundle：`JobsOCMarkdownResources.bundle`；已有运行资源保持各自 bundle 查找合同。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">八、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCMarkdown
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsOCMarkdown --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
