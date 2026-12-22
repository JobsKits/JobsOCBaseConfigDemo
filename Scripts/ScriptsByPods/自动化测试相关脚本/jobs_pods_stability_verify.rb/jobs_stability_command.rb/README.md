# `jobs_stability_command.rb`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、用途与依赖](#jobs-toc-heading-2)
- [二、运行与验证](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：13（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

Jobs 自建 Pods 验收命令的独立进程组与有界等待。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、用途与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 运行时：[**Ruby**](https://www.ruby-lang.org/)；不因在 macOS 执行而使用 `【MacOS】` 前缀。
- 由上一级 `jobs_pods_stability_verify.rb` 加载 `JobsStabilityCommand`，负责独立进程组、超时与退出状态；没有独立业务命令行入口。
- Ruby 标准库；真实命令由验收 runner 传入。
- `progress_interval` 默认关闭；仅主工程集成形态的 `test_build` 显式设为60秒。日志记录UTC时间及本次同UID子树／进程组的PID、父PID、状态、CPU时间、CPU占用、RSS与`comm`，不记录进程参数或环境。每次`ps`复用本执行器的无心跳2秒预算和0.1秒收尾，读取最多1MiB、输出最多64行、名称最多256字符；采样失败只记诊断，保留主命令退出／超时／回收结果。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行与验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在本目录执行：

```shell
ruby -c './jobs_stability_command.rb'
```

本目录与脚本同名并保留 `.rb` 后缀。复制时保留所属工具的完整目录及相对依赖；本说明不替代上级工具对输入、输出和副作用的约定。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
