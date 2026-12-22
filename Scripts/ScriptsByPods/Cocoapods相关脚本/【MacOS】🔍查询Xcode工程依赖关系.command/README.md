# `【MacOS】🔍查询Xcode工程依赖关系.command`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、适用场景](#jobs-toc-heading-2)
- [二、运行方式](#jobs-toc-heading-3)
  - [2.1、双击运行](#jobs-toc-heading-4)
  - [2.2、终端运行](#jobs-toc-heading-5)
  - [2.3、Podfile 自动钩子](#jobs-toc-heading-6)
- [三、产物说明](#jobs-toc-heading-7)
- [四、3D 互动说明](#jobs-toc-heading-8)
- [五、流程图](#jobs-toc-heading-9)
- [六、执行前检查](#jobs-toc-heading-10)
- [七、风险说明](#jobs-toc-heading-11)
- [八、日志文件](#jobs-toc-heading-12)
- [九、验证记录](#jobs-toc-heading-13)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：118（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

> 这个脚本用于扫描 [**Xcode**](https://developer.apple.com/xcode) / [**CocoaPods**](https://cocoapods.org/) 工程里的 `*.podspec`，输出依赖分析报告、[**Mermaid**](https://mermaid.js.org) 图源码、[**Graphviz**](https://graphviz.org/) 图源码和互动 HTML 图。

同一个 HTML 产物提供稳定扫读的 `2D 关系图` 与可旋转的 `3D 空间图`，按需切换视图。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 适合分析一个包含 `Podfile` 的 [**CocoaPods**](https://cocoapods.org/) 工程。
- 适合查看多个 `*.podspec` 之间的上下游依赖。
- 适合快速定位：
  - 哪些 Pod 没有下游依赖。
  - 哪些 Pod 被大量引用。
  - 哪些 Pod 存在仓库内循环依赖。
  - 哪些依赖来自外部 Pod。
- 适合做给人看的代码地图：原 2D 图用于稳定扫读，新 3D 图用于空间化理解依赖结构。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">2.1、双击运行 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 推荐把整个文件夹放到目标工程根目录，或放到目标工程的下一层目录。
- 双击运行：

  ```text
  【MacOS】🔍查询Xcode工程依赖关系.command
  ```

- 脚本会优先检测：
  - 脚本所在目录是否存在 `Podfile`。
  - 脚本所在目录的上一层是否存在 `Podfile`。
- 如果自动识别失败，会要求你拖入一个包含 `Podfile` 的工程目录。

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">2.2、终端运行 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 也可以在终端里执行：

  ```shell
  zsh './【MacOS】🔍查询Xcode工程依赖关系.command'
  ```

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">2.3、Podfile 自动钩子 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 自动钩子通过 `JOBS_PROJECT_ROOT` 直接传入工程根目录，省去重复拖入路径；仍先显示自述并等待回车，自动定位不等于授权。
- 生成报告后可选择是否打开产物。直接回车只保留文件，输入任意字符后打开 HTML、Markdown 和本次生成的内部依赖 PNG。
- 由 `pod install` 前置流程调用时，[**Homebrew**](https://brew.sh/) 检查通过后将可执行路径传回本次安装。跳过可选更新仍可复用，离线、跳过检查或维护失败不回传。
- **回车确认生成报告后，脚本用 `dot` 试绘最小 PNG。** 直接复用能生成 PNG 的命令。若找不到可用的 `dot`，在线且 Homebrew 可用时自动补装或修复 Graphviz，无需另行确认。
- 安装 Homebrew、执行全局维护和升级已通过检查的 Homebrew 版 Graphviz 均单独询问。在提示的下一行直接回车跳过，输入任意字符后回车执行。跳过升级不影响补装或修复。
- 手动选择工程时，拖入路径提示的 `←` 返回自述；Homebrew 安装位置页的 `←` 返回安装确认。返回会放弃当前页输入。
- 设置 `JOBS_POD_INSTALL_OFFLINE=1` 后只复用本机能渲染 PNG 的 `dot`，不安装、链接、修复或升级工具。
- `JOBS_POD_INSTALL_INTERACTION=check-only` 只检查工程路径，不生成报告或安装工具；`skip` 跳过。默认交互模式在无 TTY 或输入结束时停止写任务。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">三、产物说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 脚本会在工程目录下生成固定输出目录：

  ```text
  PodspecDependencyReport/
  ```

- 主要文件如下：

  | 文件 | 说明 |
  | --- | --- |
  | `PodspecDependencies_interactive.html` | 互动 HTML 图，默认保留原 2D 视图，并新增可拖动旋转的 3D 视图。 |
  | `PodspecDependencies.md` | 依赖分析 Markdown 报告。 |
  | `PodspecDependencies_all.mmd` | 全部依赖 [**Mermaid**](https://mermaid.js.org) 图源码。 |
  | `PodspecDependencies_internal.mmd` | 仓库内 Pod 相互依赖 [**Mermaid**](https://mermaid.js.org) 图源码。 |
  | `PodspecDependencies_all.dot` | 全部依赖 [**Graphviz**](https://graphviz.org/) DOT 源码。 |
  | `PodspecDependencies_internal.dot` | 仓库内 Pod 相互依赖 [**Graphviz**](https://graphviz.org/) DOT 源码。 |
  | `PodspecDependencies_all.png` | 本机的 `dot` 能渲染报告时生成全部依赖 PNG。 |
  | `PodspecDependencies_internal.png` | 本机的 `dot` 能渲染报告时生成仓库内依赖 PNG。 |

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">四、3D 互动说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 打开 `PodspecDependencies_interactive.html` 后，顶部会看到两个视图按钮：
  - `2D 关系图`
  - `3D 空间图`
- 默认仍然是 `2D 关系图`，不会破坏原来的使用习惯。
- 点击 `3D 空间图` 后：
  - 鼠标拖动：旋转 3D 依赖空间。
  - 鼠标滚轮：缩放。
  - 点击节点：聚焦该 Pod，并显示上下游依赖。
  - 顶部搜索框、依赖模式、邻居层级仍然生效。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">五、流程图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```mermaid
flowchart TD
  A[双击或 Podfile 调用] --> Q{终端阅读自述并回车}
  Q -->|取消、无终端、只读或跳过| X[跳过写任务]
  Q -->|确认| B{自动识别 Podfile}
  B -->|成功| T{dot 能渲染 PNG 吗}
  B -->|失败| D[拖入工程目录]
  D --> T
  T -->|能| U[复用已有命令，在线时可选升级]
  T -->|不能| V{在线且 Homebrew 可用吗}
  V -->|是| W[自动安装、恢复链接或修复后复检]
  V -->|否| C[扫描 podspec]
  U --> C
  W -->|成功或告警后继续| C
  C --> E[解析依赖关系]
  E --> F[生成 Markdown 报告]
  E --> G[生成 Mermaid / DOT]
  E --> H[生成互动 HTML]
  H --> I[默认 2D 关系图]
  H --> J[新增 3D 空间图]
  G --> K{有通过渲染检查的 dot 吗}
  K -->|是| L[生成 PNG]
  K -->|否| M[跳过 PNG]
```

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">六、执行前检查 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 工程目录必须直接包含 `Podfile`。
- 工程内需要存在 `*.podspec` 文件，否则报告会提示未找到。
- 脚本会使用系统自带 [**Ruby**](https://www.ruby-lang.org/) 解析依赖。
- PNG 需要 Graphviz 的 `dot`。脚本会检查实际渲染结果。在线且 Homebrew 可用时按以下情况处理。
  - 未安装且没有可用的 `dot` 时，自动执行 `brew install graphviz`。
  - 已安装但未链接时，先用 Homebrew 前缀下的 `opt/graphviz/bin/dot` 试绘。成功后执行 `brew link --formula graphviz`，不覆盖已有文件。链接失败仍报告维护失败，本次可用通过检查的绝对路径生成 PNG。
  - 安装损坏时，先检查 Graphviz 及其依赖的活动版本。修复断链后仍无法渲染且确已安装时，执行 `brew reinstall graphviz`。维护后重新渲染最小 PNG，核实文件类型并用通过检查的路径生成报告。
- 已有 Homebrew 会自动自检。全局维护需另行确认，依次执行 `brew update`、`brew upgrade`、`brew cleanup` 和 `brew doctor`。
- Homebrew 缺失时先询问是否安装；同意后精确输入 `YES` 选择系统标准目录，其它输入选择当前用户目录。官方安装器自行处理实际授权；仅在当前脚本激活环境，不写 shell profile。
- 全局维护在刷新软件源后检查全部活动公式记录，通过后才执行全局升级。单独维护 Graphviz 时只检查 `graphviz` 及其公式依赖。
- 遇到失效的活动版本链接时，最多等待可见的 Homebrew 公式、cask 或更新锁约 `10s`（独立下载锁继续并行），再核对链接归属、实际 Cellar 和版本。只有缺失版本匹配当前公式的稳定发行包（含 revision）时，才调用 Homebrew 定向重装一次并重新核对活动链接与安装目录。该次重装保留现有旧版本，停用隐式清理和下游包联动维护。记录不一致、版本不匹配、锁仍忙或重装失败时，终端和日志会显示原因。
- 自动补装、修复或已确认的维护需要下载时，先执行只读网络预检。跳过更新且无需下载、只读检查或显式离线时不探测。
- 已有显式代理环境变量（包括空字符串）或生效的 [**Git**](https://git-scm.com/) 代理配置时保留原选择；否则动态读取已启用的系统 HTTPS / HTTP / SOCKS 代理，优先测试系统代理，失败再测试原网络链路。保留 `NO_PROXY` / `no_proxy` 和系统代理例外，不执行 PAC。
- 维护既有 Homebrew 时，预检优先使用 `HOMEBREW_BREW_GIT_REMOTE`，否则读取现有 Brew 仓库的 `origin`，没有现有配置时使用官方 GitHub；API 来源使用 `HOMEBREW_API_DOMAIN` 或官方 `formulae.brew.sh`。操作前显示脱敏来源及所选链路。
- Homebrew 引导安装单独预检实际入口：系统目录路线包含 `raw.githubusercontent.com` 官方安装器、上述 Brew Git 源及 API；用户目录路线包含 `api.github.com` 最新稳定发布接口及实际使用的 `github.com/Homebrew/brew.git`。安装完成后的维护重新按已安装 Homebrew 的实际来源选路，不沿用引导阶段的缓存。
- Git 代理使用完整 Git 来源 URL 匹配，保留按仓库路径配置的代理或显式空代理；HTTP 安装器和 API 请求不套用 Git 专属代理配置。
- 系统代理候选最多三个；每个来源的预检请求默认连接限时 `2s`、单次请求总限时 `4s`。可用 `JOBS_BREW_NETWORK_CONNECT_TIMEOUT`（整数 `1`～`30` 秒）及 `JOBS_BREW_NETWORK_PROBE_TIMEOUT`（整数 `1`～`60` 秒）调整，无效值回默认；该时限不限制真实维护命令。
- 选路仅向本次维护命令及子进程注入环境，退出即结束；不修改系统代理、Shell 启动文件、Git 配置或证书验证设置。
- 系统代理例外按逗号拆分；常见域规则及 IPv4 末尾通配（例如 `127.*`）转换后，仅在维护子进程内与原 `NO_PROXY` / `no_proxy` 合并，保留用户原旁路。无法精确转换的通配逐一匹配本次来源主机，命中时保守沿用原链路，未命中则允许测试系统代理；不将 `*zhihu.com` 近似替换为 `.zhihu.com`。启用简单主机旁路且本次来源为简单主机时，同样沿用原链路。
- 预检只覆盖本次 Brew 源和 API 主机；后续其它下载地址及完整系统代理 / PAC 规则不在预检保证内。
- 官方主机的 HEAD 结果仅用于筛选系统代理。没有可用系统代理时，沿用当前网络实测下载源。仅明确中国大陆出口时优先尝试可信镜像。其他地区及地区未知时只使用官方线路，超时或重试也不探测大陆镜像。显式代理和自定义下载源保持原样。每条安装 / 更新命令只执行一次，不在失败后自动重放全局升级或清理；短预检成功不能保证后续 Git 传输、下载和构建一定成功，也不是实际命令的总时限。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">七、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 脚本会覆盖固定目录中的同名生成报告，并保留其它用户文件；目录为符号链接或非目录、或者同名生成产物为符号链接时拒绝写入：

  ```text
  PodspecDependencyReport/
  ```

- 脚本不会主动修改你的 `Podfile`、`*.podspec` 或业务源码。
- [**Homebrew**](https://brew.sh/) / `graphviz` 相关操作会在终端中提示，不会静默执行升级。
- 显式离线模式不会安装或升级 [**Homebrew**](https://brew.sh/) / `graphviz`，缺少 `dot` 时直接跳过 PNG；Podfile 默认不强制进入离线模式。
- 没有可用的 `dot` 时只跳过 PNG，仍生成 [**Markdown**](https://markdown.cn) 报告和互动 HTML。辅助任务失败时 `Podfile` 会告警并继续执行 `pod install`。
- 已有 `dot` 但转换失败，或报告生成器失败时，会明确告警并返回辅助任务失败状态；不能把已开始生成当作全部产物成功。
- Homebrew 维护结果与 `dot` 可用性分别报告：维护失败保留非零辅助退出码；已有健康 `dot` 仍可用于生成 PNG，产物成功不代表工具维护成功。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">八、日志文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 确认后的脚本提示由内置日志函数同步显示并以纯文本落盘，无需额外日志程序。
- 运行日志位置：

  ```text
  $TMPDIR/【MacOS】🔍查询Xcode工程依赖关系.log
  ```

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">九、验证记录 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 隔离回归：`ruby ./Tests/network_regression.rb/network_regression.rb` 验证选路、完整 Git 来源与引导安装来源、失败传播及子进程边界；`ruby ./Tests/interaction_test.rb/interaction_test.rb` 覆盖自动安装、链接恢复、损坏重装、离线复用、可选升级及失败状态传递。使用假命令和临时目录，不执行真实联网、工具安装、`pod install` 或构建。

- MacOS 本机静态检查：

  ```shell
  zsh -n '【MacOS】🔍查询Xcode工程依赖关系.command'
  ```

- 已抽取脚本内置 [**Ruby**](https://www.ruby-lang.org/) 生成器并执行语法检查：

  ```shell
  ruby -c .generate_podspec_dependency_report.rb
  ```

- 已使用临时示例 `Podfile` / `*.podspec` 跑通生成器，确认 `PodspecDependencies_interactive.html` 中存在 `2D 关系图`、`3D 空间图` 和 `canvas3d`。
- 当前环境没有实际打开 [**Xcode**](https://developer.apple.com/xcode) 工程执行脚本，因此未做真实工程扫描。
- 3D 效果实现方式为原生 `canvas` + JavaScript 投影渲染，不依赖外部模型文件，也不依赖远程 JS CDN。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

Homebrew 下载按当前公网出口选源。仅中国大陆出口优先测试清华和中科大镜像。境外和地区未知时只测官方线路，低速或失败重试也不访问大陆镜像。跳过更新且无需下载时不探测。保留用户显式源，不改全局配置。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
