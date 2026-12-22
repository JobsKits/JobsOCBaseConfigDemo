# `【MacOS】codegraph_export_md.command`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、输出目录](#jobs-toc-heading-2)
- [二、运行方式](#jobs-toc-heading-3)
- [三、关键参数](#jobs-toc-heading-4)
- [四、阅读建议](#jobs-toc-heading-5)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：50（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

`【MacOS】codegraph_export_md.command` 用于从 `.codegraph/codegraph.db` 导出真正有阅读价值的 [**Markdown**](https://markdown.cn) / [**Mermaid**](https://mermaid.js.org) 图谱文档。

---

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、输出目录 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

它不再硬猜 `calls,extends,implements` 一定存在，而是先统计 `edges.kind` 的实际分布，再按当前数据库真实存在的关系生成模块关联、核心符号、边明细和拆分图。

默认输出到：

```text
.codegraph/codegraph.md/
```

主要文件：

| 文件 / 目录 | 说明 |
| --- | --- |
| `00-数据库体检.md` | 实际 `edge kind`、`node kind`、语言分布 |
| `01-项目概览.md` | 导出参数和推荐阅读顺序 |
| `02-模块关联.md` | 模块 / Pod / 目录之间的关系聚合 |
| `03-核心符号.md` | 入度 / 出度最高的符号 |
| `04-边明细.md` | 符号级关系预览 |
| `05-图谱索引.md` | Mermaid 分片图入口 |
| `06-文件结构.md` | 精简文件结构 |
| `99-DB-Schema.md` | CodeGraph DB 表结构快照 |
| `graphs/` | 拆分后的 Mermaid 图 |
| `edges/` | 完整 TSV 数据 |

---

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

入口先显示内置自述，标题和正文使用绿色，误输入时重新等待空回车；独立运行时终端按回车后执行，按 `Ctrl+C` 取消。没有可交互输入时提示并跳过，不初始化日志或改写报告。`JOBS_POD_INSTALL_INTERACTION=check-only` / `skip` 均不导出；`CODEGRAPH_AUTO_INIT`、Hook 及旧确认环境变量不能授权写入。初始化脚本在当前终端取得本次导出选择后，内部以 `--confirmed-by-init <父进程PID>` 调用；导出器只接受与真实直接父进程匹配的交接，保留初始化入口的进度心跳，避免重复询问。独立导出继续保留自己的确认。

- 授权：

  ```shell
  chmod +x Scripts/ScriptsByPods/自动化测试相关脚本/【MacOS】codegraph_export_md.command/【MacOS】codegraph_export_md.command
  ```

- 单独执行：

  ```shell
  Scripts/ScriptsByPods/自动化测试相关脚本/【MacOS】codegraph_export_md.command/【MacOS】codegraph_export_md.command
  ```

- 调大扫描量：

  ```shell
  CODEGRAPH_MD_EDGE_SCAN_LIMIT=100000 \
  CODEGRAPH_MD_EDGE_EXPORT_LIMIT=20000 \
  Scripts/ScriptsByPods/自动化测试相关脚本/【MacOS】codegraph_export_md.command/【MacOS】codegraph_export_md.command
  ```

---

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、关键参数 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 变量 | 默认值 | 说明 |
| --- | --- | --- |
| `CODEGRAPH_MD_OUT_DIR` | `.codegraph/codegraph.md` | 输出目录 |
| `CODEGRAPH_MD_EDGE_KINDS` | `auto` | 自动使用数据库中真实存在的关系，默认排除结构噪声边 |
| `CODEGRAPH_MD_EDGE_SCAN_LIMIT` | `20000` | 扫描边数上限 |
| `CODEGRAPH_MD_EDGE_EXPORT_LIMIT` | `5000` | 明细导出边数上限 |
| `CODEGRAPH_MD_GRAPH_EDGE_LIMIT` | `25` | 单张符号图边数 |
| `CODEGRAPH_MD_MODULE_GRAPH_EDGE_LIMIT` | `80` | 模块聚合图边数 |
| `CODEGRAPH_MD_GRAPH_DIRECTION` | `LR` | Mermaid 图方向 |

---

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、阅读建议 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

不要先打开 `graphs/`。优先看：

1. `00-数据库体检.md`：确认 CodeGraph 实际沉淀了哪些关系。
2. `02-模块关联.md`：判断项目模块之间怎么互相指向。
3. `03-核心符号.md`：定位项目里的热点类、方法、协议或文件。
4. `05-图谱索引.md`：最后再按需进入 Mermaid 分片图。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
