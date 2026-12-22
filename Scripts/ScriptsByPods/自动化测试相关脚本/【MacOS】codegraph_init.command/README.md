# `【MacOS】codegraph_init.command`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、执行流程](#jobs-toc-heading-2)
- [二、运行方式](#jobs-toc-heading-3)
- [三、等待与心跳](#jobs-toc-heading-4)
- [四、导出参数](#jobs-toc-heading-5)
- [五、日志文件](#jobs-toc-heading-6)
- [六、环境开关与恢复边界](#jobs-toc-heading-7)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：134（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

工程集成完成后，可在终端初始化或同步当前工程的代码地图，并按需导出图谱。

---

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、执行流程 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`【MacOS】codegraph_init.command` 由 `Podfile` 的 `post_integrate` 在工程集成完成后同步调用，在当前终端选择 [**CodeGraph**](https://github.com/colbymchenry/codegraph) 初始化 / 同步及相邻 `../【MacOS】codegraph_export_md.command/【MacOS】codegraph_export_md.command` 的深度 [**Markdown**](https://markdown.cn) / [**Mermaid**](https://mermaid.js.org) 图谱导出。

自动流程包含：

- `pod install` 成功集成后保留终端输入，等待用户选择和本次任务完成；辅助脚本失败只告警，不改变 CocoaPods 已完成的安装结果。
- 导出慢时定时记录心跳和最近日志，便于判断任务是否仍在运行。
- 默认不再硬筛 `calls,extends,implements`，而是交给导出脚本根据数据库实际 `edge kind` 自动生成有内容的报告。
- 工具按“发现 → 实际执行体检 → 逐项选择安装 / 更新 → 执行一次 → 复检”处理；健康组件默认复用，可选工具维护回车跳过。
- 全局工具链锁串行化体检与安装，工程锁覆盖索引及导出；重复调用不会并发改写同一工程。
- 成功必须同时满足精确工程数据库的 `nodes` 表、JSON 项目 / 输出路径、索引时间、完整状态及待处理计数校验。
- 目标索引通过完整性校验后，`index.filesWithParseErrors` 大于零会显示涉及文件数的解析告警，随后仍可按提示选择导出。工具链的隔离样例继续要求零解析错误。待处理变更、待重建文件及无效状态会使本次地图流程失败并停止导出。

| 检查对象 | 当前行为 |
| --- | --- |
| 工具链 | 系统工具、CLT、Homebrew、Node/npm、CodeGraph 和 SQLite / JSON 逐层实际执行检查；交互流程使用隔离样例真实建图 |
| 安装 / 更新选择 | 允许安装且用户非空输入后才通过 Brew 补齐 `node@24`、或将官方 npm 包安装到用户独立前缀；只读 / 离线时禁止安装 |
| 数据库完整性 | 确认目标自己的数据库与完整索引状态；拒绝地图及直属条目符号链接，防止访问其它项目 |

当前官方 CodeGraph 没有可用的 Homebrew formula；不会运行 `brew install codegraph` 或安装另一个同名产品。实际通道为 [**Homebrew**](https://brew.sh/) → [**Node.js**](https://nodejs.org) / [**npm**](https://docs.npmjs.com/) → 官方 `@colbymchenry/codegraph`，安装前输出来源、动作与目标，保留已有全局 CLI。

```mermaid
flowchart TD
  A[pod install 成功集成] --> B{交互模式}
  B -->|skip 或无交互终端| C[提示跳过写任务]
  B -->|check-only| R[仅只读体检]
  B -->|interactive| D[自述回车确认]
  D --> E[工具链体检并逐项选择安装或更新]
  E --> F{选择更新地图}
  F -->|非空输入或输入结束| C
  F -->|直接回车执行| G{是否存在数据库}
  G -->|存在且状态健康| H[codegraph sync]
  G -->|旧状态或建议重建| Y{精确输入 YES}
  H -->|失败| Y
  Y -->|确认| I[codegraph index 全量重建]
  Y -->|取消| C
  G -->|不存在| J[codegraph init --yes]
  H --> V[校验精确目标数据库与 JSON 完整状态]
  I --> V
  J --> V
  V --> K[再次选择 Markdown 导出]
  K --> L[记录导出心跳]
  L --> M[输出 .codegraph/codegraph.md]
```

---

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

入口先显示内置自述，标题和正文使用绿色，误输入时重新等待空回车。每次等待输入前，终端都会单独显示一行操作提示，在下一行接收输入。按回车进入工具链体检。看到「是否初始化 / 更新当前工程代码地图」时，直接回车执行，任意非空输入后回车跳过。工具安装、修复、升级和报告导出继续使用非空输入确认，直接回车跳过。按 `Ctrl+C` 取消。全量重建数据库另需精确输入 `YES`。没有可交互输入时，默认清楚提示并跳过写任务，不创建日志或锁；显式 `--check-only` / `JOBS_POD_INSTALL_INTERACTION=check-only` 只读体检，不安装、建图或导出，不能据此声称地图已更新。`CODEGRAPH_AUTO_INIT`、`JOBS_POD_INSTALL_HOOK` 和旧确认环境变量都不能跳过终端确认。

同一次 `pod install` 的依赖报告已检查 Homebrew 且路径仍可执行时，复用该结果，跳过重复体检和软件源更新询问。Node/npm 和 CodeGraph 继续逐项检查。独立运行、只读检查及前置结果不可用时，仍按原流程检查 Homebrew。

Homebrew 尚未安装时，安装位置页按 `←` 返回安装确认页，安装确认页按 `←` 返回自述。 复用已有 Homebrew 时，首次软件源更新选择也可以返回自述。已发现旧索引需要全量重建时，可在精确 `YES` 提示按 `←` 返回地图更新选择。已经尝试增量同步后出现的失败确认沿用恢复流程。

- 双击入口需要执行权限时，在本说明所在目录授权：

  ```shell
  chmod +x ./【MacOS】codegraph_init.command
  chmod +x ../【MacOS】codegraph_export_md.command/【MacOS】codegraph_export_md.command
  ```

- 独立运行（不依赖执行权限）：

  ```shell
  /bin/zsh ./【MacOS】codegraph_init.command
  ```

- 正常执行：

  ```shell
  cd ../..
  pod install
  ```

  `pod install` 成功集成后在当前终端同步体检和选择，等待本次地图任务结束；失败写日志并告警，不改变 [**CocoaPods**](https://cocoapods.org/) 已完成的安装结果。仅安装前的 `--preflight` 阶段不会更新地图。

- 自动化只读检查：

  ```shell
  cd ../..
  JOBS_POD_INSTALL_INTERACTION=check-only pod install
  ```

- 跳过全部辅助写任务：

  ```shell
  cd ../..
  JOBS_POD_INSTALL_INTERACTION=skip pod install
  ```

  `CODEGRAPH_EXPORT_ASYNC` 仅兼容旧调用，仍同步等待本次导出结束，保留工程锁及失败记录。

- 只读体检（不安装、不建图、不导出）：

  ```shell
  /bin/zsh ./【MacOS】codegraph_init.command --check-only
  ```

- 查看运行详情：将占位路径替换为输出中的完整日志路径。

  ```shell
  tail -f "<安装输出中的完整日志路径>"
  ```

  日志名为 `codegraph_init.<工程摘要>.log`，位于系统临时目录；原 `.async.log` 是历史后台记录，当前调用不再追加。

---

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、等待与心跳 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

初始化入口取得本次导出选择后，向直接子进程交接确认，再同步等待结果并保留工程锁。默认不设置导出超时，每 `10s` 输出一次：

```text
ℹ Markdown 导出仍在运行：30s；PID=xxx
```

可配置：

| 变量 | 默认值 | 说明 |
| --- | --- | --- |
| `CODEGRAPH_EXPORT_HEARTBEAT_SECONDS` | `10` | 心跳间隔 |
| `CODEGRAPH_EXPORT_TIMEOUT_SECONDS` | `0` | 导出超时，`0` 表示不超时 |
| `CODEGRAPH_EXPORT_ASYNC` | `0` | 兼容旧参数；始终等待导出并保留工程锁，不切断交互 |

---

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、导出参数 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 变量 | 默认值 | 说明 |
| --- | --- | --- |
| `CODEGRAPH_MD_OUT_DIR` | `.codegraph/codegraph.md` | 输出目录 |
| `CODEGRAPH_MD_EDGE_KINDS` | `auto` | 自动根据数据库实际边类型导出 |
| `CODEGRAPH_MD_EDGE_SCAN_LIMIT` | `20000` | 扫描边数上限 |
| `CODEGRAPH_MD_EDGE_EXPORT_LIMIT` | `5000` | 明细导出边数上限 |
| `CODEGRAPH_MD_GRAPH_EDGE_LIMIT` | `25` | 单张符号图边数 |
| `CODEGRAPH_MD_GRAPH_DIRECTION` | `LR` | 图方向 |

- 更完整导出：

  ```shell
  CODEGRAPH_MD_EDGE_SCAN_LIMIT=100000 \
  CODEGRAPH_MD_EDGE_EXPORT_LIMIT=20000 \
  pod install
  ```

- 只更新数据库，不导出文档：

  ```shell
  CODEGRAPH_SKIP_EXPORT=1 pod install
  ```

---

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、日志文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 日志 | 说明 |
| --- | --- |
| 系统临时目录中的 `codegraph_init.<工程摘要>.async.log` | 以前后台调用留下的日志，当前同步入口不再写入 |
| 系统临时目录中的 `codegraph_init.<工程摘要>.log` | 初始化 / 同步 / 调度与工具链体检日志，保留 CLI 的原始状态 JSON |
| 系统临时目录中的 `codegraph_export_md.log` | 导出脚本前台日志 |
| 系统临时目录中的 `codegraph_export_md.async.log` | 以前独立后台调用留下的日志，当前不再启动第二层后台导出 |

终端用系统自带 `plutil` 将状态 JSON 按字段分行，以两个空格显示嵌套层级。格式化失败时报告本次状态读取错误，原始 JSON 留在日志供排查。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、环境开关与恢复边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 参数 / 环境变量 | 默认值与行为 |
| --- | --- |
| `--project-root 路径` / `JOBS_CODEGRAPH_PROJECT_ROOT` | 默认按脚本位置定位工程，不依赖终端当前目录 |
| `--check-only` | 禁止安装、索引、导出和工程锁写入，仅记录诊断日志 |
| `CODEGRAPH_ALLOW_INSTALL` | 默认 `1` 表示允许询问；每项仍需用户非空输入，`0` 禁止安装、修复或工具升级 |
| `JOBS_POD_INSTALL_OFFLINE=1` | 覆盖允许安装开关，缺依赖立即停止本次地图任务 |
| `JOBS_POD_INSTALL_INTERACTION` | 默认 `interactive`；`check-only` 只读体检，`skip` 跳过；默认无 TTY 时跳过写任务 |
| `CODEGRAPH_AUTO_INIT=1` / `JOBS_CODEGRAPH_INTRO_CONFIRMED=1` | 兼容旧环境，不作为跳过交互的授权 |
| `JOBS_SKIP_CODEGRAPH=1` | 跳过地图任务 |
| `CODEGRAPH_SKIP_EXPORT=1` | 只更新数据库 |

- Homebrew 缺失时需在交互终端选择安装位置：精确 `YES` 选择系统目录，其它输入或回车选择用户目录；后台无法选择时停止并提示在终端完成安装。路径失败不会自动切换，不预先收集管理员密码。
- `brew update`、当前实际使用的 Brew Node 公式升级及 CodeGraph 官方包更新均需非空输入；回车跳过。不执行全局 `brew upgrade` / `cleanup`；`brew doctor` 诊断保留。非 Brew Node 来源不强装另一份。无关 cask、tap 或 keg 警告不等于当前依赖不可执行；必需层的实际命令失败仍停止下游。
- 确认通过 Brew 安装、重装或升级 Node 后，先检查对应 Node 公式及其依赖的活动版本记录。单独确认 `brew update` 沿用原刷新流程。回车跳过、`--check-only`、显式离线、`CODEGRAPH_ALLOW_INSTALL=0` 和跳过地图任务均不会启动断链修复。
- 发现活动版本目录缺失时，最多等待可见的 Homebrew 公式、cask 或更新锁约 `10s`（独立下载锁继续并行），再核对记录归属和当前公式的稳定发行包（含 revision）。版本匹配时使用 Homebrew 定向重装一次，停用该次重装的隐式清理和下游包联动维护，之后核验安装目录、活动链接和实际 Node/npm。锁仍忙、记录不一致、版本不匹配或维护未通过复检时，本次地图任务报告具体错误并停止，CocoaPods 已完成的集成结果照常保留。
- 仅在你确认实际安装或更新后，才为本次 Homebrew 操作执行只读网络预检；回车跳过、只读检查或显式离线模式不进行该预检。
- 已有显式代理环境变量（包括空字符串）或生效的 [**Git**](https://git-scm.com/) 代理配置时保留原选择；否则动态读取已启用的系统 HTTPS / HTTP / SOCKS 代理，优先测试系统代理，失败再测试原网络链路。保留 `NO_PROXY` / `no_proxy` 和系统代理例外，不执行 PAC。
- 维护既有 Homebrew 时，预检优先使用 `HOMEBREW_BREW_GIT_REMOTE`，否则读取现有 Brew 仓库的 `origin`，没有现有配置时使用官方 GitHub；API 来源使用 `HOMEBREW_API_DOMAIN` 或官方 `formulae.brew.sh`。操作前显示脱敏来源及所选链路。
- Homebrew 引导安装单独预检实际入口：系统目录路线包含 `raw.githubusercontent.com` 官方安装器、上述 Brew Git 源及 API；用户目录路线包含 `api.github.com` 最新稳定发布接口及实际使用的 `github.com/Homebrew/brew.git`。安装完成后的维护重新按已安装 Homebrew 的实际来源选路，不沿用引导阶段的缓存。
- Git 代理使用完整 Git 来源 URL 匹配，保留按仓库路径配置的代理或显式空代理；HTTP 安装器和 API 请求不套用 Git 专属代理配置。
- 系统代理候选最多三个；每个来源的预检请求默认连接限时 `2s`、单次请求总限时 `4s`。可用 `JOBS_BREW_NETWORK_CONNECT_TIMEOUT`（整数 `1`～`30` 秒）及 `JOBS_BREW_NETWORK_PROBE_TIMEOUT`（整数 `1`～`60` 秒）调整，无效值回默认；该时限不限制真实维护命令。
- 选路仅向本次维护命令及子进程注入环境，退出即结束；不修改系统代理、Shell 启动文件、Git 配置或证书验证设置。
- 系统代理例外按逗号拆分；常见域规则及 IPv4 末尾通配（例如 `127.*`）转换后，仅在维护子进程内与原 `NO_PROXY` / `no_proxy` 合并，保留用户原旁路。无法精确转换的通配逐一匹配本次来源主机，命中时保守沿用原链路，未命中则允许测试系统代理；不将 `*zhihu.com` 近似替换为 `.zhihu.com`。启用简单主机旁路且本次来源为简单主机时，同样沿用原链路。
- 预检只覆盖本次 Brew 源和 API 主机；后续其它下载地址及完整系统代理 / PAC 规则不在预检保证内。
- 官方主机的 HEAD 结果仅用于筛选系统代理。没有可用系统代理时，沿用当前网络实测下载源。仅明确中国大陆出口时优先尝试可信镜像。其他地区及地区未知时只使用官方线路，超时或重试也不探测大陆镜像。显式代理和自定义下载源保持原样。每条安装 / 更新命令只执行一次，不在失败后自动重放全局升级或清理；短预检成功不能保证后续 Git 传输、下载和构建一定成功，也不是实际命令的总时限。
- Node/npm 缺失或损坏时 Brew 安装 / 重装一次 `node@24`，并立即复检；CodeGraph 安装前测试官方 Registry，保留平台可选包，安装后验证 CLI 与隔离建图。
- 业务初始化显式使用 `CODEGRAPH_NO_WATCH=0`，避开发布版 1.6.2 在 `NO_WATCH=1 + init --yes` 下自动写 Git hooks 的分支；临时体检样例不属于 Git 仓库，使用 `NO_WATCH=1` 防止遗留样例守护进程。
- 系统 SQLite 对没有 WAL 附属文件的数据库只读打开失败时，仅在不存在 `codegraph.db-wal` 的条件下回退到只读 immutable URI 检查 `nodes` 表；完整状态仍由 CodeGraph JSON 验收，不忽略活跃 WAL。
- PATH 与环境仅作用当前脚本和子进程，不写 Shell 或持久代理配置，不调用 `codegraph install`。工具链体检和安装日志追加保存；本工程锁在正常结束或受控中断时释放，无法确认的锁保留并报告，不能只凭旧 PID 跳过。
- 旧索引缺少 `index.state`，或 `index.reindexRecommended=true` 时，先核对项目身份，再要求精确 `YES` 执行 CLI 的全量 `index`；CLI 会重建派生数据库，并可能停止本工程已验证的地图守护进程。拒绝则保留原索引，不把未知状态强行认作完整。重建后必须重新满足 `state=complete`、待处理计数为零和不再建议重建。
- 索引完整性失败停止导出；导出固定读取已验证的本工程数据库，不从继承的 `CODEGRAPH_DB_PATH` 读取其它位置。Markdown 失败 / 超时单独报告，已完成数据库保留；辅助脚本失败不会改写 CocoaPods 的退出状态。
- `ruby ./Tests/init_workflow_test.rb/init_workflow_test.rb` 覆盖依赖链、锁及状态校验；`ruby ./Tests/interaction_test.rb/interaction_test.rb` 使用伪终端验证普通选择、精确 `YES`、旧版本重建及自动化写入保护。全部安装器使用假命令，不执行真实包安装、`pod install` 或构建；该结果不替代实际工程验收。
- `ruby ./Tests/network_regression.rb/network_regression.rb` 验证网络选路、代理与旁路保留、完整 Git 来源匹配、引导安装来源、失败传播及子进程环境隔离；使用假命令，不执行真实联网或工具安装。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

Homebrew 下载按当前公网出口选源。仅中国大陆出口优先测试清华和中科大镜像。境外和地区未知时只测官方线路，低速或失败重试也不访问大陆镜像。跳过更新且无需下载时不探测。保留用户显式源，不改全局配置。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
