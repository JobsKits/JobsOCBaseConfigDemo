# JobsNavigationTransitionMgr 项目级 AI 维护规约

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、同步与验收](#sync)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

处理本组件前，先阅读并遵守本规约，同步核对 [README.md](./README.md)、[官网](./.官网/index.html)及实际消费方。

本目录负责导航栈交互转场。每次升级都要在同一任务内对照[清单](./JobsNavigationTransitionMgr.podspec)、公开入口和真实调用，平行同步代码、[README.md](./README.md)与[组件官网](./.官网/index.html)。

## 一、<span id="sync">同步与验收</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 对照 `JobsNavigationTransitionMgr` 和最低 iOS、模块、子规格和依赖，更新两端的适用环境、接入示例、调用结果、存储和限制。以当前工程为准，旧文档仅供参考。
- 两端保留满分 100 分的工程评分，列分项、依据与扣分原因。用 [**Mermaid**](https://mermaid.js.org) 维护架构图与关键流程图，按真实变化修改 README 中的源码。同步核对 `.官网/验证记录.json`、测试范围、失败和跳过项。静态检查、组件测试、应用运行与真机验证分开记录，来源不匹配的结果不得计分。
- 页头与浏览器标题使用清单中的组件名。标题不加序号，适用环境卡片内容居中，保留完整版本约束。按清单解析依赖，自建蓝色链接到组件官网，外援橙色链接到 GitHub 项目，分组标明来源并新开页面。正文按环境、接入、架构和评分归位，合并重复信息，只有代码块可折叠，右上角可复制。核对 README 的本地入口与所属分支的 Pages 官网。
- 本组件官网全部放在根目录 `.官网/`，只保留一个 `index.html`。使用 [**Three.js**](https://threejs.org/) 围绕「页面导航」实现可操作的演示，操作要改变与用途相关的状态和结果。禁止复用仅替换缩写的通用模型。检查离线打开、键盘与触控、三项主题、图表缩放和无 WebGL 回退。
- 从本目录执行 `node ../../Scripts/组件官网.mjs/组件官网.mjs .`，再追加 `--check` 核对生成结果。参见[维护说明](../../Scripts/组件官网.mjs/README.md)。
- 核对 JobsProds 和基础工程中的实际消费方。共享路径检查解析，独立副本按其本地版本同步代码、README、官网与规约，保留宿主定制。只核对受影响部分，报告实际验证范围。未获授权不提交、推送或发布。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
