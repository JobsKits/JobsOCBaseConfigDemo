# `【MacOS】🔍查询Xcode工程依赖关系.command`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、查看依赖](#jobs-toc-heading-2)
- [二、手动运行](#jobs-toc-heading-3)
- [三、自动刷新](#jobs-toc-heading-4)
- [四、验证](#jobs-toc-heading-5)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

离线解析 [**Xcode**](https://developer.apple.com/xcode) 工程的本地 Podspec 和 `Podfile.lock`，在工程内更新 [官网依赖图数据](../../../../.官网/Dependencies/graph.json)。手动入口与安装后的自动刷新共用[同一个生成器](./generate_graph.rb/README.md)。无需安装工具或联网，不改 Podfile、业务源码和旧报告。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、查看依赖 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

- 顶层声明图回答“仓库里的每个 Pod 声明依赖谁”。本地范围包含手工引入的 Podspec 和跨端目录下的声明，排除各级 `Pods` 安装副本。子规格、平台及测试规格的字面量依赖合并到根名，方向为使用方指向依赖方。
- `resolved` 回答“当前锁文件实际选中了哪个版本，直接和传递依赖分别有哪些”。缺锁时比对声明并保留已有锁定快照，声明变化时先完成依赖安装。首次无锁生成仅展示声明。锁文件损坏或版本冲突时保留上一份结果并报告失败。
- 不执行 Podspec。依赖名用变量或插值拼接时，生成器保留可识别的字符串，相关记录的 `parser` 为 `static`。按 `specs[].path` 定位原文件，核对动态表达式。
- 结果不含日期、源地址或本机绝对路径。内容未变就不写入。文件有变化时在同目录准备临时文件，再原子替换 `graph.json`。保留用户放在同目录的其他文件。输入文件、输出目录及目标文件拒绝符号链接。另同步本机双击浏览缓存 `offline.js`，缺失时可从相同输入重建，无需提交。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、手动运行 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

双击[脚本](./【MacOS】🔍查询Xcode工程依赖关系.command)，或在本目录执行以下命令。整包移动时保留同名文件夹和生成器。

```shell
zsh './【MacOS】🔍查询Xcode工程依赖关系.command'
```

- 优先用 `--root 工程目录`，其次用 `JOBS_PROJECT_ROOT`，默认从脚本所在位置向上查找至第四层，取最近的含普通 `Podfile` 的目录。显式路径无效会停止，避免写入别的工程。
- 空回车确认，非空输入重新询问。`Ctrl+C` 或 `Ctrl+D` 取消。找不到工程时，可拖入含 `Podfile` 的目录后回车，按 `←` 返回自述。
- 无交互终端默认跳过写入。确认后在 `$TMPDIR` 下创建本次独立的纯文本日志并打印位置。支持配色保护时退出恢复，禁色与重定向使用纯文本。强制终止后按运行提示恢复。
- 加 `--check` 可在终端或 CI 比对现有输出，缺失或过期返回非零，不生成文件。`JOBS_POD_INSTALL_INTERACTION=check-only` 只查工程位置，`skip` 跳过。`JOBS_POD_INSTALL_PURE=1` 或 `JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS=1` 跳过手动入口。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、自动刷新 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

[工程 Podfile](../../../../Podfile) 的 `post_integrate` 在 `at_exit` 安排刷新。`pod install` 和 `pod update` 成功且新锁文件可用时，精简与完整流程都调用 [**Ruby**](https://www.ruby-lang.org/) 生成器，失败仅告警。跳过或只读模式不写入。自动流程不启动终端，也不需要确认。

从本目录在无终端环境显式刷新或校验工程，可分别执行以下命令。

```shell
ruby ./generate_graph.rb/generate_graph.rb --root ../../../..
ruby ./generate_graph.rb/generate_graph.rb --root ../../../.. --check
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、验证 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

[交互验证](./Tests/interaction_test.rb/README.md) 使用伪终端和临时工程。[离线验证](./Tests/network_regression.rb/README.md) 在禁网沙盒中覆盖声明解析、版本变化、损坏输入、循环和链接保护。两者均不执行真实安装或构建。

```shell
zsh -n './【MacOS】🔍查询Xcode工程依赖关系.command'
ruby ./Tests/interaction_test.rb/interaction_test.rb
ruby ./Tests/network_regression.rb/network_regression.rb
```

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
