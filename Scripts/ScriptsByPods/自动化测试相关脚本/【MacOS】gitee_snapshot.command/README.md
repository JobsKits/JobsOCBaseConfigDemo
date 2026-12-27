# [**Gitee**](https://gitee.com/) 自动快照 · OC 老工程 `main`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、在 Sourcetree 里推送](#push)
- [二、安装、检查与恢复](#setup)
- [三、同步与推送保护](#hooks)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：22（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

日常开发、拉取和提交都留在 `main`。本地钩子把已提交的文件同步到独立分支 `Gitee@snapshot`，由你手动推送。无需检出快照分支。

## 一、<span id="push">在 [**Sourcetree**](https://www.sourcetreeapp.com/) 里推送</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 选择远端 | 勾选本地分支 | 远端分支 | 历史 |
| --- | --- | --- | --- |
| `GitHub` | `main` | `main` | 完整开发历史 |
| `码云` | `Gitee@snapshot` | `main` | 续接码云已有快照 |

推送到码云时，只勾选快照这一行，确认右侧目标是 **`main`**。取消「推送所有标签」，保留现有跟踪关系，关闭强制推送。两个平台的提交号可以不同。

本地 `main` 与 `码云/main` 没有共同祖先。直接推 `main` 遇到 `non-fast-forward` 时，先核对上表，不要把 `码云/main` 拉到开发分支，也不要强行合并。父仓 `JobsBaseConfig` 的子模块指针需另行更新。

## 二、<span id="setup">安装、检查与恢复</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[脚本入口](./【MacOS】gitee_snapshot.command) 使用 macOS 的 zsh 和 [**Git**](https://git-scm.com/)。新克隆先检出 `main`，确认已配置 `GitHub` 和 `码云` 两个远端，并已获取 `码云/main`。在本说明所在目录执行。写入操作按空回车确认，按 Ctrl+C 取消。

| 命令 | 用途 |
| --- | --- |
| `./【MacOS】gitee_snapshot.command --install` | 首次安装时查询码云分支，复用已有快照，在本仓 Git 元数据目录安装钩子并配置分支映射，不创建新提交 |
| `./【MacOS】gitee_snapshot.command --check` | 只读检查本地配置与快照，无参数时执行相同检查，不联网 |
| `./【MacOS】gitee_snapshot.command --sync` | 自动同步中断时，根据已提交的 `main` 手动补快照，再运行 `--check` |
| `./【MacOS】gitee_snapshot.command --uninstall` | 核对并撤回本工具的本地安装，保护尚未发布的快照，不改远端 |

## 三、<span id="hooks">同步与推送保护</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- `post-commit`、`post-merge`、`post-rewrite` 在提交、合并、修改提交或变基后同步。文件树相同就复用快照，有变化才接在上一份快照之后。暂存区和工作区中尚未提交的改动不会进入快照。
- `pre-push` 检查推送方向、分支和快照内容。发现快照过期先补同步，发现码云已有其他提交先获取并核对差异。纯远端删除仍按原生操作放行，请先核对删除目标。
- 钩子只在安装它的本地仓库生效，不会自动推送，不影响新工程 `byPods`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
