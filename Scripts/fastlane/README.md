# JobsOCBaseConfigDemo · byPods · [**Fastlane**](https://fastlane.tools/)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、从工程根目录运行](#commands)
- [二、准备与边界](#prepare)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：27（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

双击[【MacOS】🚀Fastlane.command](./【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command)，空回车继续，用 [**fzf**](https://formulae.brew.sh/formula/fzf) 的 ↑、↓ 选任务，回车执行，← 返回，Esc 或 Ctrl+C 取消。先检查环境，再读取版本或运行测试。所有任务在本机执行，无上传和提审步骤。[启动器说明](./【MacOS】🚀Fastlane.command/README.md) · [工程脚本](../README.md)

## 一、<span id="commands">从工程根目录运行</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```shell
launcher='./Scripts/fastlane/【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command'
"$launcher" --list
"$launcher" --version
"$launcher" --lanes
"$launcher" --run check
"$launcher" --run version
"$launcher" --run test
```

`--list` 查看[菜单清单](./tasks.tsv)，`--version` 查看工具版本，`--lanes` 读取[实际任务](./Fastfile)。使用 `--run` 加下列任务名即可直接执行，首个错误会中止当前任务。运行日志在终端显示的临时路径。

| 任务 | 作用与结果 |
| --- | --- |
| `check` | 检查 [**Xcode**](https://developer.apple.com/xcode)、模拟器及宿主依赖，缺失时返回非零 |
| `version` | 读取 byPods 主 App 的 Release 版本，不改版本号 |
| `test` | 只运行 `JobsOCBaseConfigDemoTests`，保留测试结果包 |
| `ui_test` | 只运行 `JobsOCBaseConfigDemoUITests`，保留测试结果包 |
| `build` | 生成 `artifacts/DerivedData/Build/Products/Debug-iphonesimulator/JobsOCBaseConfigDemo.app` |
| `archive` | 使用现有签名生成独立的 `artifacts/archive-*/JobsOCBaseConfigDemo.xcarchive` |
| `export_ipa` | 重新归档并按[调试导出设置](./ExportOptions.plist)生成 `artifacts/ipa-*/export/*.ipa` |

## 二、<span id="prepare">准备与边界</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

默认使用 PATH 中的 Fastlane。缺少时可用 [**Homebrew**](https://brew.sh/) 执行 `brew install fastlane fzf`。若选择 [**Bundler**](https://bundler.io/)，先在本目录按 [Gemfile](./Gemfile) 执行 `bundle install`，再设置 `JOBS_FASTLANE_BUNDLE=1` 调用启动器。直接使用工具时在本目录执行 `fastlane lanes` 或 `fastlane ios version`，无需初始化。任务已禁用自动重写本说明。

宿主工作区和 Scheme 都使用 `JobsOCBaseConfigDemo`。若 `Podfile.lock` 与 `Pods/Manifest.lock` 缺失或不一致，先按[项目说明](../../README.md)在项目根目录处理 [**CocoaPods**](https://cocoapods.org/) 依赖。体检不代装依赖、不验证证书。可将 `JOBS_STABILITY_SIMULATOR` 设为 `xcrun simctl list devices available` 中的 iPhone 或 iPad UDID。指定的设备不可用时会报错并停止。未指定时优先选已启动的 iPhone，其次为已启动的 iPad。均未启动时选最后一台可用 iPhone，没有 iPhone 时选最后一台可用 iPad。

本工程从 [JobsOCModules](../../JobsOCModules/) 集成本地组件。主 App 的 [Bundle ID](./Appfile) 是 `com.JobsOCBaseConfigDemo.byPods`。与 `JobsBaseConfig` 同级放置时，总菜单选择 `OCByPods`。独立运行无需父仓。共享 Scheme 保留原有的 XBT 计时钩子，换机时请按[工程说明](../../README.md)核对外部脚本路径。测试使用模拟器临时签名，满足钥匙串测试需要。UI 测试会操作模拟器上的 App，请使用测试数据。仅安装过模拟器依赖时，先按[工程说明](../../README.md)恢复真机依赖，再执行归档。

构建共享本目录的 `artifacts/DerivedData`，按任务保留独立 `.xcresult`，请逐次运行。设置 `JOBS_SKIP_BUILD_IPA=YES` 跳过宿主 IPA 快照，保留工程根 `build/`。真机归档和调试包要求主 App 及 Widget 已有可用签名与描述文件，沿用工程团队配置，不传 `-allowProvisioningUpdates`。导出失败会保留归档。开发包仅用于有权限的测试设备。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
