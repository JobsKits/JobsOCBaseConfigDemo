# `network_regression.rb`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、覆盖范围](#jobs-toc-heading-2)
- [二、运行方式](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：19（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

使用 [**Ruby**](https://www.ruby-lang.org/) 和系统 zsh，对所属主脚本内的 Homebrew 网络函数进行隔离回归；不连接真实网络、不安装或升级软件。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、覆盖范围 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 模拟官方慢速、镜像快速和第二轮避开原线路的重试，逐条检查首轮及重试请求。只有明确大陆出口时才允许访问大陆镜像。
- 系统代理可用时优先使用，探测失败后回退当前链路。
- 系统代理预检失败时由当前链路执行一次实际请求。显式配置和当前链路不做额外 HEAD，实际传输错误原样返回。
- 六种大小写显式代理变量，包括已设置为空字符串的配置，均不被自动选路覆盖。
- 显式 Git 代理（包括按仓库路径匹配及空代理值）与 `no_proxy` / `NO_PROXY` 的保留；API 探测不套用 Git 专属代理；日志中的测试凭据脱敏。
- 预检取消时保留退出码 130，不进入下载或安装。测试在 `sandbox-exec` 禁网沙盒中执行选路函数，拦截安装器、绝对路径 `curl` 与安装器的 Shell 调用。缺少沙盒或安装器调用方式变化时直接停止。
- 代理仅注入子进程，父进程环境不变；非 HTTP 来源不进行不匹配的 HTTP 探测。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在本目录执行：

```shell
ruby ./network_regression.rb
```

测试自动定位所属脚本包内的同名 `.command`，只载入函数并移除最终 `main "$@"` 调用。可用 `JOBS_BREW_TEST_SCRIPT` 显式指定其它待测脚本路径；失败返回非零退出码。临时目录在测试结束后清理。

系统代理快照、探测结果和维护命令均在测试进程中替换；真实入口的回车、取消、只读和离线行为由相邻交互 / 工作流测试覆盖。复制时保留本测试包装目录和所属主脚本。

<!-- jobs-language-terminal-style-v1 -->

**终端配色保护：** `network_regression.rb` 直接运行时，在可可靠保存与恢复配色的交互终端中临时使用黑底白字和统一强调色；正常退出、失败及可捕获中断后恢复进入前的配色，保留原业务清理和退出状态。导入本文件不接管终端；无法可靠保护、纯文本模式或无交互终端时按纯文本约定降级。运行中另行修改的颜色会保留并报告冲突，强制终止后可按运行提示使用独立恢复入口。 此实现保留原解释器选项和预载状态；无可用 fork、Windows 或预载多线程时不重启脚本，以纯文本继续。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
