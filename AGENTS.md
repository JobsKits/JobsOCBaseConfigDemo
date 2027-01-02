# JobsOCBaseConfigDemo · byPods 项目级 AI 工作规约

![Jobs出品，必属精品](./icon.png)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、按实际差异同步官网](#sync)
- [二、目录与双仓边界](#structure)
- [三、依赖数据中心](#dependency-data)
- [四、验证与交付](#delivery)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

本规约适用于 byPods 分支的本地 Pod集成工程。先读[工程说明](./README.md)、[官网维护说明](./.官网/README.md)和变更目录的下级规约。两个分支共享远端，独立维护集成形态及证据。

## 一、<span id="sync">按实际差异同步官网</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

1. 每次改动项目代码，都在同一任务内检查 `git status --short`、`git diff --name-status`、`git diff --cached --name-status` 及未跟踪文件。跨版本使用明确的基线与目标提交，必要时通过 `git log -p -- 路径` 查清原因。保留用户已有改动。
2. 从变更定位消费方及[官网](./.官网/index.html)中对应的入口、示例、数据、评分、图表或说明，仅同步受影响部分并逐项复验。内部调整没有改变公开事实时记录核对依据，无须全站重审或改日期。
3. 页面、入口、默认项、资源或行为改变时同步[资产盘点](./.项目相关报告/App骨架功能盘点.md)。按需求对齐原地交互和返回路径，保持项目全名及分支可识别，核对窄屏、桌面、浅色与深色。区分网页模拟、源码可见、模拟器及真机实测。
4. 脚本、安装模式和构建阶段改变时，对照 [Podfile](./Podfile)、[依赖声明](./Podfile.deps)、[工程配置](./项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcodeproj/project.pbxproj)、[脚本入口](./Scripts/ScriptsByPods/README.md) 和根说明的「特色一览」。分开核对安装、更新和各自完整与精简分支。

## 二、<span id="structure">目录与双仓边界</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 自建能力由 `JobsOCModules/<组件名>@Pods` 承载。核对 Podspec、公开头、Core、Support、资源、测试规格和宿主实际接入。沿用组件级 [AGENTS.md](./JobsOCModules/AGENTS.md) 及各包规约，按本包 [生成器说明](./Scripts/组件官网.mjs/README.md) 同步受影响的组件说明、接入代码、评分、子站与组件目录。
- 同名能力在 `main` 对应主工程或 `Libs/` 的现有实现。仅同步 Jobs 自维护能力、文档和样例。不要向老工程增添本地 Pod 或复制整个目录。核对 Swift Package 清单及实际消费方，不手改派生结果。
- 各仓根 `.官网/` 维护工程入口和结构化数据，[组件官网](./JobsOCModules/.官网/index.html) 维护本分支组件。`Scripts/` 放工程脚本，同名脚本目录就近保留说明。盘点和内部专项报告放 `.项目相关报告/`，不挂入 Xcode 工作区、目标、资源或构建阶段。
- 仅改 Jobs 自维护或明确接管内容。排除 `Pods/`、`ManualByOCPods@Pods/`、其他手工第三方、供应商和生成源码。用真实入口和相对路径定位资源。保护本机数据、密钥、无关改动和 Git 忽略边界。

## 三、<span id="dependency-data">依赖数据中心</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

1. 人通过官网查看上下游、版本与直接或传递关系。AI 读取唯一底稿 [graph.json](./.官网/Dependencies/graph.json)，先查 `schemaVersion`。顶层汇总本地声明，边按使用方、依赖方排列。`specs[].path` 定位原文，`testOnly` 标出仅来自 Ruby 测试规格的边。核实动态声明、子规格与循环路径。`resolved` 来自本机 `Podfile.lock`，不代表宿主直接集成代码的完整调用图。
2. [生成器](<./Scripts/ScriptsByPods/Cocoapods相关脚本/【MacOS】🔍查询Xcode工程依赖关系.command/generate_graph.rb/README.md>) 由 `post_integrate` 注册，在 `pod install` 或 `pod update` 成功退出时读取最终锁文件。完整和精简模式均离线同步，内容相同不写入。只读、跳过、失败或未写锁文件时保留原数据。缺锁检出只核实声明，锁定快照须在实际同步后另验。
3. 在工程根运行下方只读校验。需要重建时移除 `--check`。不手写图谱、不恢复根目录长报告。双击浏览用 `offline.js` 仅为本机派生缓存。按分支复核真实 Podspec、版本、组件目录和图谱间的差异，不将绝对路径、私有源或未授权文件带入发布。

```shell
ruby 'Scripts/ScriptsByPods/Cocoapods相关脚本/【MacOS】🔍查询Xcode工程依赖关系.command/generate_graph.rb/generate_graph.rb' --root . --check
```

## 四、<span id="delivery">验证与交付</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 对照代码差异、官网改动与回归证据。按需检查 [Markdown 过滤器](./.jobs-markdown-toc/README.md)、双击与 HTTP 入口、组件链接、依赖图谱、脚本隔离测试和受影响的应用行为。将未执行、跳过与通过分别记录。
- 提交、推送及更新父仓指针须有对应授权。发布前核对 [Pages 部署](./.github/workflows/website-pages.yml) 与本分支实际路径，保留另一分支内容。发布后核对同一提交的工作流、站点和[模拟器任务](./.github/workflows/build_simulator_app.yml)，不把本地验证当作远端通过。

- **[Bazel 构建](./README.md#bazel)**　保留 JobsOCModules、单库 SwiftPM、根 JobsAllPods 和原 Xcode 工作区。核对 Podspec、安装锁和实际 Pods 目标，排除 Stability 测试边。组件归属或依赖变更时，运行 `ruby Bazel/registry.rb` 更新本仓注册表，再执行 `./bazelw run //:verify`。按改动验证单库、全量、App、测试和模拟器工作流。两分支在 [JobsOCModules](./JobsOCModules/BUILD.bazel) 统一提供 `//JobsOCModules:组件名`，保留根目标兼容入口。原生库由 [native.bzl](./Bazel/native.bzl) 从本分支注册表选源。改动时核对单库、原生测试、示例 App 和两种工程视图。完整构建使用一次 `//:assemble`，勿串联批编与宿主。

- **JobsOCR 双向维护**　任一使用端或产品仓修改共享实现时，AI 在同一任务内核对产品与全部已接入的副本。逐项合并 Rust 核心、CLI、C 接口、测试、Cargo 依赖及锁、许可和 [Bazel 规则](./Bazel/OCR/defs.bzl)。用产品仓的 `Bazel/check_consumers.rb` 传入各 SDK 目录做只读比对。保留宿主的打包方式、目录和独立改动，冲突未判明时保留两侧并列出差异。构建只用仓内文件，禁止引入本机产品仓路径、跨仓软链接或自动覆盖脚本。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
