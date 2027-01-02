# Objective-C · main · Bazel 一键构建

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、常用操作](#commands)
- [二、环境与影响](#environment)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：36（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

在 Finder 双击工程根目录的 [build-ios.command](../../build-ios.command)，阅读提示后按回车。也可以直接运行[脚本本体](./【MacOS】🚀Bazel一键构建.command)。入口编译可在 iPhone 和 iPad 模拟器运行的 App，运行与断点调试仍从 [Xcode 工作区](../../项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcworkspace/)进入。

## 一、<span id="commands">常用操作</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

在工程根目录任选一条命令。首次构建宿主、修改 OCR 或依赖后选完整构建。各构建模式互斥。

```shell
./build-ios.command
./build-ios.command --quick
./build-ios.command --quick --yes
./build-ios.command --native
./build-ios.command --xcode
./build-ios.command --xcode-all
./build-ios.command --help
```

| 参数 | 行为 |
| --- | --- |
| 不带参数 | 用 [bazelw](../../bazelw) 依次执行 `run //:install_ocr`、`run //:prepare`、`build //:assemble` |
| `--quick` | 仅执行 `run //:app`，适合已准备好依赖、只改 Objective-C 代码的情况 |
| `--native` | 执行 `build --config=ios //JobsOCModules:native_modules //:JobsOCBazel`，编译六个原生组件并打包独立头像示例 App |
| `--xcode` | 执行 `run //:xcodeproj`，生成聚焦头像示例的独立工程 |
| `--xcode-all` | 执行 `run //:xcodeproj_all`，在同一工程中展示全部原生组件和测试 |
| `--yes` | 免去入口的回车确认，可与任一模式组合。原有 Podfile 钩子仍按各自策略运行 |
| `-h`、`--help` | 输出用法后退出 |

## 二、<span id="environment">环境与影响</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

使用 [**MacOS**](https://www.apple.com/macos/) 系统 `/bin/zsh`，由工程的 Ruby 启动器下载并校验 [**Bazel**](https://bazel.build/)。按[工程准备说明](../../README.md#bazel)配置 Xcode、CocoaPods 和 rustup。

原生编译与工程生成模式需要 Apple Silicon、完整的 [**Xcode**](https://developer.apple.com/xcode/) 和模拟器 SDK，首次运行需联网获取工具链依赖，无需准备 Pods 和 OCR。`--native` 复用 `.jobs-bazel-cache/`，不自动安装或启动 App。`--xcode` 与 `--xcode-all` 都会覆盖 `项目入口/JobsOCBaseConfigDemo入口/JobsOCBazel.xcodeproj`，保留原工作区。打开生成的工程，选择 `JobsOCBazel` 和 iPhone 或 iPad 模拟器即可调试头像示例。

完整构建会安装 iOS OCR 库，旧产物有差异时备份到该 SDK 的 `.build-rust-ocr`。随后运行 `pod install` 及安装钩子，用原工作区一次构建宿主并导出全部组件。完整和快速模式都保留原有 Xcode 构建阶段，默认跳过 IPA 快照。

从旧目录切换到 `JobsOCModules` 后，若提示 `Missing local Pod`，在工程根目录运行 `./bazelw run //:prepare` 刷新本地路径，再执行 `--quick`。即使两个锁文件相同，[安装检查](../../Bazel/registry.rb)也会核对本地 Pod 是否存在。

主工程使用 `build-for-testing`，同时编译测试支持代码，按链接输入导出组件归档，不执行测试。在 `./bazelw info bazel-bin` 返回的目录下打开 `assemble.products/`，里面有 `JobsOCBaseConfigDemo.app`、`modules.json` 和各组件。导出的 App 保留 Widget，排除测试插件。快速模式只在 DerivedData 内构建。

如需手动安装，Bazel 的输出目录为只读，直接交给 `simctl install` 可能导致 `copyfile` 权限错误。先在工程根目录运行以下命令，得到可供安装的临时副本。只为副本的目录增加写权限，保留 Bazel 缓存原样。

```shell
products="$(./bazelw info bazel-bin)" &&
stage="$(mktemp -d)" &&
app="$stage/JobsOCBaseConfigDemo.app" &&
ditto "$products/assemble.products/JobsOCBaseConfigDemo.app" "$app" &&
find "$app" -type d -exec chmod u+w {} + &&
echo "$app"
```

按 Ctrl+C 取消。没有交互终端时须显式传入 `--yes`。脚本显示本次私有阶段日志的临时路径，完整模式的工作区构建日志保存在终端标出的日志目录下的 `Host.log`。任一步失败会停止并返回该步的退出码，已完成的步骤不会自动撤销。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
