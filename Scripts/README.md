# 工程脚本

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、脚本入口](#jobs-toc-heading-2)
- [二、现有 Xcode Behaviors](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：15（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

本目录收纳随工程使用的开发、安装和验证入口。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、脚本入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [Fastlane 本地任务](./fastlane/README.md)提供环境检查、版本读取、测试、模拟器构建、签名归档和开发 IPA 导出，双击[启动器](./fastlane/【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command)选择。
- [Bazel 一键构建](./【MacOS】🚀Bazel一键构建.command/README.md)从[工程根入口](../build-ios.command)生成模拟器 App 和组件，支持快速构建。
- [ScriptsByPods](./ScriptsByPods/README.md)提供 CocoaPods 选源、安装挂载和本地验收脚本。
- [ScriptsByAI](./ScriptsByAI.command/README.md)提供当前项目的 Codex Skills 安装。普通 `pod install` 会在集成后调用，也可以从工程根目录手动运行 `./Scripts/ScriptsByAI.command/ScriptsByAI.command`。
- [WebSocket 联调工具](./tools/【MacOS】websocket_chat.command/README.md)提供终端服务、启动自检和端口选择。
- [CI](./CI/README.md)生成 Objective-C 协议图。
- [Tests](./Tests/README.md)核对 CI 配置、Xcode 成员、依赖和模拟器。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、现有 Xcode Behaviors <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Xcode「当前工程 · Pod Install」和「当前工程 · Pod Update」都以工程根目录为基准，在 `Scripts/ScriptsByPods/` 查找相应入口。行为配置保存在 Xcode 用户设置中。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>

- [【MacOS】启动JSON_SERVER.command](<./【MacOS】启动JSON_SERVER.command/README.md>)
