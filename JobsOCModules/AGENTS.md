# OC/JobsOCModules · byPods 组件目录维护

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、收录与验收](#sync)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

维护[组件目录](./README.md)和[汇总官网](./.官网/index.html)时，以本工程实际清单为准。顶栏、浏览器标题和页脚保留 `OC/JobsOCModules`，并标注来源分支 `byPods`。子站标题使用本包的清单名。

## 一、<span id="sync">收录与验收</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 按本地 Pod 清单和宿主 Podfile.deps 去重。共享组件链接真实来源，手工依赖的接入说明放在汇总官网内。排除空目录，不能跨工程照搬清单或改写供应商文件。
- 组件或接入方式有变化时，同步组件文档、示例、验证依据、子站和汇总入口。修改[工程配置](./.官网/工程.json)或[归类规则](./.官网/清单.mjs)后按目录说明重新生成并执行只读校验。保留 README 标记区以外的内容。
- 统计卡片居中，标题不加序号，切换主题后保留单层键盘焦点。按主要用途核对系统 API 封装、Timer 衍生分组。维护 [Pages 工作流](../.github/workflows/website-pages.yml) 和 README 的线上、本地入口，核对发布结果及链接。
- 断网测试窄屏与桌面，核对环图和筛选数量、主题、无 WebGL 降级、每张卡片独立打开对应详情。汇总页使用相对路径，保持浏览器原目录可继续操作。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
