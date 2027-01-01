# 数据库

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、内容与入口](#contents)
- [二、离线消息恢复与确认去重](#jobs-mobile-db)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：15（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

首页展开「数据库」即可查看六个示例。分组与顺序见[首页注册](<../../控制器/ViewController@1/ViewController@1.m>)的 `sectionTitleForViewModel` 和 `dataMutArr`。

## 一、<span id="contents">内容与入口</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 原生数据库包含 `CoreDataVC` 与 [`JobsMobileDBDemoVC`](<./Demo@数据库/JobsMobileDB/JobsMobileDBDemoVC/JobsMobileDBDemoVC.m>)。
- 第三方数据库依次提供 `FMDB_VC`、`Realm_VC`、`JobsWCDBDemoVC`、`JobsObjectBoxDemoVC`。源码见[数据库示例](<./Demo@数据库>)。

## 二、<span id="jobs-mobile-db">离线消息恢复与确认去重</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

在「原生数据库」点 [**JobsMobileDB**](<./Demo@数据库/JobsMobileDB/JobsMobileDBDemoVC/JobsMobileDBDemoVC.m>)。0.1.0-dev 由[本地模块](<../../../../JobsOCModules/JobsMobileDB@Pods/README.md>)静态链接，内置 [**SQLite**](https://www.sqlite.org/) 3.53.0，无需另行下载数据库。

- 首次进入默认读取空账号 A。点「生成 1,000 条消息」，再点「离线发送一条」。退出应用并重新进入，确认总数为 1,001，待发为 1。
- 点「重开数据库」，再点「重复确认两次」。待发应为 0，已发送为 1，总数仍为 1,001。点「验证事务回滚」，总数应保持不变。
- 每页按编号倒序显示 50 条。点「下一页」，第 2 页从第 951 条开始。点「测试账号」切换到 B，首次读取应为空。切回 A 仍可看到原消息。
- 点「独立压测 10,000 条」，在独立库写入、重开并核对数据。页面显示本次耗时，当前账号的消息不变。
- 点「重置当前账号」后需再次确认。确认只清空当前账号的样例消息和待发队列，取消则保留数据。

样例在应用私有目录 `Application Support/JobsMobileDBDemo` 里明文保存，不要写入真实聊天内容。[查看资产与实测](<../../../../.项目相关报告/App骨架功能盘点.md#jobs-mobile-db>)

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
