# `【MacOS】💉修复新版本Xcode缺失 libarclite.command`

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
  - [1. 什么时候需要它？](#jobs-toc-heading-11)
  - [2. 复制到哪里？](#jobs-toc-heading-12)
  - [3. 失败先看哪里？](#jobs-toc-heading-13)
- [十、未执行声明](#jobs-toc-heading-14)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：56（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

`【MacOS】💉修复新版本Xcode缺失 libarclite.command` 是一个可双击运行的 macOS `.command` 脚本。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
【MacOS】💉修复新版本Xcode缺失 libarclite.command/
├── 【MacOS】💉修复新版本Xcode缺失 libarclite.command
└── README.md
```

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

它用于修复新版本 [**Xcode**](https://developer.apple.com/xcode) 缺失 `libarclite_*.a` 导致旧项目链接失败的问题：从 [**GitHub**](https://github.com) 仓库下载库文件，并复制到 `$(xcode-select -p)/Toolchains/XcodeDefault.xctoolchain$SYSTEM_USR_DIR/lib/arc`。

- 旧 iOS 项目在新 Xcode 下报 `libarclite` 相关链接错误。
- 确认需要把 `libarclite_*.a` 补回 Xcode Toolchain。
- 愿意使用 `sudo` 修改 Xcode.app 内部目录。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 方式一：在 [**Finder**](https://support.apple.com/guide/mac-help/welcome/mac) 里双击 `【MacOS】💉修复新版本Xcode缺失 libarclite.command`。
- 方式二：在终端进入当前目录后执行：

  ```shell
  chmod +x "./【MacOS】💉修复新版本Xcode缺失 libarclite.command"
  "./【MacOS】💉修复新版本Xcode缺失 libarclite.command"
  ```


## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、执行前检查 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

这份 `README.md` 用于在双击前把脚本用途、执行流程、风险点和排查方式说清楚。Jobs出品，必属精品，但危险动作也必须摊开讲明白。

- 确认已安装完整 Xcode，并且 `xcode-select -p` 指向目标 Xcode。
- 确认已安装 `git`。
- 确认可以访问 `https://github.com/JobsKits/Xcode_Sys_lib.git`。
- 确认你接受修改 Xcode.app 内容，并准备输入管理员密码。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、脚本执行流程 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```mermaid
flowchart TD
  A["显示修复说明"]
  B["用户回车确认"]
  C["检查 git / Xcode 路径"]
  D["下载 libarclite 仓库"]
  E["sudo 复制到 Toolchain"]
  F["打开目录"]
  A --> B
  B --> C
  C --> D
  D --> E
  E --> F
```

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、核心动作 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

1. 补齐基础 PATH，避免双击环境找不到常用命令。
2. 打印即将执行的说明和目标目录。
3. 等待用户按回车继续。
4. 检查 `git`。
5. 清理并创建 `$TMPDIR/xcode_sys_lib_fix`。
6. 浅克隆 `Xcode_Sys_lib` 仓库。
7. 查找 `libarclite_*.a`。
8. 使用 `sudo mkdir -p` 创建 Xcode Toolchain 目标目录。
9. 使用 `sudo install -m 0644` 复制库文件。
10. 打开下载目录和最终目标目录。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、日志文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前脚本没有定义独立 `LOG_FILE`，输出主要打印在终端里；建议从终端运行并保留输出。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 会使用 `sudo` 修改 Xcode 安装目录，属于高风险系统级开发环境修改。
- 会删除 `$TMPDIR/xcode_sys_lib_fix` 临时目录。
- 如果 Xcode 后续升级或重装，补丁可能失效，需要重新确认。
- 脚本只要求回车继续，不要求输入 `YES`，执行前要自己确认风险。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">九、常见问题 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">1. 什么时候需要它？ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

只有遇到 `libarclite` 缺失导致的链接错误时才需要，不建议无故执行。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">2. 复制到哪里？ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

复制到 `$(xcode-select -p)/Toolchains/XcodeDefault.xctoolchain$SYSTEM_USR_DIR/lib/arc`。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">3. 失败先看哪里？ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

看终端中 `git clone`、`xcode-select -p`、`sudo install` 的具体错误。
## <span id="jobs-toc-heading-14" data-jobs-toc="v2">十、未执行声明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 本次整理只读取脚本源码并生成 `README.md`，没有在 macOS 真机环境执行脚本。
- 当前打包环境不提供 macOS 专属工具链，未执行 `【MacOS】💉修复新版本Xcode缺失 libarclite.command` 的真实安装、下载、构建或系统修改动作。
- 脚本源码保持原样，仅新增同目录 `README.md` 并按同名文件夹重新打包。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
