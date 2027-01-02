# `【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、目录结构](#jobs-toc-heading-2)
- [二、适用场景](#jobs-toc-heading-3)
- [三、运行方式](#jobs-toc-heading-4)
- [四、执行前检查](#jobs-toc-heading-5)
- [五、脚本执行流程](#jobs-toc-heading-6)
- [六、核心动作](#jobs-toc-heading-7)
- [七、日志文件](#jobs-toc-heading-8)
- [八、风险说明](#jobs-toc-heading-9)
- [九、常见问题](#jobs-toc-heading-10)
  - [1. 执行后怎么确认？](#jobs-toc-heading-11)
  - [2. Flutter 工程应该放哪里？](#jobs-toc-heading-12)
- [十、未执行声明](#jobs-toc-heading-13)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：49（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

`【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command` 是一个可双击运行的 macOS `.command` 脚本。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command/
├── 【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command
└── README.md
```

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

它用于修复 [**Xcode**](https://developer.apple.com/xcode) 工程里 User Script Sandboxing 影响 [**CocoaPods**](https://cocoapods.org/) 构建脚本的问题，会把 `project.pbxproj` 里的 `ENABLE_USER_SCRIPT_SANDBOXING` 设置为 `NO`。

- CocoaPods 构建阶段脚本被 Xcode 沙盒限制，导致构建失败。
- Flutter iOS 子工程或原生 iOS 工程需要批量关闭 User Script Sandboxing。
- 需要自动识别 `.xcodeproj` 并修改 `project.pbxproj`。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 方式一：在 [**Finder**](https://support.apple.com/guide/mac-help/welcome/mac) 里双击 `【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command`。
- 方式二：在终端进入当前目录后执行：

  ```shell
  chmod +x "./【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command"
  "./【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command"
  ```


## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、执行前检查 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

这份 `README.md` 用于在双击前把脚本用途、执行流程、风险点和排查方式说清楚。Jobs出品，必属精品，但危险动作也必须摊开讲明白。

- 确认脚本放在 iOS 工程根目录，或 Flutter 工程根目录。
- 确认工程已纳入 Git，修改前最好能用 `git diff` 回滚。
- 确认 `.xcodeproj/project.pbxproj` 当前没有未备份的重要手动改动。
- 如果自动找不到 `.xcodeproj`，准备手动拖入工程文件。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、脚本执行流程 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```mermaid
flowchart TD
  A["显示说明并等待回车"]
  B["识别 Flutter / 原生 iOS"]
  C["定位 xcodeproj"]
  D["修改 project.pbxproj"]
  E["输出完成"]
  A --> B
  B --> C
  C --> D
  D --> E
```

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、核心动作 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

1. 显示脚本说明并等待回车。
2. 如果当前目录有 `ios` 和 `lib`，按 Flutter 工程处理并进入 `ios`。
3. 否则按原生 iOS 工程处理。
4. 优先查找 `项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcodeproj`，兼容旧工程目录，找不到则要求手动拖入。
5. 定位 `project.pbxproj`。
6. 将已有 `ENABLE_USER_SCRIPT_SANDBOXING` 替换为 `NO`，或在所有 `buildSettings` 中追加该设置。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、日志文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

脚本会写入 `$TMPDIR/【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.log`。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 会直接修改 `.xcodeproj/project.pbxproj`，这是工程配置文件。
- 脚本没有自动备份，执行前建议先提交 Git 或手动备份。
- 使用 macOS `sed -i ""` 语法，非 macOS 环境不要执行。
- 先核对显示的工程路径。只有未配置项目入口的旧工程才按目录顺序选择。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">九、常见问题 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">1. 执行后怎么确认？ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

运行 `git diff`，检查 `project.pbxproj` 里 `ENABLE_USER_SCRIPT_SANDBOXING = NO;` 是否符合预期。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">2. Flutter 工程应该放哪里？ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

放在 Flutter 工程根目录，脚本会自动进入 `ios` 子目录。
## <span id="jobs-toc-heading-13" data-jobs-toc="v2">十、未执行声明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 本次整理只读取脚本源码并生成 `README.md`，没有在 macOS 真机环境执行脚本。
- 当前打包环境不提供 macOS 专属工具链，未执行 `【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command` 的真实安装、下载、构建或系统修改动作。
- 脚本源码保持原样，仅新增同目录 `README.md` 并按同名文件夹重新打包。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
