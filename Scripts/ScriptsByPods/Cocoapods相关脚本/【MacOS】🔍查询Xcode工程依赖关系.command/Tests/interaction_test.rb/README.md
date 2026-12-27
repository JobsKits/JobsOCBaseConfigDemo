# `interaction_test.rb`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、覆盖范围](#jobs-toc-heading-2)
- [二、运行与验证](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

通过伪终端、临时工程与命令替身验证[手动入口](../../README.md)，不运行真实安装、构建或进程清理。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、覆盖范围 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

- 在不同工作目录验证脚本位置、同名包装、中文空格路径与拖入工程。真实按键覆盖回车、非空重试、输入结束和左方向键返回。
- 在无终端、只读或跳过模式确认不落盘。检查交互提示和错误码，生成器失败应穿过日志管道返回原始状态。
- 保留相邻 PIF 脚本的授权与活动构建保护回归。进程快照、时间推进、信号发送及工作区复验使用替身，不操作真实构建服务。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行与验证 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

在本目录执行以下命令。保留与上级脚本包的相对路径，需要系统 [**Ruby**](https://www.ruby-lang.org/) 和 `minitest`。全部断言通过返回 0，任一失败返回非零。退出后清理临时工程。

```shell
ruby ./interaction_test.rb
```

<!-- jobs-language-terminal-style-v1 -->


**终端配色保护：** `interaction_test.rb` 直接运行时，在可可靠保存与恢复配色的交互终端中临时使用黑底白字和统一强调色；正常退出、失败及可捕获中断后恢复进入前的配色，保留原业务清理和退出状态。导入本文件不接管终端；无法可靠保护、纯文本模式或无交互终端时按纯文本约定降级。运行中另行修改的颜色会保留并报告冲突，强制终止后可按运行提示使用独立恢复入口。 此实现保留原解释器选项和预载状态；无可用 fork、Windows 或预载多线程时不重启脚本，以纯文本继续。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
