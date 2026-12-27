# `network_regression.rb`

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

使用 [**Ruby**](https://www.ruby-lang.org/) 和系统禁网沙盒运行[真实生成器](../../generate_graph.rb/README.md)，验证本地数据足以构建声明图和实际安装图。

以临时 `pod` 进程加载 Podfile 的实际注册方法，在回调登记后替换测试锁文件，核实安装和更新的完整、精简、跳过、失败、缺锁和生成器缺失分支。另核对无锁检出、测试依赖环、离线缓存与符号链接保护。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、覆盖范围 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

- 在临时工程内组合 Podspec、子规格、版本约束、传递依赖、重复声明与循环。检查声明代码未执行，私有来源和绝对路径未写入公开数据。
- 覆盖首次生成、重复运行不改文件、只读比对、版本变化、锁文件缺失和损坏。输入符号链接、输出路径重定向和冲突版本均须失败，保留有效结果。
- 使用系统的 `sandbox-exec` 禁止联网。缺少沙盒时测试失败，不降级为联网验证。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行与验证 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

在本目录执行以下命令。保留与上级脚本包的相对路径，需要系统 [**Ruby**](https://www.ruby-lang.org/) 和 `minitest`。全部断言通过返回 0，任一失败返回非零。退出后清理临时工程。

```shell
ruby ./network_regression.rb
```

<!-- jobs-language-terminal-style-v1 -->


**终端配色保护：** `network_regression.rb` 直接运行时，在可可靠保存与恢复配色的交互终端中临时使用黑底白字和统一强调色；正常退出、失败及可捕获中断后恢复进入前的配色，保留原业务清理和退出状态。导入本文件不接管终端；无法可靠保护、纯文本模式或无交互终端时按纯文本约定降级。运行中另行修改的颜色会保留并报告冲突，强制终止后可按运行提示使用独立恢复入口。 此实现保留原解释器选项和预载状态；无可用 fork、Windows 或预载多线程时不重启脚本，以纯文本继续。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
