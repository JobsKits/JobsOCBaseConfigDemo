# Pod Install 与 Pod Update 的终端输出

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、如何判断结果](#jobs-toc-heading-2)
- [二、入口与日志](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：17（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

[`jobs_pod_output.rb`](./jobs_pod_output.rb) 统一展示本工程 [**CocoaPods**](https://cocoapods.org/) 的安装与更新过程。它只处理输出，输入仍由原任务读取。迁移工程时保留 `Podfile` 和整个 `Scripts/ScriptsByPods/` 目录。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、如何判断结果 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 终端显示 | 含义 |
| --- | --- |
| 绿色 `[OK]` | 命令返回 0，未收到跳过记录。 |
| 黄色 `[SKIP]` | 命令返回 0，有子步骤明确报告跳过。 |
| 红色 `[ERROR]` | 命令失败。即使前面有成功或跳过的步骤，也保留失败退出码。 |

确认提示为红色粗体。成功的单步与安装完成的 Skills 为绿色。等待下载时，行尾轮换竖线、斜线、横线、反斜线并显示秒数。克隆另起一行，末尾的点按 `.`、`..`、`...` 循环。收到新消息或进程退出时停止刷新。

彩色终端用绿色下划线标出正文、警告、错误和下载进度里的 URL，包括 `http://`、`https://` 和 `socks5h://` 代理地址。「下载出口 地区 · URL」中的地址使用蓝色下划线。一行有多个地址时分别标记，地址后的标点与说明恢复原色。样式只用于终端显示，命令参数与日志中的实际地址保持不变。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、入口与日志 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 在 `Podfile` 所在目录执行 `pod install` 或 `pod update` 时，`JobsPodOutput.attach!` 仅接管直接连接交互终端的命令。Finder 的安装操作也走这条路径。更新操作可由外层脚本汇总结论，避免重复提示。
- [**Xcode**](https://developer.apple.com/xcode/) Behaviors 与 [**Sourcetree**](https://www.sourcetreeapp.com/) 的脚本可通过管道调用本文件。`--log` 向指定日志追加纯文本，`--result` 只向调用方预建的私有空文件写入 `skip` 标记。上层分别读取命令退出码和跳过标记。
- Sourcetree 内置窗口、`NO_COLOR`、`TERM=dumb` 和重定向输出不添加动画。交互命令显式指定 `--no-ansi` 时也关闭颜色。前台脚本的临时日志位置由对应入口显示。

---

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
