# CI 配置回归

## 🔥 <span id="前言">前言</span>

> 当前总行数：12（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

由 [**Ruby**](https://www.ruby-lang.org/) 标准库读取两份 workflow，并运行其中实际的 Xcode 选择代码与协议图生成器；不构建、提交或推送 App。

## 一、<span id="run">运行方式</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

在仓库根运行：

```shell
ruby .github/tests/WorkflowConfiguration/regression.rb
ruby .github/tests/WorkflowConfiguration/regression.rb --graph-only
```

## 二、<span id="coverage">回归范围与限制</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

完整模式验证 runner 与 Xcode 27 选择、中文空格路径、拒绝其它主版本、`xcodebuild` 子命令失败传递，以及 Rust 1.95.0 准备、OCR 构建进程版本隔离、随仓源码／锁文件存在及源码构建先于 CocoaPods 安装。协议图模式验证真实头文件、输出目录、push／pull_request 触发路径、真实 Mermaid 生成，以及缺失／空目录的失败结果；Linux 图表 job 只执行该模式。

完整模式检查整个 job 的 360 分钟上限及串行顺序。双配置 Pods 构建限 120 分钟，逐套回归与主工程 `ApplicationTests` 合计限 200 分钟，后续主 App 构建限 125 分钟。内部单次命令上限分别为 Pods 构建 3300 秒、Pod 测试准备 1800 秒、主工程签名测试宿主构建 3600 秒、测试执行 600 秒和主 App 构建 3600 秒。冷构建能否按时完成以当次运行记录为准。

测试阶段同时启用 `--separate-test-builds` 和 `--batch-test-builds`。普通免签名 Debug 测试每批最多准备 16 套，`JobsBaseUI`、`JobsOCSearcher` 和 Release 仍单独准备。各套测试独立执行并保留各自的 `.xcresult`，批次工作区随原有 `OwnedPodsBatch` 目录归档。配置回归用 `Shellwords` 检查两个开关各出现一次，拒绝开关缺失或重复、阶段缺失或错序、时限缩短、参数重复、数值前缀相同的扩大值和批次归档缺失。

Xcode 选择的成功／失败分支使用隔离命令夹具，不代表托管 runner 或 App 构建通过。协议 Mermaid 从本仓实际头文件生成到系统临时目录，不改已有 PNG；Chrome 渲染及云端完整流水线另验。CI 的 OCR 构建脚本是必需准备步骤，失败时保留日志并阻止后续测试、打包。

完整模式还执行[CI空间回收真实临时夹具](../../../Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/Tests/ci_disk_regression.rb/README.md)，并从 YAML 解析真实步骤、按 Shellwords 精确核准四个阶段的生产 helper 调用。它验证 run／attempt 专属 Rust cache、SDK 导出后回收、完整测试及 Keychain 审计后的独立 AppTests 中间目录回收、主 App 双配置成功后的回收，以及打包前已保全原始验证记录；测试检查点、正式验证和磁盘回执使用不同 artifact 名称且不覆盖。负向变异拒绝错序、缺少归属、改清 Products、在失败后清理、共享 cache 和同名上传。生产 helper 与其回归本体均以 baseline 的 `ci_helpers` 冻结 SHA，并实际纳入源码指纹；本地夹具不保证目标 runner 容量足够。

[返回仓库说明](../../../README.md)

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
