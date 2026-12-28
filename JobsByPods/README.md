# OC main 分支 · 组件官网目录

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、按组件查阅](#sites)
- [二、同步目录](#sync)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

main 分支的自建能力随主工程源码集成。下表只统计[宿主清单](../Podfile.deps)实际引用且能找到 Podspec 的本地手工包。未声明的目录、空目录和远程依赖不计入。组件名链接到清单，接入页给出本工程的路径、版本、示例和交互演示。第三方源码保持原样。

## 一、<span id="sites">按组件查阅</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

<!-- catalog -->
**[OC/JobsByPods · main 汇总官网](https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsByPods/)** · [本地目录](./.官网/index.html)　共 3 个组件，手工接入 3 个。可按功能和名称筛选，点击组件在新标签页查看详情。顶栏可并排选择主题和语言，默认跟随系统，浏览器允许时会保留选择。

| 组件 | 用途 | 使用方式 | 官网 |
| --- | --- | --- | --- |
| [`BRPickerView`](<ManualByOCPods@Pods/BRPickerView/BRPickerView.podspec>) | 日期与滚轮选择器 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsByPods/接入/BRPickerView.html>) · [本地](<./.官网/接入/BRPickerView.html>) |
| [`DeviceKitByObjc`](<ManualByOCPods@Pods/DeviceKitByObjc/DeviceKitByObjc.podspec>) | 设备型号映射 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsByPods/接入/DeviceKitByObjc.html>) · [本地](<./.官网/接入/DeviceKitByObjc.html>) |
| [`Texture`](<ManualByOCPods@Pods/Texture/Texture.podspec>) | 异步界面渲染 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsByPods/接入/Texture.html>) · [本地](<./.官网/接入/Texture.html>) |
<!-- /catalog -->

环图的每个扇区显示该类组件数和占比，按目录总数计算，保留一位小数。点击扇区或图例可筛选，再点一次取消筛选。

## 二、<span id="sync">同步目录</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

[GitHub Actions](../.github/workflows/website-pages.yml) 将目录与子站一起发布到 [GitHub Pages](https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsByPods/)。同仓两个分支共同构建，分别使用 `main/JobsByPods/` 和 `byPods/JobsByPods/`。在本地双击 `.官网/index.html` 可离线使用，外援链接需联网。

从本目录执行 `node .官网/生成目录.mjs` 更新汇总页和本文标记区。执行 `node .官网/生成目录.mjs --check` 只读核对。只有升级图形依赖或演示脚本时，才需要按[生成器说明](../../JobsBaseConfig@JobsSwiftBaseConfigDemo/Scripts/组件官网.mjs/README.md)安装开发依赖并运行 `node .官网/构建图形.mjs ../../JobsBaseConfig@JobsSwiftBaseConfigDemo/Scripts/组件官网.mjs`。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
