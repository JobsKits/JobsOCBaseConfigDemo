# `generate_graph.rb`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、使用](#jobs-toc-heading-2)
- [二、数据口径](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

[离线生成器](./generate_graph.rb) 使用 [**Ruby**](https://www.ruby-lang.org/) 标准库，不执行 Podspec、插件或下载逻辑。[手动入口](../README.md)提供工程定位与交互确认。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、使用 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

在本目录执行，下例第一条更新官网依赖图，第二条只校验当前图谱。参数 `--root` 必须指向含普通 `Podfile` 的工程目录。返回值为 `0` 表示成功，`1` 表示检查未通过或数据异常，`2` 表示参数错误。

```shell
ruby ./generate_graph.rb --root ../../../../..
ruby ./generate_graph.rb --root ../../../../.. --check
```

自动调用时可在锁文件就绪后通过 `require` 加载本文件，再调用 `::PodGraph.run(['--root', project_root])`。该方法返回状态码，不终止宿主进程。直接执行无交互确认，诊断输出到标准错误，不另存日志。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、数据口径 <a href="#前言">🔼</a> <a href="#🔚">🔽</a></span><!-- jobs-toc:heading-end -->

遇到重名根 Pod 时停止生成，保留上次输出。请先核对重复副本与组件身份。固定输出为工程内的 `.官网/Dependencies/graph.json`，`schemaVersion` 为 1。所有依赖边均为去重后的 `[使用方, 依赖方]`，去除根 Pod 自环。

| 字段 | 含义 |
| --- | --- |
| `nodes`、`internal`、`edges` | 全部声明节点、本地根 Pod、声明边。跳过各级安装副本、缓存与构建目录。 |
| `specs`、`fallback` | 每份声明的根名、工程相对路径、解析方式、依赖根名及需要静态兜底的文件总数。`ripper` 读取语法树中的字面量，`json` 读取结构化声明，`static` 提醒人工核对未解析的名称。不会计算变量、分支条件或执行外部 helper。 |
| `internalEdgeCount`、`cycles`、`cyclePaths` | 本地节点间的边数、有向环数量和首尾相同的路径。按起点轮换去重，超过一万条环停止生成。 |
| `resolved` | 仅取锁文件 `PODS` 的节点、边和版本，以及 `DEPENDENCIES` 的直接依赖，分别为 `nodes`、`edges`、`versions`、`direct`。不导出来源和检出参数。首次无锁时为 `null`。新检出无锁时仅校验声明，已存在的锁定快照保持原状。 |

`specs[].testOnly` 记录 Ruby 测试规格独有的边。`notes` 标注测试引用构成的环，先查规格范围，再判断生产代码有无循环。

`Podfile.lock` 保持本仓忽略设置。无锁时 `--check` 仅校验声明与快照的一致性，不能据此断言已安装。每次非检查模式还按 JSON 原文原子刷新 `offline.js`，供双击官网读取。该缓存不提交，不作为第二份底稿。

锁文件结构错误、依赖未解析、同一根名出现多个版本或输入路径异常时，不替换已发布内容。依赖图不含时间戳，数组和版本映射按根名排序，便于逐行复核。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
