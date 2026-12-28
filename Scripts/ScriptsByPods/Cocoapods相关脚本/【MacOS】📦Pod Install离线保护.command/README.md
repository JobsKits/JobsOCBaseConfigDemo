# `Pod Install 本地脚本保护`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、目录文件](#jobs-toc-heading-2)
- [二、执行顺序](#jobs-toc-heading-3)
  - [2.1、依赖解析与工具检查](#jobs-toc-heading-4)
  - [2.2、集成完成后的收尾任务](#jobs-toc-heading-5)
  - [2.3、成功退出后同步官网依赖图](#jobs-toc-heading-6)
- [三、安全边界](#jobs-toc-heading-7)
- [四、独立运行](#jobs-toc-heading-8)
- [五、日志](#jobs-toc-heading-9)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：48（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

本目录负责 [**CocoaPods**](https://cocoapods.org/) 的收尾脚本。依赖解析前不生成图谱、不询问授权。集成后的 PIF 恢复与 [**CodeGraph**](https://github.com/colbymchenry/codegraph) 更新仍按原有保护规则执行。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、目录文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [Ruby 挂载器](./jobs_pod_install_offline_guard.rb/README.md)由 [Podfile](../../../../Podfile) 在开头加载，只初始化本次运行的状态，不读取键盘或调用外部脚本。
- [收尾入口](<./【MacOS】📦Pod Install离线保护.command>)在 `post_integrate` 中执行，也可单独运行。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、执行顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">2.1、依赖解析与工具检查 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `pod install` 和 `pod update` 都由 CocoaPods 解析、下载和集成依赖。网络适配、源选择、辅助流程确认和终端输入保持各自的处理顺序。挂载器不再执行前置任务。

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">2.2、集成完成后的收尾任务 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

正常 `pod install` 由 Podfile 在 `post_integrate` 先完成 PIF 自动解锁，随后调用本入口处理可选的 CodeGraph 任务。独立运行本入口时，可另外诊断或手动恢复 PIF。

- 完整更新或独立运行时，如出现 PIF 恢复提示，直接回车执行。非空输入（含空格）或输入结束均取消本次恢复。

- 确认后检测当前用户是否存在活动 `xcodebuild` 或构建服务子进程，有活动构建时安全跳过。

- 无活动构建时终止空闲的 `SWBBuildService` / `XCBBuildService`，再用工作空间只读列表命令重建会话。

- 前台调用 `../../自动化测试相关脚本/【MacOS】codegraph_init.command/【MacOS】codegraph_init.command`，传入明确工程根目录；等待工具链体检、索引和 Markdown 导出结束，真实输入和结果均保留在当前终端。

- 缺失或损坏工具须经终端选择后补齐。Homebrew 目前没有该官方 CodeGraph 对应 formula，因此优先通过 Brew 管理 `node@24`，再从官方 npm 包 `@colbymchenry/codegraph` 安装 CLI 到用户独立前缀；安装前展示来源。已有健康 CLI 复用，更新和重建地图按子脚本说明确认。

- 子任务失败会继续其余辅助任务并汇总失败；调度器返回非零供 Podfile 告警，不篡改 CocoaPods 已经得出的安装结果。

完整体检覆盖系统 zsh / bash / curl / Git 与 CLT、Brew 版本 / 配置 / doctor、Node.js 实际执行、npm 版本 / prefix / root、SQLite 内存查询，以及 CodeGraph 版本、子命令能力与隔离样例建图。随后按目标工程检查 `status --json` 的路径与索引完整性；不是仅检查 `command -v`。产物为工程根下的 `.codegraph/codegraph.db` 与 `.codegraph/codegraph.md/`，索引刷新、Markdown 按导出脚本既有覆盖规则更新。

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">2.3、成功退出后同步官网依赖图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `post_integrate` 时锁文件可能尚未落盘。[Podfile](../../../../Podfile) 在该阶段登记退出回调，等 `pod install` 或 `pod update` 成功退出时读取最终的 `Podfile.lock`。输入 `YES` 的完整流程和未输入 `YES` 的精简流程都在当前 Ruby 进程内调用[生成器](<../【MacOS】🔍查询Xcode工程依赖关系.command/generate_graph.rb/generate_graph.rb>)一次，同步[官网依赖数据](../../../../.官网/Dependencies/graph.json)。不另起脚本、不请求网络，也无需再次确认。
- `JOBS_POD_INSTALL_INTERACTION=skip`、`JOBS_POD_INSTALL_INTERACTION=check-only` 或 `JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY=1` 禁止写入依赖图。纯净模式的限制针对外部脚本，默认交互策略下仍会执行进程内同步。命令失败或缺少锁文件时保留原数据，图谱同步失败只告警。
- 独立运行收尾入口只处理 PIF 和 CodeGraph，不会触发上述退出回调。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">三、安全边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 不删除或覆盖 `Pods`、`Podfile.lock`、`.xcworkspace`、`DerivedData`。
- 不调用 `Kernel.exit(0)` 跳过 CocoaPods，也不使用空依赖 Podfile 重新集成工程。
- 不对 `pod ipc`、`pod repo` 等无关命令注入收尾任务。
- 交互模式由 `JOBS_POD_INSTALL_INTERACTION=interactive|check-only|skip` 选择，默认 `interactive`；`JOBS_POD_INSTALL_HOOK`、`JOBS_SKIP_README` 或 `CODEGRAPH_AUTO_INIT` 不代表用户已确认。
- `interactive` 没有 TTY 或输入结束时，收尾脚本不把管道输入当授权，不默认安装工具或更新地图。
- `check-only` 只读检查，不安装、不恢复 PIF、不建图或导出。选择 `skip` 可跳过收尾脚本。
- CodeGraph 的工具安装与索引只在集成成功后的前台流程执行，失败明确显示并记入日志，不把依赖安装改判为失败；`JOBS_SKIP_CODEGRAPH=1` 完全跳过。首次创建地图、已有地图更新均由同一入口处理。
- 显式 `--offline` 或 `JOBS_POD_INSTALL_OFFLINE=1` 禁止辅助脚本安装或升级工具。`CODEGRAPH_ALLOW_INSTALL=0` 单独禁止 CodeGraph 安装工具。确认后可使用已有工具更新地图。这些开关不保证 CocoaPods 依赖解析完全离线。
- CodeGraph 子脚本使用 `.codegraph/.jobs-update.lock` 工程锁避免并发更新；不再用后台 PID 代替执行结果。
- PIF 脚本遵守活动构建保护、当前用户进程边界和跨工程互斥锁。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">四、独立运行 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在本目录执行以下任一命令，只读检查安装完成后的 PIF 和 CodeGraph 工具链。

```shell
./【MacOS】📦Pod\ Install离线保护.command --check-only
./【MacOS】📦Pod\ Install离线保护.command --post-integrate --check-only
```

交互模式下，阅读绿色自述后按回车继续，误输入时重新等待，输入结束则取消。后续操作由各子脚本分别提示。

- 保留旧参数 `--preflight`。单独指定时仅提示迁移并成功退出，不等待确认、不启动子任务、不写业务日志。与 `--post-integrate` 同时使用时照常执行收尾任务。
- `--post-integrate`：依次确认 Xcode PIF 会话恢复和 CodeGraph 体检 / 地图更新。
- `--offline`：禁止辅助脚本安装或升级工具，保留已有工具和交互确认。
- `--check-only`：只读检查，CodeGraph 同步执行 `--check-only` 完整体检，不安装、不建图、不导出。
- `--project-root 路径`：指定包含 `Podfile` 的工程根目录。

从 Podfile 设置 `JOBS_POD_INSTALL_INTERACTION=check-only` 或兼容开关 `JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY=1`，可使收尾任务只读。`JOBS_POD_INSTALL_PURE=1`、`JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS=1` 或 `JOBS_POD_INSTALL_INTERACTION=skip` 均跳过本调度器的收尾任务。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">五、日志 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

日志位于系统临时目录，并使用工程路径摘要隔离各工程：

- `【MacOS】📦Pod Install离线保护.<工程摘要>.log`：统一入口汇总。
- `codegraph_init.<工程摘要>.log`：CodeGraph 前台执行日志；按工程隔离，具体位置随执行输出显示。
- PIF 子脚本保留自己的同名日志。只读检查不创建业务产物。

隔离交互回归入口：

```shell
ruby ./Tests/interaction_workflow_test.rb/interaction_workflow_test.rb
```

[隔离回归](./Tests/interaction_workflow_test.rb/README.md)使用临时工程、假子脚本与 PTY，不执行真实 CocoaPods、Homebrew、PIF 恢复或 CodeGraph。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
